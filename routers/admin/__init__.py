from .manager import manager_router
from .focus import focus_router
from .article import article_router
from .nav import nav_router
from .product import product_router
from .category import category_router
from .comment import comment_router
from .settings import settings_router


__all__ = ["manager_router", "focus_router",
           "article_router", "nav_router", "product_router",
           "category_router", "comment_router", "settings_router"]
