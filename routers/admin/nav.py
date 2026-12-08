from typing import Annotated

from fastapi import APIRouter, Form, Query, Request
from fastapi.responses import RedirectResponse

from core import templates
from core import MysqlDB

# admin/nav     admin/nav/add    admin/nav/doAdd
nav_router = APIRouter(prefix="/nav", tags=["nav"])

# 导航列表页地址（增删改后统一回到这里）
NAV_INDEX_URL = "/admin/nav/"

# 前台顶部导航与后台列表都按「sort 大的靠前」排序，保证两边看到的顺序一致
NAV_ORDER = "order by `sort` desc, `id` asc"


def esc(value: str) -> str:
    """转义单引号，避免拼接 SQL 时字符串被截断"""
    return (value or "").replace("\\", "\\\\").replace("'", "''")


def back_url(back: str = "") -> str:
    """操作完成后跳回的地址：优先用调用方传来的 back，其次回到导航列表"""
    return back or NAV_INDEX_URL


def list_back_url(request: Request) -> str:
    """当前列表页地址（带分页参数），作为行内操作的回跳地址"""
    query = request.url.query
    return f"{request.url.path}?{query}" if query else request.url.path


@nav_router.get("/")
async def root(
    request: Request,
    page: Annotated[int, Query(gt=0)] = 1,
    pageSize: Annotated[int, Query(gt=0)] = 10,
):
    # 查询导航数据
    nav_sql = (
        f"select * from `nav` {NAV_ORDER} limit {(page - 1) * pageSize},{pageSize}"
    )
    count_sql = "select count(*) as count from `nav`"
    with MysqlDB() as DB:
        nav_list = DB.find_all(nav_sql)
        total = DB.find_one(count_sql).get("count")

    return templates.TemplateResponse(
        request=request,
        name="admin/nav/nav_index.html",
        context={
            "title": "导航管理",
            "nav_list": nav_list,
            "page": page,
            "pageSize": pageSize,
            "total": total,
            "back": list_back_url(request),
        },
    )


@nav_router.get("/add")
async def add(request: Request, back: str = ""):
    return templates.TemplateResponse(
        request=request,
        name="admin/nav/nav_add.html",
        context={
            "title": "新增导航",
            "back": back_url(back),
        },
    )


@nav_router.get("/edit")
async def edit(request: Request, id: Annotated[int, Query(gt=0)], back: str = ""):
    # 读取要编辑的导航
    nav_sql = f"select * from `nav` where `id` = {id}"
    with MysqlDB() as DB:
        nav = DB.find_one(nav_sql)

    # 数据不存在时回到列表页
    if not nav:
        return RedirectResponse(url=NAV_INDEX_URL, status_code=303)

    return templates.TemplateResponse(
        request=request,
        name="admin/nav/nav_edit.html",
        context={
            "title": "编辑导航",
            "nav": nav,
            "back": back_url(back),
        },
    )


@nav_router.post("/doAdd")
async def do_add(
    request: Request,
    name: str = Form(""),
    href: str = Form(""),
    key: str = Form(""),
    sort: int = Form(1),
    status: int = Form(1),
    back: str = Form(""),
):
    name, href, key = name.strip(), href.strip(), key.strip()

    # 服务端必填校验
    form = {"name": name, "href": href, "key": key,
            "sort": sort, "status": status}
    if not name or not href:
        return templates.TemplateResponse(
            request=request,
            name="admin/nav/nav_add.html",
            context={
                "title": "新增导航",
                "error": "导航名称和链接地址都不能为空",
                "form": form,
                "back": back_url(back),
            },
        )

    # 写入数据库，前台顶部导航会立即读到这条数据
    nav_sql = (
        "insert into `nav` (`name`,`href`,`key`,`status`,`sort`) "
        f"values ('{esc(name)}','{esc(href)}','{esc(key)}',"
        f"{1 if status else 0},{int(sort)})"
    )
    with MysqlDB() as DB:
        DB.insert(nav_sql)

    return RedirectResponse(url=back_url(back), status_code=303)


@nav_router.post("/doEdit")
async def do_edit(
    request: Request,
    id: int = Form(...),
    name: str = Form(""),
    href: str = Form(""),
    key: str = Form(""),
    sort: int = Form(1),
    status: int = Form(1),
    back: str = Form(""),
):
    name, href, key = name.strip(), href.strip(), key.strip()

    # 服务端必填校验，失败时停留在表单页并回显已填内容
    if not name or not href:
        return templates.TemplateResponse(
            request=request,
            name="admin/nav/nav_edit.html",
            context={
                "title": "编辑导航",
                "error": "导航名称和链接地址都不能为空",
                "nav": {"id": id, "name": name, "href": href,
                        "key": key, "sort": sort, "status": status},
                "back": back_url(back),
            },
        )

    # 更新数据库
    nav_sql = (
        "update `nav` set "
        f"`name`='{esc(name)}',`href`='{esc(href)}',`key`='{esc(key)}',"
        f"`sort`={int(sort)},`status`={1 if status else 0} "
        f"where `id` = {id}"
    )
    with MysqlDB() as DB:
        DB.update(nav_sql)

    return RedirectResponse(url=back_url(back), status_code=303)


# 删除导航
@nav_router.get("/delete")
async def delete(id: Annotated[int, Query(gt=0)], back: str = ""):
    nav_sql = f"delete from `nav` where `id` = {id}"
    with MysqlDB() as DB:
        DB.delete(nav_sql)
    return RedirectResponse(url=back_url(back), status_code=303)


# 启用 / 停用导航（停用后前台不再显示）
@nav_router.get("/status")
async def change_status(id: Annotated[int, Query(gt=0)], back: str = ""):
    nav_sql = f"update `nav` set `status` = if(`status` = 1, 0, 1) where `id` = {id}"
    with MysqlDB() as DB:
        DB.update(nav_sql)
    return RedirectResponse(url=back_url(back), status_code=303)


# 上移 / 下移：交换顺序后按列表顺序重写 sort，保证前台顺序与后台一致
@nav_router.get("/move")
async def move(
    id: Annotated[int, Query(gt=0)],
    dir: str = "up",
    back: str = "",
):
    id_sql = f"select `id` from `nav` {NAV_ORDER}"
    with MysqlDB() as DB:
        ids = [row["id"] for row in DB.find_all(id_sql)]
        if id in ids:
            index = ids.index(id)
            target = index - 1 if dir == "up" else index + 1
            # 已经在首 / 末位置时不做任何修改
            if 0 <= target < len(ids):
                ids[index], ids[target] = ids[target], ids[index]
                total = len(ids)
                for sort_index, nav_id in enumerate(ids):
                    DB.update(
                        f"update `nav` set `sort` = {(total - sort_index) * 10} "
                        f"where `id` = {nav_id}"
                    )
    return RedirectResponse(url=back_url(back), status_code=303)
