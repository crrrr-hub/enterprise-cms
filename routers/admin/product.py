from fastapi import APIRouter, Form, Request

from core import templates

# admin/product     admin/product/add    admin/product/doAdd
product_router = APIRouter(prefix="/product", tags=["product"])


@product_router.get("/")
async def root(request: Request):
    return templates.TemplateResponse(
        request=request,
        name="admin/service/service_index.html"
    )


@product_router.get("/add")
async def add(request: Request):
    return templates.TemplateResponse(
        request=request,
        name="admin/service/service_add.html"
    )


@product_router.get("/edit")
async def edit(request: Request):
    return templates.TemplateResponse(
        request=request,
        name="admin/service/service_edit.html"
    )


@product_router.post("/doAdd")
async def do_add(
    icon: str = Form(""),
    name: str = Form(...),
    desc: str = Form(""),
    tag: str = Form(""),
    sort: int = Form(0),
    status: str = Form("启用"),
):
    # TODO: 由你补充新增服务业务逻辑
    return {
        "icon": icon,
        "name": name,
        "desc": desc,
        "tag": tag,
        "sort": sort,
        "status": status,
    }


@product_router.post("/doEdit")
async def do_edit(
    id: int = Form(...),
    icon: str = Form(""),
    name: str = Form(...),
    desc: str = Form(""),
    tag: str = Form(""),
    sort: int = Form(0),
    status: str = Form("启用"),
):
    # TODO: 由你补充编辑服务业务逻辑
    return {
        "id": id,
        "icon": icon,
        "name": name,
        "desc": desc,
        "tag": tag,
        "sort": sort,
        "status": status,
    }
