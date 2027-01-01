# Beyond the Workshop（远方与工坊）

一个面向 Minecraft Java Edition 的大型 NeoForge 整合包项目，围绕**探险、生存、建筑、农业、机械自动化与多人社区**展开。

> 当前阶段：**P1 Alpha 核心原型已构建并发布，等待实际客户端与服务器运行测试**。当前 Alpha 仅包含 9 个锁定模组元数据文件，不是完整整合包。

## 项目目标

- Minecraft Java Edition **1.21.1**
- NeoForge，Java 21（64 位）
- 以 Create（机械动力）及其适配附属、农业烹饪、世界探索和建筑装饰为核心
- 规划约 600 个客户端模组 JAR（包含必要前置库）；这是目标上限，不是凑数指标
- 重点照顾中低端电脑，性能不达标时优先删减低价值或重复模组
- 面向社区多人服务器设计任务、组队、领地保护、公共区域和备份机制
- 以 NeoForge 原生服务端作为兼容基线；Arclight 仅作为专项测试候选

## 主要内容方向

- **机械与工业：** Create、Create: Aeronautics 及经过版本核验的附属
- **农业与烹饪：** Farmer's Delight、森罗物语拆分后的独立子模组（逐项核验）
- **探险与世界：** 宏伟自然地形、生物群系、结构、遗迹、生物与旅行内容
- **建筑与生活：** 家具、装饰、实用工具、背包、地图与载具
- **多人协作：** 任务、组队、区块保护、聊天管理与服务器运维
- **性能与视觉：** 分层优化、低配预设和可选光影方案

## 项目文档

- [阶段性项目报告](docs/project-status-report.md)
- [整合包详细构建方案](docs/build-plan.md)
- [技术版本锁定矩阵](docs/version-matrix.md)
- [模组清单与收录规则](docs/mod-list.md)
- [性能优化与低配兼容指南](docs/performance-guide.md)
- [兼容性与测试记录](docs/compatibility.md)
- [Alpha 测试步骤](docs/alpha-test-plan.md)
- [Alpha 测试结果记录模板](docs/alpha-test-results-template.md)
- [安装说明](docs/installation.md)
- [服务器部署规划](docs/server-guide.md)
- [Alpha 专用服务器安装说明](server/alpha/README.md)

## 仓库结构

~~~text
Beyond-the-Workshop/
├── pack/
│   ├── pack.toml             # 核心版本确认后由 Packwiz 初始化
│   ├── index.toml            # 由 Packwiz 生成和维护
│   ├── mod-catalog.csv       # 模组审核台账
│   └── mods/                 # *.pw.toml 元数据
├── client/                   # 客户端预设
├── server/                   # 服务端覆盖配置与脚本（含 Alpha 安装引导）
├── scripts/                  # 校验和构建脚本
├── docs/                     # 项目文档
├── .github/workflows/        # 清单验证 CI 与 Alpha 客户端/服务器引导构建
├── README.md
├── LICENSE
└── CHANGELOG.md
~~~

客户端与服务端模组不会简单地整目录复制。每个条目必须标注 client-only、server-only、both 或 unknown，并记录精确版本、依赖、来源和许可。

## 构建和发布

采用 Packwiz 管理模组版本与运行侧元数据，主要客户端格式为 Modrinth `.mrpack`，服务端提供独立安装引导包。Alpha 0.1.0-alpha.1 已成功导出客户端包，并提供 Windows/Linux 原生 NeoForge 服务端安装脚本。

**获取 Alpha 测试包：** [下载 GitHub Alpha Pre-release 0.1.0-alpha.1](https://github.com/559fhc55/Beyond-the-Workshop/releases/tag/v0.1.0-alpha.1)。附件包含客户端 `.mrpack`、SHA-256 校验文件和 Windows/Linux 服务端引导 ZIP。也可查看[对应构建记录](https://github.com/559fhc55/Beyond-the-Workshop/actions/runs/53095503324)。

注意：CI 构建通过不代表 Minecraft 已在真实电脑上启动成功。Alpha 尚未完成单人世界、专用服务器或性能实测；详见 [Alpha 测试计划](docs/alpha-test-plan.md)。第三方 JAR 不会在未经许可的情况下重新上传到本仓库。

第三方 JAR 不会在未确认分发许可的情况下直接上传到公开仓库。

## 许可

本仓库自编写的代码和文档采用 MIT License，除非对应文件另有说明。第三方模组、资源包、数据包、字体、音效和图片仍受各自许可约束；MIT 不会自动覆盖这些内容。
