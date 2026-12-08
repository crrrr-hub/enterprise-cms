# 鸿芯智谷 · 企业官网 CMS 内容管理系统

基于 **FastAPI + Jinja2 + MySQL** 的企业官网内容管理系统，把新闻、产品、案例、轮播图、导航等页面元素抽象为可管理的数据，运营人员通过可视化后台即可完成内容发布、更新和下架。

## 技术栈

- FastAPI + Starlette Session 中间件（后台登录态）
- Jinja2 服务端渲染（前台官网 + 后台管理）
- MySQL 8.0（`yunqi.sql` 为建库脚本）
- 图形验证码、Markdown 富文本编辑

## 功能模块

| 模块 | 说明 |
| --- | --- |
| 管理员 | 登录、验证码、退出；`/admin` 全站登录拦截 + 白名单 |
| 轮播图 | 首页 Banner 增删改查、图片上传 |
| 文章管理 | 文章 CRUD、封面图、排序、上下架 |
| 栏目管理 | 文章分类的增删改查 |
| 产品管理 | 产品 CRUD、产品图上传 |
| 导航管理 | 前台导航项配置 |
| 评论管理 | 访客评论审核与删除 |
| 系统设置 | 站点信息配置 |

## 目录结构

```
.
├── app.py                 # 应用入口、Session 中间件、后台登录拦截
├── core/                  # 数据库、分页、模板、Markdown 编辑器
├── routers/
│   ├── default/           # 前台官网路由
│   └── admin/             # 后台路由（manager/focus/article/nav/product/category/comment/settings）
├── templates/             # Jinja2 模板（default 前台、admin 后台）
├── static/                # css / js / images / uploads
└── yunqi.sql              # 数据库结构与初始数据
```

## 快速开始

```bash
# 1. 导入数据库
mysql -uroot -p < yunqi.sql

# 2. 安装依赖并启动（使用 uv）
uv sync
uv run uvicorn app:app --reload --port 8000
```

启动后访问：

- 前台官网：`http://127.0.0.1:8000/`
- 后台管理：`http://127.0.0.1:8000/admin/manager/login`

数据库连接信息在 `core/database.py` 中配置。生产部署前请把 `app.py` 中的 `SessionMiddleware.secret_key` 替换为随机值。

## 说明

`static/uploads/` 为用户上传内容，不纳入版本库。
