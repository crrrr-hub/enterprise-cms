# 通用分页组件：任何列表页都能复用，传入 total / page / page_size 即可生成分页 HTML
# 样式已随 HTML 一起内嵌输出，复制本文件到其他项目即可直接使用，无需再引入外部 CSS。
from math import ceil

from markupsafe import Markup


# 内嵌样式：用 var(--accent, 默认值) 语法，宿主项目若在 :root 里定义了同名变量就自动沿用主题色，
# 没定义则用兜底默认值，所以拷到任何项目都能独立工作。class 统一加 pg- 前缀避免和宿主样式冲突。
_STYLE = """
<style>
.pg-pagination {
    display: flex;
    align-items: center;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 12px;
    padding: 16px 22px;
    border-top: 1px solid var(--border, #e5e9f2);
    font-size: 13px;
    font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", "PingFang SC",
        "Microsoft YaHei", "Helvetica Neue", Arial, sans-serif;
}
.pg-pagination__info { color: var(--text-muted, #6b7280); }
.pg-pagination__btns { display: flex; gap: 6px; }
.pg-page-btn {
    min-width: 34px;
    height: 34px;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    padding: 0 10px;
    border-radius: 8px;
    border: 1px solid var(--border, #e5e9f2);
    background: #fff;
    color: var(--text, #1f2937);
    cursor: pointer;
    text-decoration: none;
    transition: var(--transition, 0.2s ease);
}
.pg-page-btn:hover { border-color: var(--accent, #2f6bff); color: var(--accent, #2f6bff); }
.pg-page-btn--active {
    background: var(--accent, #2f6bff);
    border-color: var(--accent, #2f6bff);
    color: #fff;
}
.pg-page-btn--disabled { opacity: 0.4; pointer-events: none; }
</style>
"""


class Pagination:
    """通用分页类。

    后端只需要算出「总条数 total」和「当前页 page、每页条数 page_size」，
    模板里直接调用全局函数 `paginate(total, page, pageSize)` 就能得到一段自带样式的分页 HTML。

    样式随 HTML 内嵌输出，无需单独引入 CSS；配色通过 CSS 变量（--accent/--border/--text 等）
    自动适配宿主主题，未定义时使用内置默认值。页面出现多个分页时样式会重复内嵌，但 CSS
    幂等，不影响显示。
    """

    def __init__(self, total: int, page: int = 1, page_size: int = 10, base_url: str = ""):
        self.total = total
        self.page_size = max(1, page_size)
        self.base_url = base_url

        # 总页数 = 总条数 / 每页条数，向上取整（55 条每页 10 条 -> 6 页）
        self.total_pages = max(1, ceil(total / self.page_size))
        # 页码别越界：最小 1，最大 total_pages
        self.page = min(max(1, page), self.total_pages)

    # ---- 上一页 / 下一页 ----
    @property
    def has_prev(self) -> bool:
        return self.page > 1

    @property
    def has_next(self) -> bool:
        return self.page < self.total_pages

    # ---- 页码列表（页数多时用省略号，不会一口气全列出来）----
    @property
    def page_numbers(self):
        """返回带省略号的页码列表，例如 [1, '...', 4, 5, 6, '...', 28]"""
        total = self.total_pages
        cur = self.page

        if total <= 7:  # 页数不多，直接全部列出
            return list(range(1, total + 1))

        pages = [1]
        if cur > 4:
            pages.append("...")
        for p in range(max(2, cur - 1), min(total - 1, cur + 1) + 1):
            pages.append(p)
        if cur < total - 3:
            pages.append("...")
        pages.append(total)
        return pages

    def _url(self, page: int) -> str:
        """某个页码的链接（base_url 留空时用相对地址，适配任意路由）

        base_url 可以是纯路径，也可以携带已有的查询参数（如 ?cid=1&status=1），
        这里会自动追加 page/pageSize，保证筛选条件在翻页时不会丢失。
        """
        sep = "&" if "?" in self.base_url else "?"
        return f"{self.base_url}{sep}page={page}&pageSize={self.page_size}"

    def render(self) -> Markup:
        """拼出分页 HTML，样式已内嵌，无需外部 CSS"""
        prev_cls = " pg-page-btn--disabled" if not self.has_prev else ""
        next_cls = " pg-page-btn--disabled" if not self.has_next else ""
        prev = f'<a class="pg-page-btn{prev_cls}" href="{self._url(self.page - 1)}">‹</a>'
        next_ = f'<a class="pg-page-btn{next_cls}" href="{self._url(self.page + 1)}">›</a>'

        nums = []
        for p in self.page_numbers:
            if p == "...":
                nums.append(
                    '<span class="pg-page-btn pg-page-btn--disabled">…</span>')
            elif p == self.page:
                nums.append(
                    f'<span class="pg-page-btn pg-page-btn--active">{p}</span>')
            else:
                nums.append(
                    f'<a class="pg-page-btn" href="{self._url(p)}">{p}</a>')

        html = (
            _STYLE
            + '<div class="pg-pagination">'
            f'<div class="pg-pagination__info">共 {self.total} 条记录，当前第 {self.page} / {self.total_pages} 页</div>'
            '<div class="pg-pagination__btns">'
            + prev + "".join(nums) + next_
            + '</div></div>'
        )
        return Markup(html)
