from fastapi import APIRouter, Form, Request

from core import templates

# admin/comment     admin/comment/add    admin/comment/doAdd
comment_router = APIRouter(prefix="/comment", tags=["comment"])


@comment_router.get("/")
async def root(request: Request):
    return templates.TemplateResponse(
        request=request,
        name="admin/comment/comment_index.html"
    )


@comment_router.get("/add")
async def add(request: Request):
    return templates.TemplateResponse(
        request=request,
        name="admin/comment/comment_add.html"
    )


@comment_router.get("/edit")
async def edit(request: Request):
    return templates.TemplateResponse(
        request=request,
        name="admin/comment/comment_edit.html"
    )


@comment_router.post("/doAdd")
async def do_add(
    article: int = Form(0),
    user: str = Form(""),
    content: str = Form(...),
    status: str = Form("启用"),
):
    # TODO: 由你补充新增留言业务逻辑
    return {
        "article": article,
        "user": user,
        "content": content,
        "status": status,
    }


@comment_router.post("/doEdit")
async def do_edit(
    id: int = Form(...),
    article: int = Form(0),
    user: str = Form(""),
    content: str = Form(...),
    status: str = Form("启用"),
):
    # TODO: 由你补充编辑留言业务逻辑
    return {
        "id": id,
        "article": article,
        "user": user,
        "content": content,
        "status": status,
    }
