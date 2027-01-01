# Beyond the Workshop 阶段性项目报告

> 报告日期：2027-01-01  
> 项目阶段：P1 Alpha 核心原型构建完成，等待真实运行测试  
> 仓库：https://github.com/559fhc55/Beyond-the-Workshop  
> 当前版本：0.1.0-alpha.1（测试构建，不是正式发行版）

## 1. 项目概况

**Beyond the Workshop（远方与工坊）** 是一个面向 Minecraft Java Edition 的大型社区向整合包项目，核心玩法为探险、生存、建筑、农业烹饪、机械自动化和多人合作。

| 项目 | 当前决策 |
|---|---|
| Minecraft | Java Edition 1.21.1 |
| 模组加载器 | NeoForge |
| Java | Java 21，64 位 |
| 客户端规模目标 | 约 600 个模组 JAR 的规划上限，包含必要前置库 |
| 当前 Alpha | 8 个显式锁定模组项目 + 1 个自动解析依赖，共 9 个模组元数据文件 |
| 服务器 | 社区多人服务器方向；当前只有 Alpha 安装引导脚本 |
| 服务器核心 | NeoForge 原生服务端作为兼容基线；Arclight 仍是后续实验候选 |
| 本仓库许可 | 原创代码和文档采用 MIT；第三方内容遵循各自许可 |
| 分发方向 | Modrinth .mrpack 客户端包 + 服务端安装引导 ZIP + GitHub 文档和清单 |

600 是规划目标上限，不是必须完成的数量。任何模组若没有实际玩法价值、版本不兼容、造成明显性能问题或许可不清楚，都不应为了凑数加入。

## 2. 本阶段已完成事项

### 2.1 构建工程和自动化

- 建立 Packwiz 工作区，并由 CI 生成真实的 pack.toml、index.toml 和模组元数据。
- 锁定 Alpha 目标：Minecraft 1.21.1、NeoForge 21.1.247、Pack 版本 0.1.0-alpha.1。
- 构建脚本通过 Modrinth project ID 与不可变 version ID 锁定模组文件，避免自动选择其他版本。
- Packwiz CLI 在 CI 中固定到源码提交 170b22d785959dda5876b54b7f16e1b807a57fb6。
- 建立模组审核台账、Python 元数据校验脚本和 GitHub Actions 自动检查。
- 建立仓库忽略规则，排除缓存、日志、世界存档、密钥和临时构建目录。

### 2.2 Alpha 客户端包

GitHub Actions 已成功完成 Alpha 0.1.0-alpha.1 客户端 .mrpack 导出，并生成 SHA-256 校验文件。Packwiz 锁定索引包含 9 个模组元数据：

1. Create 6.0.10
2. Create Aeronautics 1.3.3
3. Sable 2.0.7
4. Farmer's Delight 1.3.5
5. Tectonic 3.0.28
6. Lithostitched 1.8.1（Packwiz 自动解析的依赖）
7. ModernFix 5.29.2
8. FerriteCore 7.0.3
9. Embeddium 1.0.15（客户端侧）

此集合是小型核心垂直切片，不是 600 模组完整包，也没有加入完整任务、家具、装饰、生物和社区管理系统。

### 2.3 服务端安装引导

已建立 Windows 和 Linux 的 Alpha 原生 NeoForge 服务端安装脚本。引导包会：

- 从 NeoForged 官方 Maven 获取 NeoForge 21.1.247 安装器；
- 从 Packwiz 官方发布获取 Installer Bootstrap；
- 从项目固定提交读取 Packwiz 清单；
- 仅安装 both/server 运行侧的模组；
- 提供基础 server.properties 模板和启动辅助脚本。

引导 ZIP **不包含第三方模组 JAR**，实际安装时由服务器管理者的机器从官方来源获取。脚本不会自动接受 Minecraft EULA。

### 2.4 CI 运行记录

