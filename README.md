# Mu Peiling Codex Theme

![Theme preview](screenshots/preview-blurred.png)

一套适用于 Windows 版 Codex Dream Skin 的暖金深色主题包，包含两种壁纸构图：

- `centred-warm-dark`：人物居中，适合新建任务页。
- `right-warm-dark`：人物偏右，为左侧内容预留更多空间。

## 前置条件

先安装并启动 [Codex Dream Skin](https://github.com/Fei-Away/Codex-Dream-Skin)。本仓库是主题包，不包含其安装器、注入器或任何 Codex 用户数据。

## 一键安装（推荐）

下载并解压后，在主题包根目录右击 `install-theme.ps1`，选择“使用 PowerShell 运行”。

> **注意：默认安装会替换你现有的 Dream Skin 自定义样式。**
> 它不会覆盖 Dream Skin 的基础皮肤，但会替换 `dream-skin.css` 中托管标记之后的自定义 CSS。因此，如果你已经有自己的侧栏、玻璃效果或其他自定义规则，运行默认安装后将不再生效。脚本会先在主题包目录下创建 `backups` 文件夹，并保存旧样式副本。
>
> 只想安装壁纸和主题配置、保留已有样式时，请使用 `-ThemesOnly` 选项。

若 Windows 阻止执行，在同一目录打开 PowerShell 后运行：

```powershell
Unblock-File .\install-theme.ps1
powershell -NoProfile -ExecutionPolicy RemoteSigned -File .\install-theme.ps1
```

脚本会自动：

- 复制两套主题到 `%LOCALAPPDATA%\CodexDreamSkin\themes`；
- 将暖棕玻璃样式写入 Dream Skin 的托管自定义样式区，并在主题包的 `backups` 文件夹备份原有自定义样式；
- 保留 Dream Skin 的基础样式，不会覆盖整个皮肤文件。

完成后右击 Dream Skin 托盘图标，选择 **已保存主题** → 选择任一 Mu Peiling 主题 → **应用或重新应用**。若当前窗口未刷新，再使用桌面的 **Codex Dream Skin** 快捷方式重启 Codex。

运行 `install-theme.ps1 -ThemesOnly` 可只安装两套可切换主题，不修改你已有的共享样式。

## 手动安装（不运行脚本时）

无需在 Codex 设置里手动填写 `theme.json`，也不要只导入 `art.png`；那样只能换壁纸，不能保留本主题的焦点和深色配置。

1. 下载本仓库 ZIP 并解压。
2. 按你想要的构图，复制**整个文件夹**：
   - `themes/centred-warm-dark`：人物居中。
   - `themes/right-warm-dark`：人物偏右。
3. 在资源管理器地址栏粘贴并打开：`%LOCALAPPDATA%\CodexDreamSkin\themes`
4. 将上一步复制的文件夹粘贴到这里。完成后的路径应类似：
   `C:\Users\你的用户名\AppData\Local\CodexDreamSkin\themes\centred-warm-dark\theme.json`
   同一文件夹内还必须有 `art.png`。
5. 右击 Windows 任务栏通知区域的 Dream Skin 托盘图标，选择 **已保存主题**，再选择对应的主题名称。
6. 点击 **应用或重新应用**；若当前窗口未刷新，再使用桌面的 **Codex Dream Skin** 快捷方式重启 Codex。

### 只换壁纸（简化方式）

也可以在托盘图标中点 **更换背景图**，选择 `art.png`。这只会替换当前壁纸；它不会导入同目录的 `theme.json`，也不会自动创建一个可切换的已保存主题。

### 应用暖棕玻璃样式（高级）

共享样式文件在 `shared/mu-peiling-red-glass.css`。它会统一侧栏、标题栏和输入框，并隐藏新建任务页的快速开始按钮。

1. 完全退出 Codex Dream Skin。
2. 打开：`%LOCALAPPDATA%\CodexDreamSkin\engine\assets\dream-skin.css`。
3. 找到这一行：`/* Windows Codex Dream Skin: Mu Peiling red-glass override.`
4. 保留这行之前的所有内容；将该行及其后的旧自定义样式替换为 `shared/mu-peiling-red-glass.css` 的完整内容。
5. 保存为 UTF-8，然后使用 **Codex Dream Skin** 快捷方式重新打开。

不要用本仓库的 CSS 覆盖整个 `dream-skin.css` 文件，否则会删除 Dream Skin 本体所需的基础样式。

## 说明

- 本主题与 OpenAI、Codex Dream Skin 原项目均无官方关联。
- CSS 以 MIT License 发布；壁纸见 [ASSETS-LICENSE.md](ASSETS-LICENSE.md)。
- 请遵守你所在地区适用的版权与平台规则。
