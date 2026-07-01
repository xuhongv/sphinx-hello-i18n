# sphinx-hello-i18n

一个最小的 **Sphinx + Read the Docs 中英文双语** 示例工程：只有一个 Hello World 页面。

- 源语言：简体中文（`source/index.rst`）
- 英文：由 [sphinx-intl](https://sphinx-intl.readthedocs.io/) 的翻译文件生成（`source/locale/en/LC_MESSAGES/index.po`）
- 线上方案：Read the Docs 官方「单仓库 + 双项目关联」，语言切换器由平台自动提供

## 目录结构

```
sphinx-hello-i18n/
├─ source/
│  ├─ conf.py                 # 语言由 READTHEDOCS_LANGUAGE 决定，回退 zh_CN
│  ├─ index.rst              # Hello World 页面（中文源）
│  └─ locale/en/LC_MESSAGES/
│     └─ index.po            # 英文译文
├─ requirements.txt
├─ .readthedocs.yaml
└─ build_i18n.ps1            # 本地：更新翻译 + 构建中英文
```

## 本地构建（Windows PowerShell）

```powershell
pip install -r requirements.txt

# 一键：更新 .po + 构建中文(build\html) 与英文(build\html\en)
./build_i18n.ps1

# 仅构建
./build_i18n.ps1 -BuildOnly
```

打开 `build\html\index.html`（中文）或 `build\html\en\index.html`（英文）查看。

手动等价命令：

```powershell
sphinx-build -b html source build\html                    # 中文
sphinx-build -b html -D language=en source build\html\en  # 英文
```

## 翻译工作流

改了中文 `.rst` 后：

```powershell
./build_i18n.ps1 -UpdateOnly   # 刷新 .po（保留已译内容）
# 编辑 source\locale\en\LC_MESSAGES\*.po 的 msgstr，然后提交推送
```

## 部署到 Read the Docs（双项目）

1. 主项目（中文）：`Admin → Settings → Language` 设为 `Simplified Chinese (zh_CN)`。
2. 英文项目：用**同一个仓库**再 `Add project`，其 `Language` 设为 `English (en)`。
3. 关联：主项目 `Admin → Translations → Add translation` 选择英文项目。
4. 各构建一次。之后中文 `/zh-cn/latest/`、英文 `/en/latest/`，右下角弹窗可切换语言。
