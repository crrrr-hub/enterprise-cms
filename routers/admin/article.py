import io
import os
import random
import time
from datetime import datetime
from typing import Annotated
from urllib.parse import urlencode

from fastapi import APIRouter, File, Form, Query, Request, UploadFile
from fastapi.responses import RedirectResponse
from PIL import Image, ImageOps

from core import MysqlDB, templates

# admin/article     admin/article/add    admin/article/doAdd
article_router = APIRouter(prefix="/article", tags=["article"])

# 封面裁剪后的目标尺寸
COVER_WIDTH = 400
COVER_HEIGHT = 300


# 获取所有分类（用于新增/编辑表单的下拉框）
def get_cate_list():
    with MysqlDB() as DB:
        return DB.find_all("select id, name from article_cate order by id desc")


def save_cover(cover: UploadFile, width: int = COVER_WIDTH, height: int = COVER_HEIGHT):
    """保存上传的封面图，并按目标尺寸进行智能裁剪，返回可访问的 URL 路径。"""
    if not cover or not cover.filename:
        return ""

    content = cover.file.read()
    try:
        img = Image.open(io.BytesIO(content))
        # 智能裁剪缩放：保持中心，填满目标尺寸，不变形
        img = ImageOps.fit(img, (width, height), centering=(0.5, 0.5))
        if img.mode in ("RGBA", "P", "LA"):
            img = img.convert("RGB")
    except Exception:
        return ""

    # 按日期分目录，生成唯一文件名，统一保存为 jpg
    date_dir = datetime.now().strftime("%Y%m%d")
    upload_dir = os.path.join("static", "uploads", "article", date_dir)
    os.makedirs(upload_dir, exist_ok=True)
    filename = f"{int(time.time() * 1000)}{random.randint(100000, 999999)}.jpg"
    img.save(os.path.join(upload_dir, filename), "JPEG")

    return f"/static/uploads/article/{date_dir}/{filename}"


def save_editor_image(file: UploadFile) -> str:
    """保存富文本编辑器内插入的图片，返回可访问的 URL。"""
    if not file or not file.filename:
        return ""
    content = file.file.read()
    ext = os.path.splitext(file.filename)[-1].lower()
    if ext not in (".jpg", ".jpeg", ".png", ".gif", ".webp", ".bmp"):
        ext = ".jpg"
    date_dir = datetime.now().strftime("%Y%m%d")
    upload_dir = os.path.join("static", "uploads", "article", date_dir)
    os.makedirs(upload_dir, exist_ok=True)
    filename = f"{int(time.time() * 1000)}{random.randint(100000, 999999)}{ext}"
    with open(os.path.join(upload_dir, filename), "wb") as f:
        f.write(content)
    return f"/static/uploads/article/{date_dir}/{filename}"


@article_router.get("/")
async def root(
    request: Request,
    page: Annotated[int, Query(gt=0)] = 1,
    page_size: Annotated[int, Query(alias="pageSize", gt=0)] = 10,
    keyword: str = "",
):
    skip = (page - 1) * page_size
    limit = page_size

    # 关键词模糊搜索文章标题
    where = ""
    params = ()
    if keyword:
        where = " where a.title like %s"
        params = (f"%{keyword}%",)

    # 跟前台文章列表一致：联查分类，使用 limit 分页
    articles_sql = f"select a.id,a.title,a.author,a.cover,a.status,a.description,a.add_time,c.`name` as cate_name from articles a INNER JOIN article_cate c ON a.cid=c.id{where} order by id desc LIMIT {skip},{limit}"
    total_count_sql = f"select count(*) as c from articles a{where}"

    with MysqlDB() as DB:
        articles = DB.find_all(articles_sql, params)
        total = DB.find_one(total_count_sql, params).get("c")

    # 分页时保留搜索关键词
    # /admin/article/?keyword=%E6%B5%8B%E8%AF%95
    base_url = "/admin/article/"
    if keyword:
        base_url += "?" + urlencode({"keyword": keyword})

    return templates.TemplateResponse(
        request=request,
        name="admin/article/article_index.html",
        context={
            "title": "文章列表",
            "articles": articles,
            "total": total,
            "page": page,
            "page_size": page_size,
            "keyword": keyword,
            "base_url": base_url,
        },
    )


