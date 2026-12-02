# 春光乍泄 1.0

Archive of Our Own 站点皮肤。深绿底、电影《春光乍泄》剧照底图，金绿强调色；正文仍用宋体系衬线。

布局与修复思路参考 **红灯雾海**（顶栏、筛选、弹窗、首页 splash 等），但本皮肤在**独立目录与分支**维护；仅配色与背景图不同，不与红灯雾海 PR 合并。

## 安装

1. 打开 [新建站点皮肤](https://archiveofourown.org/skins/new)。
2. 类型选 **Site Skin**，标题可写成 `春光乍泄`。
3. 把下面的 CSS 全文贴进文本框，保存并 **Update**。
4. 在 My Skins 里选用它。

**分支最新 CSS（贴进 AO3 后 Update）：**

`https://raw.githubusercontent.com/HSDCT1230/hsdct/cursor/ao3-chunguang-skin-ad56/ao3-chunguang-zhaoxie/chunguang-zhaoxie.css`

合并进 `main` 后可改用对应 commit 的 raw 地址。线上底图使用 **`chunguang-bg.jpg`**（AO3 不认 `.webp`），由 CSS 内 `raw.githubusercontent.com` 外链引用。

## 底图

- 源文件：`assets/chunguang-bg.jpg`（由剧照导出；`chunguang-bg.webp` 仅作本地素材）
- **剧照挂在 `html` 上**（`background-image: url(...)`），**不要**给 `#outer` 设外链 `url()`
- 若保存后剧照被剥掉：仍保留 `html { background-color: #1a2e24 }` 与 `#outer` 内阴影；可把同一 jpg 改挂在 `#outer #header` 或首页 `#main.docs.index`（勿用 `#outer` 根节点）

## 小组件 / 素材

`assets/components/` 含页脚装饰图（WebP），**仅本地预览**用；AO3 版 CSS 不含任何 webp / 组件 `url()`。预览里金绿纯色按钮替代图标。

## 目录

```
ao3-chunguang-zhaoxie/
├── chunguang-zhaoxie.css    # 贴进 AO3
├── assets/chunguang-bg.jpg  # AO3 外链底图
├── assets/chunguang-bg.webp # 本地
├── assets/kraft-paper-tile.webp
├── assets/film-grain-tile.webp
├── assets/components/*.webp  # 预览用小图标
├── preview/index.html
├── preview/home.html
├── preview/fandoms.html
└── LICENSE
```

## 本地预览

**`127.0.0.1` 只指向你正在操作的这台电脑。** 在 Cursor Cloud Agent 里起的预览服务，你在自己浏览器里打不开；须在本机仓库目录起服务。

### Windows（台式机 / 笔记本）

1. `git pull` 分支 `cursor/ao3-chunguang-skin-ad56`（或从 PR 拿到 `ao3-chunguang-zhaoxie` 文件夹）。
2. 双击 `ao3-chunguang-zhaoxie/preview-server.bat`，或在 PowerShell 里：

   ```powershell
   cd G:\code\<你的仓库路径>\ao3-chunguang-zhaoxie
   .\preview-server.ps1
   ```

3. 浏览器打开 <http://127.0.0.1:8765/preview/home.html>。

若提示「无法连接 / ERR_CONNECTION_REFUSED」：说明**本机还没运行**上面的脚本，或端口被占用（可把命令里的 `8765` 改成 `8877` 并改 URL 端口）。

**不要**在资源管理器里双击 `preview/home.html`（`file://` 协议常导致 CSS/字体加载不全）。

### macOS / Linux

```bash
cd ao3-chunguang-zhaoxie
python3 -m http.server 8765 --bind 127.0.0.1
```

- <http://127.0.0.1:8765/preview/index.html>
- <http://127.0.0.1:8765/preview/home.html>
- <http://127.0.0.1:8765/preview/fandoms.html>

## AO3 消毒器 / 保存约束

同红灯雾海：无 `calc()`、`caret-color`、`-webkit-text-fill-color`、`pointer-events`；`#header` 与 `#inner` 并列，顶栏写在 `#outer #header` 上。

**春光 1.0 额外遵守（避免 Update 失败）：**

| 项 | 做法 |
| --- | --- |
| 图片格式 | 仅 **`chunguang-bg.jpg`** 一处 `url()`；全文无 `.webp` |
| 背景 url 位置 | 只在 **`html`**；`#outer` 与各层 `background-image: none` 或纯色/渐变 |
| 多层背景 | 禁止 `url(...), linear-gradient(...)` 等同条叠加 |
| 首页敞口 | 卡片在 `#outer #inner #main:not(.docs.index)`，真站首页 ` #main.docs.index` 不需要 `:has()` 也能铺满 |
| `:has()` | 仍保留首页 `#outer` 内阴影微调；若被剥，回退为默认 `#outer` 阴影 |
| `@import` Google Fonts | 可能被剥；`font-family` 已写 `montserrat` / `raleway` / `arial` 栈 |
| 页脚纹理 | 牛皮纸/胶片用 `background-color`、`box-shadow`、`border: double` 模拟，无 `::before` 外链 |

## 许可

见 [LICENSE](LICENSE)。底图版权归原作者所有；在 AO3 使用请遵守 AO3 与图片来源规定。