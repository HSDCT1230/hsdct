# 春光乍泄 1.0

Archive of Our Own 站点皮肤。深绿底、电影《春光乍泄》剧照底图，金绿强调色；正文仍用宋体系衬线。

与 **红灯雾海** 同一套布局与修复逻辑（顶栏、筛选、弹窗、首页 splash 等），仅配色与背景图不同。

## 安装

1. 打开 [新建站点皮肤](https://archiveofourown.org/skins/new)。
2. 类型选 **Site Skin**，标题可写成 `春光乍泄`。
3. 把下面的 CSS 全文贴进文本框，保存并 **Update**。
4. 在 My Skins 里选用它。

合并进 `main` 后的 CSS 地址见仓库该目录下的 `chunguang-zhaoxie.css`；背景图在 `assets/chunguang-bg.webp`（当前源自豆瓣公开图，已托管到本仓库 raw）。

## 底图

- 源：`chunguang-bg.webp`（春光乍泄剧照）
- CSS 内通过 `raw.githubusercontent.com/.../ao3-chunguang-zhaoxie/assets/chunguang-bg.webp` 引用，无需在 AO3 单独上传。

## 小组件 / 素材

若你有本机 `皮肤` 文件夹里的小图标或装饰图，可放到本仓库 `ao3-chunguang-zhaoxie/assets/components/` 并说明用途，再在 CSS 里引用 `raw` 地址。当前 1.0 未嵌入外部小组件，避免 AO3 消毒器与外站防盗链问题。

## 目录

```
ao3-chunguang-zhaoxie/
├── chunguang-zhaoxie.css    # 贴进 AO3
├── assets/chunguang-bg.webp
├── preview/index.html
└── LICENSE
```

## AO3 约束

同红灯雾海：无 `calc()`、`caret-color`、`-webkit-text-fill-color`；`#header` 与 `#inner` 并列，顶栏规则写在 `#outer #header` 上。

## 许可

见 [LICENSE](LICENSE)。底图版权归原作者所有；在 AO3 使用请遵守 AO3 与图片来源规定。