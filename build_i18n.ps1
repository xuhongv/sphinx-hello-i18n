<#
.SYNOPSIS
    本地多语言工作流：更新翻译 .po + 构建中英文 HTML（仅本地预览用）。
.DESCRIPTION
    线上采用 Read the Docs 官方翻译方案（同一仓库 + 两个已关联的 RTD 项目，
    各构建一种语言），语言切换器由平台自动提供；本脚本仅用于本地预览与翻译更新。
.EXAMPLE
    ./build_i18n.ps1            # 更新翻译并构建中英文
    ./build_i18n.ps1 -BuildOnly # 仅构建
    ./build_i18n.ps1 -UpdateOnly# 仅更新 .po
#>
param(
    [string]$SourceDir = 'source',
    [string[]]$Languages = @('en'),
    [switch]$UpdateOnly,
    [switch]$BuildOnly
)

$ErrorActionPreference = 'Stop'
$BuildDir = 'build'
$GettextDir = Join-Path $BuildDir 'gettext'
$HtmlDir = Join-Path $BuildDir 'html'
$LocaleDir = Join-Path $SourceDir 'locale'

function Update-Translations {
    Write-Host '提取可翻译文本并更新 .po 文件...' -ForegroundColor Cyan
    sphinx-build -b gettext $SourceDir $GettextDir
    if ($LASTEXITCODE -ne 0) { throw 'gettext 提取失败' }
    foreach ($lang in $Languages) {
        sphinx-intl update -p $GettextDir -l $lang -d $LocaleDir
        if ($LASTEXITCODE -ne 0) { throw "sphinx-intl 更新失败: $lang" }
    }
    if (Test-Path $GettextDir) { Remove-Item -Recurse -Force $GettextDir }
    Write-Host "翻译文件已更新: $LocaleDir" -ForegroundColor Green
}

function Build-Docs {
    Write-Host "构建中文站点 -> $HtmlDir ..." -ForegroundColor Cyan
    sphinx-build -b html $SourceDir $HtmlDir
    if ($LASTEXITCODE -ne 0) { throw '中文站点构建失败' }
    foreach ($lang in $Languages) {
        $out = Join-Path $HtmlDir $lang
        Write-Host "构建 $lang 站点 -> $out ..." -ForegroundColor Cyan
        sphinx-build -b html -D language=$lang $SourceDir $out
        if ($LASTEXITCODE -ne 0) { throw "$lang 站点构建失败" }
    }
    Write-Host '构建完成' -ForegroundColor Green
}

if ($BuildOnly) { Build-Docs }
elseif ($UpdateOnly) { Update-Translations }
else { Update-Translations; Build-Docs }
