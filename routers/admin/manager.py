import hashlib
import random
import time

from captcha.image import ImageCaptcha
from fastapi import APIRouter, Form, Request
from fastapi.responses import RedirectResponse, Response

from core import templates
from core import MysqlDB

# admin/manager/login   admin/manager/edit
manager_router = APIRouter(prefix="/manager", tags=["manager"])

# 封装md5方法


def md5(password: str) -> str:
    md5 = hashlib.md5()
    md5.update(password.encode("utf-8"))
    return md5.hexdigest()

# 后台管理系统主页面


@manager_router.get("/")
async def root(request: Request):
    return templates.TemplateResponse(
        request=request,
        name="admin/manager/home.html"
    )

# 登录


@manager_router.get("/login")
async def login(request: Request):
    return templates.TemplateResponse(
        request=request,
        name="admin/manager/login.html"
    )


@manager_router.get("/captcha")
async def captcha(request: Request):
    # 随机生成 4 位验证码
    code = "".join(random.choices("ABCDEFGHJKLMNPQRSTUVWXYZ23456789", k=4))
    # 保存到 session
    request.session["captcha"] = code
    # 生成验证码图片
    image = ImageCaptcha(width=130, height=48,
                         font_sizes=(34, 40)).generate(code)
    # 返回图片
    return Response(content=image.getvalue(), media_type="image/png")


@manager_router.post("/doLogin")
async def do_login(
    request: Request,
    username: str = Form(...),
    password: str = Form(...),
    captcha: str = Form(...),
):

    # 获取session中保存的验证(图片上面显示的)
    session_captcha = request.session.get("captcha")
    # 获取客户端传过来的验证码 captcha
    if not session_captcha or session_captcha.lower() != captcha.lower():
        return templates.TemplateResponse(
            request=request,
            name="admin/manager/login.html",
            context={"error": "验证码错误", "captcha_t": int(time.time())},
        )

    # 执行登录：从数据库中查找当前用户
    with MysqlDB() as db:
        result = db.find_one(
            f"SELECT * FROM manager WHERE username='{username}' AND password='{md5(password)}'",
        )

    if result:
        # 保存用户信息
        request.session["userinfo"] = {
            "id": result["id"],
            "username": result["username"],
            "emain": result["email"],
        }
        # 跳转到管理中心
        return RedirectResponse(url="/admin/manager", status_code=303)

    # 返回登录页面
    return templates.TemplateResponse(
        request=request,
        name="admin/manager/login.html",
        context={"error": "用户名或密码错误", "captcha_t": int(time.time())},
    )


@manager_router.get("/logout")
async def logout(request: Request):
    # 删除 session
    request.session.pop("userinfo", None)
    # 跳转到登录页面
    return RedirectResponse(url="/admin/manager/login", status_code=303)


# 显示管理员、增加管理员、修改管理员
@manager_router.get("/admin")
async def admin_list(request: Request):
    return templates.TemplateResponse(
        request=request,
        name="admin/manager/admin_index.html"
    )


@manager_router.get("/adminAdd")
async def admin_add(request: Request):
    return templates.TemplateResponse(
        request=request,
        name="admin/manager/admin_add.html"
    )


@manager_router.get("/adminEdit")
async def admin_edit(request: Request):
    return templates.TemplateResponse(
        request=request,
        name="admin/manager/admin_edit.html"
    )


@manager_router.post("/doAdminAdd")
async def do_admin_add(
    username: str = Form(...),
    nickname: str = Form(""),
    password: str = Form(...),
    role: str = Form(""),
    phone: str = Form(""),
    email: str = Form(""),
    status: str = Form("1"),
):
    # TODO: 由你补充新增管理员业务逻辑
    return {
        "username": username,
        "nickname": nickname,
        "password": password,
        "role": role,
        "phone": phone,
        "email": email,
        "status": status,
    }


@manager_router.post("/doAdminEdit")
async def do_admin_edit(
    id: int = Form(...),
    username: str = Form(...),
    nickname: str = Form(""),
    password: str = Form(...),
    role: str = Form(""),
    phone: str = Form(""),
    email: str = Form(""),
    status: str = Form("1"),
):
    # TODO: 由你补充编辑管理员业务逻辑
    return {
        "id": id,
        "username": username,
        "nickname": nickname,
        "password": password,
        "role": role,
        "phone": phone,
        "email": email,
        "status": status,
    }
