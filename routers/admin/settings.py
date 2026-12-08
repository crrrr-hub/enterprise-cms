from fastapi import APIRouter, Form, Request

from core import templates

# admin/settings     admin/settings/add    admin/settings/doAdd
settings_router = APIRouter(prefix="/settings", tags=["settings"])


@settings_router.get("/")
async def root(request: Request):
    return templates.TemplateResponse(
        request=request,
        name="admin/settings/settings.html"
    )


@settings_router.get("/add")
async def add(request: Request):
    return templates.TemplateResponse(
        request=request,
        name="admin/settings/settings_add.html"
    )


@settings_router.get("/edit")
async def edit(request: Request):
    return templates.TemplateResponse(
        request=request,
        name="admin/settings/settings_edit.html"
    )


@settings_router.post("/doAdd")
async def do_add(
    group: str = Form(""),
    name: str = Form(...),
    key: str = Form(...),
    type: str = Form(""),
    value: str = Form(""),
    desc: str = Form(""),
):
    # TODO: 由你补充新增设置业务逻辑
    return {
        "group": group,
        "name": name,
        "key": key,
        "type": type,
        "value": value,
        "desc": desc,
    }


@settings_router.post("/doEdit")
async def do_edit(
    id: int = Form(...),
    group: str = Form(""),
    name: str = Form(...),
    key: str = Form(...),
    type: str = Form(""),
    value: str = Form(""),
    desc: str = Form(""),
):
    # TODO: 由你补充编辑设置业务逻辑
    return {
        "id": id,
        "group": group,
        "name": name,
        "key": key,
        "type": type,
        "value": value,
        "desc": desc,
    }
