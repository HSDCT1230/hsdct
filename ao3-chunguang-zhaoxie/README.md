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

合并进 `main` 后可改用对应 commit 的 raw 地址。背景图 `assets/chunguang-bg.webp` 已托管，CSS 内自动引用。

## 底图

- 源：`chunguang-bg.webp`（春光乍泄剧照）
- CSS 内通过 `raw.githubusercontent.com/.../ao3-chunguang-zhaoxie/assets/chunguang-bg.webp` 引用，无需在 AO3 单独上传。

## 小组件 / 素材

`assets/components/` 已含页脚装饰图（拥抱 / 云 / 水瓶 / 拖鞋 WebP），CSS 内以 GitHub raw 钉版本。新增素材时改 raw 提交 SHA，并注意 AO3 消毒器可能剥掉部分 `background-image` 外链。

## 目录

```
ao3-chunguang-zhaoxie/
├── chunguang-zhaoxie.css    # 贴进 AO3
├── assets/chunguang-bg.webp
├── assets/kraft-paper-tile.webp
├── assets/film-grain-tile.webp
├── assets/components/*.webp  # 页脚等小图标
├── preview/index.html      # 预览导航
├── preview/home.html       # 首页 splash
├── preview/fandoms.html    # Fandoms 列表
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

## AO3 约束

同红灯雾海：无 `calc()`、`caret-color`、`-webkit-text-fill-color`；`#header` 与 `#inner` 并列，顶栏规则写在 `#outer #header` 上。

**消毒器额外限制（春光 1.0 已遵守）：**

- 剧照用 **`chunguang-bg.jpg`**（AO3 不认 `.webp`）；挂在 **`html`** 上，不要给 `#outer` 设 `background-image` url
- `#outer` 的 `background-image` 不能为外链 `url()`；不能 `linear-gradient` 与 `url` 逗号叠放
- 禁止 `pointer-events`
- 禁止在 `::before` / `::after`、`#inner`、页脚模块等使用外链纹理 `background-image`（页脚小图标仅本地预览；AO3 上为金绿纯色按钮）
- 牛皮纸/胶片质感改用 `background-color`、`box-shadow`、`double` 边框模拟

## 许可

见 [LICENSE](LICENSE)。底图版权归原作者所有；在 AO3 使用请遵守 AO3 与图片来源规定。