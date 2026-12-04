# 来源与构成说明（NOTICE）

本项目由两部分组成，作者不同，请分别对待：

- **转换内核**（`converter\`）来自 [Bio-Laser/UMD_Converter](https://github.com/Bio-Laser/UMD_Converter)，原作者是 **Bio-Laser**，MIT 许可；
- **Windows 外壳与文档**（三个 `.bat`、`docs\`、`README.md` 等）由 **evenenenn** 编写，同样以 MIT 发布。

## 两段版权

| 部分 | 版权人 | 内容 |
| --- | --- | --- |
| `converter\umd2epub.py`、`converter\umd2epub\`、`converter\tests\` | **Bio-Laser**（原始 UMD_Converter 内核） | UMD 块结构解析、按书号抓取封面与插图、EPUB 打包 |
| `一键转换.bat`、`一键转换-不联网.bat`、`检查环境.bat`、`docs\`、`README.md` | **evenenenn**（外壳与文档） | 拖拽入口、批量与退出码、环境检查、中文提示、说明书 |

## 项目沿革

| 时间 | 形态 |
| --- | --- |
| 2026-10 | 转换内核先以 [Bio-Laser/UMD_Converter](https://github.com/Bio-Laser/UMD_Converter) 的形式发布，是纯命令行工具（`python umd2epub.py 书.umd`） |
| 2026-12 | 本项目在其之上加了拖拽外壳、默认补图、批量处理与说明书，并把内核内置进 `converter\`，做到解压即用 |

`converter\` 里的内核取自上游 **v1.1.0**，逐文件比对与上游一致（仅换行符不同），**未作修改**。因此内核若有 bug 或需要新特性，请以上游仓库为准；本项目只保证外壳这一层的体验。

## 许可

- 根目录 [LICENSE](LICENSE) 是完整的 MIT 文本，开头两行分别署名内核原作者与外壳作者：

  ```
  Copyright (c) 2026 Bio-Laser (original UMD_Converter core)
  Copyright (c) 2026 evenenenn (OneClick shell and modifications)
  ```

- `converter\LICENSE` 是上游内核自带的 MIT，署名 Bio-Laser，**保留原样**，用于让内核部分的来源可追溯。
- 上游的 MIT 允许再分发与修改，本项目因此可以内置这份内核，但**必须保留它的版权声明**——这就是 `converter\LICENSE` 不能删的原因。
- 再分发时请同时保留上述两处声明：把整个文件夹打包给别人，或者只取 `converter\` 当 Python 库用，都不要删 `LICENSE`。

## 与书籍内容的关系

本项目只做格式转换，不包含、不托管、不分发任何书籍或插图。
转换对象需由使用者自行合法取得，转换结果的版权仍归原作者与出版方。