@article_router.get("/add")
async def add(request: Request):
    return templates.TemplateResponse(
        request=request,
        name="admin/article/article_add.html",
        context={"title": "新增文章", "cate_list": get_cate_list()},
    )


@article_router.get("/edit")
async def edit(request: Request, id: Annotated[int, Query(gt=0)]):
    # 跟前台详情页一样，用简单 sql 获取文章信息
    article_sql = f"select * from articles where id = {id}"
    with MysqlDB() as DB:
        article = DB.find_one(article_sql)

    if not article:
        return RedirectResponse(url="/admin/article/", status_code=303)

    return templates.TemplateResponse(
        request=request,
        name="admin/article/article_edit.html",
        context={
            "title": "编辑文章",
            "article": article,
            "cate_list": get_cate_list(),
            # 从来源地址取本次编辑前的列表页，提交后跳回原页
            "return_url": request.headers.get("referer", "/admin/article"),
        },
    )


@article_router.post("/doAdd")
async def do_add(
    title: str = Form(...),
    author: str = Form(""),
    category: int = Form(...),
    summary: str = Form(""),
    content: str = Form(""),
    is_best: int = Form(0),
    status: str = Form("published"),
    sort: int = Form(0),
    cover: UploadFile = File(None),
):
    # 只有上传了新图才保存并裁剪，没上传则为空
    cover_url = save_cover(cover, 400, 300) if cover and cover.filename else ""
    # 前端“立即发布/存为草稿”对应 status 的 published/draft，入库归一为 1/0
    status_int = 1 if status == "published" else 0
    add_time = int(time.time())

    with MysqlDB() as DB:
        DB.insert(
            "insert into articles (title, cid, author, description, cover, content, is_best, sort, status, add_time) "
            "values (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)",
            (title, category, author, summary, cover_url,
             content, is_best, sort, status_int, add_time),
        )

    return RedirectResponse(url="/admin/article/", status_code=303)


@article_router.post("/doEdit")
async def do_edit(
    id: int = Form(...),
    title: str = Form(...),
    author: str = Form(""),
    category: int = Form(...),
    summary: str = Form(""),
    content: str = Form(""),
    is_best: int = Form(0),
    status: str = Form("published"),
    sort: int = Form(0),
    cover: UploadFile = File(None),
    old_cover: str = Form(""),
    return_url: str = Form(""),
):
    # 没上传新图 -> 保留原封面；上传了新图 -> 保存并裁剪（失败也回退到原封面）
    if cover and cover.filename:
        cover_url = save_cover(cover, 400, 300) or old_cover
    else:
        cover_url = old_cover
    # 兜底：模板渲染 None 可能变成 "None"，避免把 "None" 字符串写进 cover
    if cover_url in (None, "None"):
        cover_url = ""
    status_int = 1 if status == "published" else 0

    with MysqlDB() as DB:
        DB.update(
            "update articles set title=%s, cid=%s, author=%s, description=%s, cover=%s, "
            "content=%s, is_best=%s, sort=%s, status=%s where id=%s",
            (title, category, author, summary, cover_url,
             content, is_best, sort, status_int, id),
        )

    return RedirectResponse(url=return_url, status_code=303)


@article_router.post("/uploadImage")
async def upload_image(file: UploadFile = File(...)):
    # Markdown 富文本编辑器插图上传，返回通用格式
    url = save_editor_image(file)
    if not url:
        return {"errno": 1, "message": "图片上传失败"}
    return {"errno": 0, "data": {"url": url, "href": url}}


@article_router.get("/delete")
async def delete(request: Request, id: Annotated[int, Query(gt=0)]):
    with MysqlDB() as DB:
        DB.delete("delete from articles where id = %s", (id,))
    return RedirectResponse(request.headers.get("referer", "/admin/article"), status_code=303)
