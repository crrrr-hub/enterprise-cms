# 引入fastapi
from fastapi import FastAPI, Request
from fastapi.responses import RedirectResponse
from fastapi.staticfiles import StaticFiles

from routers.default import index_router
from routers.admin import (
    manager_router,
    focus_router,
    article_router,
    nav_router,
    product_router,
    category_router,
    comment_router,
    settings_router,
)
from starlette.middleware.sessions import SessionMiddleware

# 创建FastAPI实例
app = FastAPI()

app.mount("/static", StaticFiles(directory="static"), name="static")

# 权限验证


async def middleware_auth(request: Request, call_next):
    # 获取请求路径
    path = request.url.path
    # 白名单
    white_list = ["/admin/manager/login",
                  "/admin/manager/logout", "/admin/manager/doLogin",
                  "/admin/manager/captcha"]
    # 判断是否是后台
    if path.startswith("/admin"):
        # 判断是否是白名单
        if path in white_list:
            response = await call_next(request)  # 继续执行
        else:
            # 判断用户有没有登录
            userinfo = request.session.get("userinfo")
            # 判断用户信息是否存在
            if userinfo and userinfo.get("id"):
                response = await call_next(request)
            # 判断用户信息不存在 跳转到登录
            else:
                response = RedirectResponse(
                    url="/admin/manager/login", status_code=303)
        # 后台响应禁止浏览器缓存，避免数据改了页面还是旧的
        response.headers["Cache-Control"] = "no-store"
        return response
    else:
        response = await call_next(request)
        return response

# 添加中间件

app.middleware('http')(middleware_auth)


# uv add itsdangerous
# 添加 Session 中间件
app.add_middleware(
    SessionMiddleware,
    secret_key="your-secret-key-change-in-production",
    session_cookie="session_id",    # 存储 Session 的 Cookie 名称
    max_age=3600*10,                   # 会话有效期（秒）
    same_site="lax",                # 跨站策略，平衡了安全与体验，是目前最推荐的通用设置。
    https_only=False                # 开发环境关闭，生产环境开启
)
# 挂载路由
app.include_router(index_router)
app.include_router(manager_router, prefix="/admin")
app.include_router(focus_router, prefix="/admin",)
app.include_router(article_router, prefix="/admin")
app.include_router(nav_router, prefix="/admin")
app.include_router(product_router, prefix="/admin")
app.include_router(category_router, prefix="/admin")
app.include_router(comment_router, prefix="/admin")
app.include_router(settings_router, prefix="/admin")
