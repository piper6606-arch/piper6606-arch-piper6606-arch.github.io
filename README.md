# Ivy Manor Jewelry — 站点静态镜像

原站 `https://ivymanorjewelry.com`（Shopify / 935dbc）的整站静态存档，用于作品集展示。
抓取日期：2026-11-27。抓取时店铺共 148 个页面：124 个商品页 + 12 个合集页 + 10 个内容页 + 首页 + 博客。

## 怎么打开

**方式一（推荐，能正常加载所有资源）**

```bash
cd _shop1_mirror
python -m http.server 8000
# 浏览器打开 http://localhost:8000
```

**方式二**：直接双击 `index.html`。大部分页面能看，但部分脚本在 `file://` 协议下会被浏览器拦截。

**部署到线上**：把整个 `_shop1_mirror` 文件夹原样上传到任意静态空间（Netlify / Vercel / GitHub Pages / OSS）。
入口是根目录 `index.html`，站内链接都是相对路径，不需要改任何配置。

## 目录结构

```
_shop1_mirror/
├─ index.html            首页
├─ products/<handle>/    124 个商品页
├─ collections/<handle>/ 12 个合集页
├─ pages/<handle>/       10 个内容页（联系、配送、退换、隐私等）
├─ blogs/news/           博客
├─ cdn/, cart.js, ...    站点自身域名的资源（保持原 URL 结构，页面里的 /cdn/... 直接可解析）
└─ _assets/              第三方 CDN（cdn.shopify.com 等）的资源
```

## 已知限制

- **无结账功能**：购物车表单已改为 `javascript:void(0)`，链接指向 `/cart`、`/checkout`、`/account` 的一律失效（`title` 提示"存档版本：无结账功能"）。「ADD TO CART」按钮按要求保留，点击无反应。
- **动态接口失效**：Shopify 的推荐商品（related products）、搜索、购物车 AJAX、埋点像素、分期付款组件等依赖后端 API，静态环境下不会返回数据，但不会影响页面排版。
- **懒加载已关闭**：为让轮播/折叠区里的图片也能显示，HTML 里已移除 `loading="lazy"`。
- 原站在商品图里引用的 `?width=` 尺寸变体已合并成单份文件（本地取到的那一份），如需原始高清图见 `../_shop1_backup/images/`。

## 来源脚本

`D:\Shopify_Auto\_shop1_mirror_pw.py`（Playwright + Edge 渲染抓取，支持断点续抓与补抓缺失资源）
