# ChangeLog

此处记载了 ecnuthesis 中所有值得留意的改动。

记载格式参照 [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)。

## [Unreleased]

### Added

- 新增 `style/float` 接口，支持统一或分别设置图、表的编号层级（全文、章、节）以及编号分隔符。
- 新增宋体、黑体、仿宋、楷书字体切换命令。
- 新增 `style/chapter-numbering`、`style/section-numbering`、`style/subsection-numbering`、`style/subsubsection-numbering`、`style/paragraph-numbering` 接口，支持为一至五级标题分别指定阿拉伯数字（`arabic`）或中文数字（`chinese`）编号样式。
- 新增 `draft` 和 `final` 文档类选项，支持切换草稿模式和正式模式（默认为正式模式）。

### Changed

- 完善错误与警告提示。
- 基础文档类由 `ctexrep` 切换为 `ctexbook`，保留默认单面排版和任意页开章。
- 调整博士、硕士学位论文中英文内封面顶部信息栏的行距，以及中文内封面校标、英文校名和中英文学位论文标题之间的间距。

### Fixed

- 修复自定义内封面信息栏时，`\field` 命令使用不可用字段可能导致标签错误和编译卡死的问题。
- 修复未设置 `info/month` 时博士、硕士学位论文英文内封面编译失败的问题。
- 修复双面排版时中英文摘要、目录、插图目录及表格目录未始终从奇数页开始的问题。
- 修复本科生毕业论文内封面及声明页的页边距设置未完全生效的问题。
- 修复部分 PDF 书签可能指向上一页的问题。
- 修复博士、硕士学位论文英文内封面中学校代码和学号的标签与数字基线未对齐的问题。

## [1.3] - 2026-12-20

### Added

