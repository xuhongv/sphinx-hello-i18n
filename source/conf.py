# -*- coding: utf-8 -*-
# Sphinx 配置文件：中英文双语示例工程

import os

# -- 项目信息 ----------------------------------------------------------------
project = u'Hello World 示例'
copyright = u'2026, Example'
author = u'Example'
release = u'1.0'

# -- 基础配置 ----------------------------------------------------------------
extensions = []
templates_path = ['_templates']
exclude_patterns = []
master_doc = 'index'

# -- 国际化 (i18n) 配置 ------------------------------------------------------
# 语言由 Read the Docs 为每个项目注入的环境变量 READTHEDOCS_LANGUAGE 决定，
# 从而实现「同一仓库、多个 RTD 项目、各构建一种语言」的官方翻译方案；
# 本地构建（无该环境变量）时回退为简体中文 zh_CN。
language = os.environ.get('READTHEDOCS_LANGUAGE', 'zh_CN')

# 翻译文件（.po/.mo）存放目录，相对于本 source 目录
locale_dirs = ['locale/']
# 每个 rst 生成独立的 pot 文件，便于分文件维护翻译
gettext_compact = False
# 为每个可翻译条目生成 uuid，源文更新时尽量保留已翻译内容
gettext_uuid = True

# -- HTML 输出 ---------------------------------------------------------------
html_theme = 'sphinx_rtd_theme'
