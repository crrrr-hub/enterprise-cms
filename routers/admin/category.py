from typing import Annotated

from fastapi import APIRouter, Form, Query, Request
from fastapi.responses import RedirectResponse

from core import templates, MysqlDB


# admin/category     admin/category/add    admin/category/doAdd
category_router = APIRouter(prefix="/category", tags=["category"])


@category_router.get("/")
async def root(
    request: Request,
    keyword: str = "",
    page: Annotated[int, Query(gt=0)] = 1,
    pagesize: Annotated[int, Query(gt=0)] = 5
):

    where = "where 1=1"

    if keyword:
        where += f" and name like '%{keyword}%' "

    cate_sql = (
        f"SELECT * FROM `article_cate` {where} order by `id` Desc LIMIT {(page-1)*pagesize},{pagesize}"
    )

    # 查询总条数
    cate_count_sql = (
        f"SELECT count(*) as count FROM `article_cate` {where}"
    )
    with MysqlDB() as DB:
        cate_list = DB.find_all(cate_sql)
        count = DB.find_one(cate_count_sql).get("count")

    return templates.TemplateResponse(
        request=request,
        name="admin/category/category_index.html",
        context={
            "cate_list": cate_list,
            "keyword": keyword,
            "page": page,
            "pagesize": pagesize,
            "total": count
        }
    )


@category_router.get("/add")
async def add(request: Request):
    return templates.TemplateResponse(
        request=request,
        name="admin/category/category_add.html"
    )


@category_router.get("/edit")
async def edit(request: Request, id: Annotated[int, Query(gt=0)]):

    # 获取上个页面的地址
    print(request.headers.get("referer"))
    where = f" where id = {id} "
    cate_sql = (
        f"SELECT * FROM `article_cate` {where} order by `id` Desc"
    )
    with MysqlDB() as DB:
        cate = DB.find_one(cate_sql)
    return templates.TemplateResponse(
        request=request,
        name="admin/category/category_edit.html",
        context={
            "cate": cate,
            # 获取的是上一页的地址
            "prevpage": request.headers.get("referer", "/admin/category")
        }
    )


@category_router.post("/doAdd")
async def do_add(
    name: str = Form(...),
    status: str = Form("..."),
):
    # 增加数据
    cate_sql = (
        f"insert into `article_cate` (`name`,`status`) values ('{name}','{status}') "
    )
    with MysqlDB() as DB:
        DB.insert(cate_sql)
    return RedirectResponse(url="/admin/category", status_code=303)


@category_router.post("/doEdit")
async def do_edit(
    id: int = Form(...),
    name: str = Form(...),
    status: str = Form(...),
    prevpage: str = Form(...)
):

    cate_sql = (
        f"update `article_cate` set `name`='{name}',`status`='{status}' where id = {id} "
    )
    with MysqlDB() as DB:
        DB.update(cate_sql)

    if prevpage:
        return RedirectResponse(url=prevpage, status_code=303)
    else:
        return RedirectResponse(url="/admin/category", status_code=303)


# 删除
@category_router.get("/delete")
async def delete(id: Annotated[int, Query(gt=0)]):
    cate_sql = (
        f"delete from `article_cate` where id = {id} "
    )
    with MysqlDB() as DB:
        DB.delete(cate_sql)
    return RedirectResponse(url="/admin/category", status_code=303)