| 工作流 | 结果 | 说明 |
|---|---|---|
| [Alpha 构建 run 53095746758](https://github.com/559fhc55/Beyond-the-Workshop/actions/runs/53095746758) | Success | 固定 Packwiz 版本、导出客户端包、安装冒烟测试、打包服务端引导文件并发布 Pre-release |
| [模组清单校验 run 53095181512](https://github.com/559fhc55/Beyond-the-Workshop/actions/runs/53095181512) | Success | CSV 元数据校验 |
| GitHub Pre-release | 已发布 | [v0.1.0-alpha.1](https://github.com/559fhc55/Beyond-the-Workshop/releases/tag/v0.1.0-alpha.1)，附件含客户端包、SHA-256 和服务器引导 ZIP |

GitHub Pre-release 已作为长期下载入口发布；对应 Actions Artifact 另提供 30 天下载备份。

最新构建还通过了 Linux 服务端安装冒烟测试：CI 在临时目录成功安装 NeoForge 21.1.247、成功执行 Packwiz `-s server` 下载服务端/通用模组，并检查服务器目录生成和模组数量；同时确认客户端专用 Embeddium 未被装入服务端。测试没有启动 run.sh、没有接受 EULA，也没有验证实际登录与联机。

后续 CI 增加了 Linux 服务端安装冒烟测试：在临时目录实际运行 NeoForge 安装器和 Packwiz 服务端模组下载，并检查不会把 Embeddium 等客户端模组装入专用服务端。该冒烟测试尚在首次执行中；通过后也只表示安装文件流程成功，不表示服务器已启动或可以联机。

## 3. 尚未完成事项（重要）

本阶段完成的是**可下载构建产物、安装脚本和服务器安装文件冒烟测试**，不是“已经实际启动并验证可玩”。以下事项还没有完成：

- 尚未在真实 Windows/Linux 客户端启动 Alpha，也尚未创建并重载测试世界。
- 尚未验证 Aeronautics 移动结构在退出、重启和存档加载后的行为。
- 尚未在真实专用 NeoForge 服务器执行首次世界启动、玩家登录、断线重连和多人同步；CI 已完成安装器、模组下载和客户端/服务端侧别检查，但没有启动服务器进程。
- 尚未获得客户端 FPS、1% low、内存峰值、启动时间或服务器 TPS/MSPT 实测数据。
- 尚未验证 Arclight 和任何 Bukkit/Paper 插件组合。
- 尚未完成森罗物语拆分子模组的逐项版本、依赖和许可核验。
- 尚未加入完整任务线、领地、家具装饰、生物、结构和旅行内容。
- 尚未达到约 600 个模组的目标；当前只有 9 个元数据锁定项。
- 尚未发布正式版，也尚未确定 Alpha 存档升级到后续地形/注册表变动版本的迁移策略。

**CI 成功仅证明清单检查、脚本语法和包导出流程成功，不能证明 Minecraft 启动、世界生成或模组运行兼容。**

## 4. 主要技术和兼容性风险

| 风险 | 当前处理 |
|---|---|
| Sable 使用较多 Mixin，可能与其他模组冲突 | Alpha 保持小型核心组合；先测试 Aeronautics/Sable，再扩展更多模组 |
| Tectonic 与其它主地形生成器互相影响 | Alpha 暂用 Tectonic；Realistic Tectonics 0.1.8 作为独立替换测试，不得同世界叠加 |
| Create/Aeronautics 版本或依赖变化 | 通过 Packwiz 锁定版本，升级需要回归 |
| 优化模组重写相同渲染/逻辑路径 | Embeddium、ModernFix、FerriteCore 分层验证；光影和实验线程优化暂不加入 |
| 客户端/服务端运行侧不同 | 由 Packwiz 元数据标记；服务器通过 server 侧筛选安装 |
| 第三方内容许可 | 优先通过官方平台下载，不将未授权 JAR 重新托管 |

## 5. 下一阶段：实际运行验收

按以下顺序执行：

1. 从 [GitHub Alpha Pre-release](https://github.com/559fhc55/Beyond-the-Workshop/releases/tag/v0.1.0-alpha.1) 下载 .mrpack 并导入全新启动器实例。
2. 使用 Java 21 和 NeoForge 21.1.247，测试主菜单、新世界、Tectonic 地形及存档重载。
3. 单独检查 Create、Aeronautics、Sable 和 Farmer's Delight 的基本功能。
4. 使用服务器引导 ZIP 在全新目录安装原生 NeoForge 服务端；阅读 EULA 并自行决定是否接受。
5. 先进行 1–2 名玩家小规模联机，验证区块加载、重连、移动结构和存档。
6. 填写 [Alpha 测试结果模板](alpha-test-results-template.md)，并根据日志和性能数据修复问题。
7. 通过上述门槛后，才进入 P2 内容扩展阶段。

## 6. 项目结论

项目已从方案设计推进到 **P1 Alpha 构建完成**：客户端 .mrpack、Packwiz 锁定清单、自动校验和 Windows/Linux 服务端安装引导均已建立。现在已经具备开始实际安装测试的文件基础，但仍需用户机器完成客户端与服务器运行验证。接下来最重要的是获得真实启动和联机反馈，而不是继续盲目增加模组数量。
