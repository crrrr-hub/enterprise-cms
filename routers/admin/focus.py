from datetime import datetime
import os
import random
from typing import Annotated

from fastapi import APIRouter, File, Form, Query, Request, UploadFile
from fastapi.responses import RedirectResponse

from core import templates
from core.database import MysqlDB

# admin/focus     admin/focus/add    admin/focus/doAdd
focus_router = APIRouter(prefix="/focus", tags=["focus"])


@focus_router.get("/")
async def root(request: Request):
    # 获取上个页面的地
    focus_sql = (
        f"SELECT * FROM `focus` order by `id` Desc"
    )
    with MysqlDB() as DB:
        focus = DB.find_all(focus_sql)
    return templates.TemplateResponse(
        request=request,
        name="admin/focus/banner_index.html",
        context={"focus": focus}
    )


@focus_router.get("/add")
async def add(request: Request):
    return templates.TemplateResponse(
        request=request,
        name="admin/focus/banner_add.html"
    )


@focus_router.get("/edit")
async def edit(request: Request, id: Annotated[int, Query(gt=0)]):

    focus_sql = (
        f"SELECT * FROM `focus` where `id`={id}"
    )
    with MysqlDB() as DB:
        focus = DB.find_one(focus_sql)
    return templates.TemplateResponse(
        request=request,
        name="admin/focus/banner_edit.html",
        context={"focus": focus}
    )


# 删除轮播图
@focus_router.get("/delete")
async def delete(id: Annotated[int, Query(gt=0)]):
    focus_sql = (
        f"DELETE FROM `focus` where `id` = {id}"
    )
    with MysqlDB() as DB:
        DB.delete(focus_sql)
    return RedirectResponse(url="/admin/focus/", status_code=303)


@focus_router.post("/doAdd")
async def do_add(
    title: str = Form(...),
    img: str = Form(""),
    link: str = Form(""),
    sort: int = Form(0),
    status: str = Form("published"),
):
    # TODO: 由你补充新增轮播图业务逻辑
    return {
        "title": title,
        "img": img,
        "link": link,
        "sort": sort,
        "status": status,
    }


@focus_router.post("/doEdit")
async def do_edit(
    id: int = Form(...),
    title: str = Form(...),
    button_link: str = Form(""),
    sort: int = Form(0),
    status: str = Form(1),
    image: UploadFile = File(...),
):

    # 上传了图片 更新所有数据
    if image.filename not in ["", "null", None]:

        date_dir = datetime.now().strftime("%Y%m%d")
        upload_dir = os.path.join("static", "uploads", "focus", date_dir)
        os.makedirs(upload_dir, exist_ok=True)

        filename = str(int(datetime.now().timestamp())) + str(random.randint(100000, 999999)) + \
            "." + image.filename.split(".")[-1]

        file_path = os.path.join(upload_dir, filename)

        # 获取图片内容
        pic_content = await image.read()
        with open(file_path, "wb") as f:
            f.write(pic_content)

        # 更新数据库
        image_path = f"/static/uploads/focus/{date_dir}/{filename}"

        focus_sql = (
            f"update `focus` set `title`='{title}',`button_link`='{button_link}',`sort`={sort},`status`={status},`image`='{image_path}' where `id`={id}"
        )
        with MysqlDB() as DB:
            DB.update(focus_sql)
        return RedirectResponse(url="/admin/focus", status_code=303)

    else:
        # 没有上传图片 更新其他数据不更新图片
        # 直接更新
        focus_sql = (
            f"update `focus` set `title`='{title}',`button_link`='{button_link}',`sort`={sort},`status`={status} where `id`={id}"
        )
        with MysqlDB() as DB:
            DB.update(focus_sql)

        return RedirectResponse(url="/admin/focus", status_code=303)
