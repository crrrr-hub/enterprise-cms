from datetime import datetime

import markdown
from fastapi import Request
from fastapi.templating import Jinja2Templates

from core.pagination import Pagination
from core.markdown_editor import MarkdownEditor, DEFAULT_UPLOAD_URL

# 全局绑定变量


def get_current_user(request: Request) -> dict:
    """从 session 中读取登录的后台用户信息，并绑定为模板全局变量 current_user"""
    return {"userinfo": request.session.get("userinfo", {})}


templates = Jinja2Templates(
    directory="templates",
    context_processors=[get_current_user],
)


# 注册自定义过滤器：将时间戳转换为格式化的日期字符串

def format_date(ts: float, fmt: str = "%Y-%m-%d %H:%M:%S") -> str:
    """将 Unix 时间戳转换为指定格式的日期字符串"""
    return datetime.fromtimestamp(ts).strftime(fmt)


templates.env.filters["format_date"] = format_date


# 注册自定义过滤器：把 Markdown 文本渲染为 HTML（后台编辑器保存的是 Markdown）
def render_markdown(text: str) -> str:
    return markdown.markdown(text or "", extensions=["extra"])


templates.env.filters["markdown"] = render_markdown


# 注册全局函数：模板里直接 {{ paginate(total, page, page_size) }} 生成分页
def paginate(total, page=1, page_size=10, base_url=""):
    return Pagination(total, page, page_size, base_url).render()


templates.env.globals["pagination"] = paginate


# 注册全局函数：模板里直接 {{ markdown_editor(name='content', value=article.content,height=100, upload_url='/upload') }} 生成 Markdown 编辑器
def markdown_editor(name="content", value="", placeholder="使用 Markdown 语法编写正文...", height=320, upload_url=DEFAULT_UPLOAD_URL):
    return MarkdownEditor(name, value, placeholder, height, upload_url).render()


templates.env.globals["markdown_editor"] = markdown_editor
