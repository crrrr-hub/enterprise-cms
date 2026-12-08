
import math
from typing import Annotated

from fastapi import APIRouter, Form, Query, Request

from core import templates, MysqlDB


index_router = APIRouter(tags=["default"])


# 定义获取nav的方法
def get_nav():
    with MysqlDB() as DB:
        nav_list = DB.find_all(
            "select * from nav where status = 1 order by sort desc,id asc")
    return nav_list


@index_router.get("/")
async def root(request: Request):
    # 获取导航数据
    with MysqlDB() as DB:
        # 获取轮播图数据
        focus_list = DB.find_all(
            "select * from focus where status = 1 order by sort desc,id asc")

        best_articles = DB.find_all(
            "select * from articles where status = 1 AND is_best=1 order by sort desc,id asc limit 3")

    return templates.TemplateResponse(
        request,
        name="default/index.html",
        context={
            "nav_list": get_nav(),
            "key": "index",  # 用于选中导航栏的样式
            "focus_list": focus_list,
            "best_articles": best_articles
        }
    )


@index_router.get("/about")
async def about(request: Request):

    return templates.TemplateResponse(
        request,
        name="default/about.html",
        context={
            "nav_list": get_nav(),
             "key": "about",  # 用于选中导航栏的样式
        }
    )


@index_router.get("/product")
async def product(request: Request):
    return templates.TemplateResponse(
        request,
        name="default/product.html",
        context={
             "nav_list": get_nav(),
             "key": "product"  # 用于选中导航栏的样式
        }
    )


@index_router.get("/articles")
async def article_list(request: Request, page: Annotated[int, Query(gt=0)] = 1, page_size: Annotated[int, Query(gt=0)] = 5):

    skip = (page - 1) * page_size
    limit = page_size
    articles_sql = f"select a.id,a.title,a.author,a.description,a.add_time,c.`name` from articles a INNER JOIN article_cate c ON a.cid=c.id LIMIT {skip},{limit}"
    total_count_sql = f"select count(*) as c from articles"
    # 查询所有文章
    with MysqlDB() as DB:
        articles = DB.find_all(articles_sql)

        total = DB.find_one(total_count_sql).get("c")

    return templates.TemplateResponse(
        request,
        name="default/articles.html",
        context={
            "nav_list": get_nav(),
            "articles": articles,
            "key": "articles",  # 用于选中导航栏的样式
            "total": total,
            "page": page,
            "page_size": page_size
        }
    )


@index_router.get("/articles/{id}")
async def article_detail(request: Request, id: int):
    # 获取当前文章
    article_sql = f"select a.id,a.title,a.author,a.description,a.add_time,a.content,c.`name` from articles a INNER JOIN article_cate c ON a.cid=c.id AND a.id={id}"
    # 获取热门文章
    best_article_sql = f"select a.id,a.title,a.author,a.description,a.add_time,a.content,c.`name` from articles a INNER JOIN article_cate c ON a.cid=c.id AND a.is_best=1 AND a.id not IN({id}) AND a.id>{id} LIMIT 0,3"

    best_article_sql_no_data = f"select a.id,a.title,a.author,a.description,a.add_time,a.content,c.`name` from articles a INNER JOIN article_cate c ON a.cid=c.id AND a.is_best=1 AND a.id not IN({id}) LIMIT 0,3"
    with MysqlDB() as DB:
        article = DB.find_one(article_sql)
        best_articles = DB.find_all(best_article_sql)
        # 如果没有数据，则查询前3条
        if len(best_articles) < 3:
            best_articles = DB.find_all(best_article_sql_no_data)

    return templates.TemplateResponse(
        request,
        name="default/article_detail.html",
        context={
            "nav_list": get_nav(),
            "article": article,
            "best_articles": best_articles,
             "key": "articles"  # 用于选中导航栏的样式
        }
    )


@index_router.get("/contact")
async def contact(request: Request):
    return templates.TemplateResponse(
        request,
        name="default/contact.html",
        context={
             "nav_list": get_nav(),
             "key": "contact"  # 用于选中导航栏的样式
        }
    )


@index_router.post("/addContact")
async def add_contact(
    request: Request,
    # name  company  email  phone subject message
    name: str = Form(...),
    company: str = Form(...),
    email: str = Form(...),
    phone: str = Form(...),
    subject: str = Form(...),
    message: str = Form(...)

):

    # 获取数据给数据库增加数据
    with MysqlDB() as DB:
        DB.insert(
            f"insert into messages (name,company,email,phone,subject,message) values ('{name}','{company}','{email}','{phone}','{subject}','{message}')")
        # 重新渲染到contact页面

    return templates.TemplateResponse(
        request,
        name="default/contact.html",
        context={
             "nav_list": get_nav(),
             "key": "contact",  # 用于选中导航栏的样式
             "success": "提交成功"
        }
    )