- 博士、硕士学位论文新增“答辩委员会成员页”(#41)
- `style/font-cjk` 新增 `yinshui` 选项，以支持调用[饮水字体](https://github.com/CTeX-org/yinshui)

### Changed

- `\frontmatter` 命令前的页面页码以小写字母表示
- Linux 系统下 `style/font-cjk` 的默认值由 `fandol` 改为 `yinshui`

## [1.2] - 2026-12-09

### Added

- 新增 `openany` 和 `openright` 文档类选项，以支持正文中每一章从奇数页（在右）开始
- 增加对 LuaTeX 的支持
- 博士、硕士学位论文支持在正文区域以 `\aideclarationpage` 形式生成“使用人工智能工具声明页”
- 内封面、声明页（包括版权声明页和使用人工智能工具声明页）增加 PDF 书签
- `\ecnusetup` 命令的 `style/font-cjk` 配置项新增 `ubuntu` 选项。该选项中，正文字体（宋体）选用 Noto Serif CJK SC 字体，无衬线字体（黑体）选用 Noto Sans CJK SC 字体，等宽字体（仿宋）选用朱雀仿宋字体，楷体选用文鼎 PL 简中楷字体

### Changed

- 将 `\ecnusetup` 命令中的 `info/degree` 接口移至文档类选项
- 将内封面与声明页的页面编号方式更改为使用大写字母
- 生成内封面的 `\innercover` 命令支持自定义信息栏字段的顺序与标签文字
- 当 `\ecnusetup` 命令当 `style/font-cjk` 配置项的值为 `auto` 时，若当前系统非 Windows 和 macOS 时，则检测当前操作系统是否存在 Noto Serif CJK SC，若存在则使用 `ubuntu` 选项对应字体，否则使用 `fandol` 选项对应字体
- 支持正文区域以 `\declarationpage` 形式手动生成版权声明页

### Removed

- 去除 `style/declaration-src` 接口。声明页引入外部 PDF 文件需在 `\declarationpage` 或 `\aideclarationpage` 的可选参数中进行配置，且需要手动在导言区引入 `pdfpages` 宏包

### Fixed

- 修复本科生毕业论文的内封面和声明页的页面边距设置错误
- 修复本科生毕业论文的声明页的排版格式错误
- 修复专业学位博士论文的中文内封面校徽下的中英文标题与学校提供的模板不一致的问题

## [1.1] - 2026-05-28

### Added

- 为自定义环境增加标题相关配置项
- 新增 ecnuvi 宏包，使用 TikZ 绘制内封面校徽图案

### Fixed

- 使用 `declaration-src` 接口插入扫描的声明页文件后显示空白页的问题

## [1.0] - 2026-04-20

### Added

- 实现博士、硕士学位论文模板功能
- 文档类选项新增 `cover` 字段，可自由控制是否生成内封面
- 增加 `style/footnote` 字段，用于设置脚注编号

### Changed

- 将 `info/*` 接口 与 `style/*` 接口的名称进行调整
- 关键词与摘要正文间距设置为胶水距离
- `style/font-cjk` 新增 `auto` 选项，自动选择中文字体
- `info/title` 字段支持使用换行符 `\\`

### Fixed

- 摘要页标题与正文的间距
- 本科生毕业论文页眉横线宽度为 0.5 pt

## [0.3] - 2024-04-16

### Changed

对模板进行了重构，包括：

1. 将原先单一的 .cls 文件重构为 .ins 文件和 .dtx 文件， .dtx 文件使源代码更为易读、文档的模板也更为方便；
2. 将 `\ecnuSetup` 命令中的 `style/fontMath` 选项更改为 `style / font` 选项，使更改全文的西文字体成为可能；
3. 根据最新的模板要求修正了一些格式错误，包括参考文献项的字体大小、页眉字体格式等。

## [0.2] - 2023-04-17

### Fixed

修复了封面信息会出现 Underfull 提示的问题。

### Added

1. 增加声明页的实现
2. 增加 `style / declarationPage` 选项，用于插入扫描版论文声明页。若该选项为空，则生成模板预定义的声明页。该选项默认为空。

## [0.1.5] - 2023-04-13

### Fixed

1. 修复了在 TeX Live 2023 中的排版异常问题
2. 修正目录行距
3. 修正目录标题字体大小
4. 修正页眉和页脚的位置
5. 修正题注超过一行时会左对齐的问题
6. 修正中文关键词字体

### Added

增加 `info / graduationYear` 选项，用于指定内封面毕业届别。若该选项未定义，则内封面毕业届别将被默认设置为 `year` 的值。

## [0.1.4] - 2023-03-16

### Fixed

1. 更改脚注编号为上标
2. 将摘要等标题加粗，目录标题改为宋体
3. 将页眉改为论文题目，页眉页脚字体改为小五号
4. 将中文“摘要：”的字体改为宋体
5. 将中文关键词的分隔符改为全角逗号
6. 使目录只显示到两级
7. 使附录中的章节不显示在目录中

## [0.1.3] - 2021-05-11

### Fixed

1. 修正了标题字号
2. 改进了输出非打印版 PDF 文件的内嵌页码 (与页脚显示的效果无关)
3. 取消了参考文献输出时缺失出版地的显示
4. 修正了在正文中交叉引用附录的内容时错误的超链接

## [0.1.2] - 2021-04-17

### Fixed

1. 修正了附录中章节的编号及显示。
2. 修正了英文摘要及关键词的字体。

### Added

模板中默认添加了对 `bicaption` 和 `booktabs` 两个宏包的引用，前者提供了符合学校要求的双语图表注释，后者提供了三线表所需要的组件。


## [0.1.1] - 2021-03-22

### Added

在 `style` 设置中增加了 `fontMath` 的设置接口，以便使用者更加方便地更换数学公式字体。

[1.3]: https://github.com/Koyamin/ecnuthesis/releases/tag/v1.3
[1.2]: https://github.com/Koyamin/ecnuthesis/releases/tag/v1.2
[1.1]: https://github.com/Koyamin/ecnuthesis/releases/tag/v1.1
[1.0]: https://github.com/Koyamin/ecnuthesis/releases/tag/v1.0
[0.3]: https://github.com/Koyamin/ecnuthesis/releases/tag/v0.3
[0.1.5]: https://github.com/Koyamin/ecnuthesis/releases/tag/v0.1.5
