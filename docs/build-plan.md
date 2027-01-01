# Beyond the Workshop 整合包详细构建方案

> 方案版本：0.1  
> 编写日期：2027-01-01  
> 目标游戏：Minecraft Java Edition 1.21.1  
> 目标加载器：NeoForge  
> Java：21（64 位）  
> 状态：Alpha 0.1.0-alpha.1 已由 GitHub Actions 成功构建；实际 Minecraft 客户端/专用服务器运行测试待完成

## 1. 构建目标与交付物

最终不是单纯的 mods 文件夹，而是一套可维护、可重复构建、可回退的整合包项目。

| 交付物 | 格式 | 用途 |
|---|---|---|
| 客户端整合包 | Modrinth .mrpack | 玩家导入启动器安装 |
| 服务器部署包 | .zip | 服务端配置、启动脚本、说明及服务端侧模组安装元数据 |
| 模组清单 | .csv / .md | 版本、来源、依赖、许可、运行侧 |
| 构建清单 | Packwiz TOML | 可追踪、可复现的模组索引 |
| 配置与任务 | 配置目录、KubeJS、任务数据 | 世界规则、配方、任务、低配预设 |
| 发布说明 | .md | 已知问题、升级事项和变更记录 |
| 校验信息 | SHA-256 清单 | 检查下载文件完整性 |

GitHub 仓库保存清单、配置、脚本、文档和必要的原创资源，不直接存放未经许可的第三方模组 JAR。构建成品通过 GitHub Releases 发布；大文件和二进制文件不作为普通 Git 提交内容。

## 2. 锁定技术基线

### 2.1 游戏和运行环境

- Minecraft Java Edition：1.21.1。
- NeoForge：21.1.247，当前固定为 Alpha 测试构建。该构建号已写入 Packwiz pack.toml，但尚未通过本项目真实客户端和服务器启动测试。
- Java：64 位 Java 21。NeoForged 的 1.21.1 开发文档要求 Java 21 JDK/64 位 JVM。
- 客户端和服务端必须使用兼容的 Minecraft、NeoForge 和模组版本。
- 每次正式构建记录 NeoForge 精确构建号，不使用“最新版”这种不可复现的描述。

参考：[NeoForged 1.21.1 Getting Started](https://docs.neoforged.net/docs/1.21.1/gettingstarted/)。

### 2.2 服务端核心选择

1. **首选兼容基线：NeoForge 原生服务端。** 先证明模组组合本身稳定。
2. **实验候选：Arclight。** 必须锁定具体构建和对应 NeoForge build，分别验证插件与模组。
3. Arclight 1.21.1 的发布记录中出现过 NeoForge 21.1.192；后续项目记录也出现过 21.1.228 的更新和启动验证，但不能据此推断任意 Arclight 文件都兼容任意 21.1.x。部署时必须匹配实际发布资产和依赖。
4. 如果关键玩法、区块生成、存档或管理功能发生异常，回退 NeoForge 原生服务端。

参考：[Arclight Releases](https://github.com/IzzelAliz/Arclight/releases)、[21.1.228 更新记录](https://github.com/IzzelAliz/Arclight/issues/2135)。

## 3. 整合包玩法架构

整合包要围绕一个清晰循环组织内容：

**探索发现 → 采集与生存 → 建设营地 → 农业和烹饪 → Create 自动化 → 远距离探索和社区工程。**

### 3.1 核心玩法层

| 模块 | 内容方向 | 收录原则 |
|---|---|---|
| 机械工业 | Create、Create: Aeronautics、适配附属 | 优先保证主线机械链、动力、移动结构和多人同步 |
| 农业烹饪 | Farmer's Delight、森罗系列独立子模组 | 逐个确认 NeoForge 文件、旧本体依赖和许可 |
| 宏观地形 | ReTerraForged、Realistic Tectonics、Tectonic 作为对照 | 每个测试世界只用一个主地形生成器 |
| 群系自然 | 树木、植被、群系和自然装饰 | 不让新增群系破坏主要地形尺度和现实感 |
| 结构探险 | 村庄、遗迹、地牢、洞穴与探索地点 | 检查结构是否适配山脉、峡谷和海岸 |
| 建筑装饰 | 家具、建筑材料、灯具、装饰和生活设施 | 合并重复功能，注意方块/物品数量和渲染成本 |
| 生物生态 | 动物、野生生物和宠物 | 控制同一区域的实体密度和生成频率 |
| 生活便利 | 背包、地图、旅行、指南针和墓碑等 | 优先减少重复工具，避免给服务端增加不必要负担 |
| 社区协作 | FTB Quests、FTB Teams、FTB Chunks 等候选 | 验证权限、任务同步和区块保护规则 |
| 性能与界面 | ModernFix、FerriteCore、Embeddium 等候选 | 分层测试；客户端与服务端分开筛选 |

### 3.2 建议的玩法节奏

- **开局：** 新手任务、基础生存、营地、食物和基础工具。避免一开始就要求大量自动化。
- **发展期：** 探索遗迹、建立农场、拓展建筑、逐步接触 Create 动力与运输系统。
- **进阶期：** 自动化生产、远距离旅行、航空探索和更大规模的建设。
- **社区期：** 公共交通、公共农场、社区工坊、任务活动和大型工程。

任务系统用于引导而不是强制线性限制。应提供探索、农业、建筑和机械等不同路线，让玩家可以合作或自由推进。

## 4. 模组筛选与锁版本流程

每个模组进入正式清单前必须满足以下条件：

1. 有明确的官方发布页或作者仓库。
2. 精确文件支持 Minecraft 1.21.1 和 NeoForge。
3. 所需依赖可以满足，且不存在重复依赖或版本冲突。
4. 运行侧清楚标记为 client、server 或 both。
5. 许可允许计划中的使用和分发方式；许可未知时先暂缓。
6. 进入小规模测试环境，至少通过启动和基础玩法验证。
7. 记录文件版本、项目链接、依赖、SHA-256、许可和测试结果。

### 模组状态

- **candidate：** 候选，未下载/未核验。
- **reviewed：** 版本、加载器和许可信息已核对。
- **tested：** 已进入测试实例，基础功能正常。
- **accepted：** 通过当前构建回归，可以进入发布清单。
- **blocked：** 有冲突、许可不明或性能问题，暂不纳入。

正式构建只从 accepted 清单生成。不要把“有 1.21.1 文件”误认为“与本整合包全部兼容”。

## 5. 项目目录和文件组织

建议逐步整理成以下结构：

~~~text
Beyond-the-Workshop/
├── pack/                         # Packwiz 主目录
│   ├── pack.toml
│   ├── index.toml
│   ├── .packwizignore
│   ├── mods/                     # *.pw.toml 元数据，不提交第三方 JAR
│   ├── config/                   # 通用/客户端配置
│   ├── defaultconfigs/           # 新世界默认配置
│   ├── kubejs/                   # 自定义配方和脚本
│   ├── quests/                   # 任务数据
│   ├── resourcepacks/            # 自制或有分发许可的资源包
│   └── options.txt               # 仅在确认适合分发时提供
├── client/
│   └── presets/
│       ├── low-spec/
│       ├── balanced/
│       └── visual/
├── server/
│   ├── overrides/
│   │   ├── config/
│   │   ├── defaultconfigs/
│   │   └── kubejs/
│   ├── scripts/
│   │   ├── start-linux.sh
│   │   └── start-windows.bat
│   └── README.md
├── scripts/
│   ├── validate-mod-list.py
│   ├── build-client.sh
│   ├── build-server.sh
│   └── make-checksums.sh
├── docs/
│   ├── mod-list.md
│   ├── performance-guide.md
│   ├── compatibility.md
│   ├── server-guide.md
│   ├── installation.md
│   ├── project-status-report.md
│   └── build-plan.md
├── .github/
│   └── workflows/
│       ├── validate.yml
│       └── release.yml
├── README.md
├── CHANGELOG.md
└── LICENSE
~~~

dist、构建缓存、下载缓存、运行日志、世界存档和临时解压目录应加入忽略规则；不要把玩家世界或服务器密钥提交到公开仓库。

## 6. Packwiz 建立和维护步骤

Packwiz 采用 Git 友好的 TOML 元数据管理整合包，并支持导出 Modrinth 与 CurseForge 格式，也支持对模组进行客户端/服务端区分。

参考：
- [Packwiz 项目](https://github.com/packwiz/packwiz)
- [Packwiz 创建整合包](https://packwiz.infra.link/tutorials/creating/getting-started/)
- [Packwiz 添加模组](https://packwiz.infra.link/tutorials/creating/adding-mods/)
- [Packwiz mod.pw.toml 格式](https://packwiz.infra.link/reference/pack-format/mod-toml/)

### 6.1 初始化

Alpha 工作区已经初始化并提交 pack.toml / index.toml。**日常构建不要重复执行 packwiz init**。仅在创建全新 Packwiz 项目时，才参考以下初始化步骤。

在本地克隆仓库后，进入 pack 目录：

~~~bash
packwiz init
~~~

初始化向导中设置：
- 名称：Beyond the Workshop
- Minecraft：1.21.1
- Mod Loader：NeoForge
- Loader Version：待版本矩阵通过后填写精确构建号
- Pack Version：0.1.0-dev.1（开发阶段示例）

Packwiz 会建立 pack.toml 和 index.toml。不要手工随意修改索引哈希。

### 6.2 添加模组

优先通过项目来源安装，并记录确切版本。例如：

~~~bash
packwiz modrinth install <project-or-slug>
packwiz curseforge install <project-or-id>
~~~

上述命令是流程示例，不代表现在已经选定或安装这些项目。每次安装后检查得到的版本和依赖；正式构建不要使用无审查的自动升级。

如果文件来源不能被 Packwiz 自动识别，需要按官方格式创建 .pw.toml 元数据，并记录下载 URL 与哈希。不能通过更改 URL 或重上传文件绕过作者分发限制。

### 6.3 标注运行侧

Packwiz 的 mod.pw.toml 支持：
- side = "client"：客户端/单人集成环境使用。
- side = "server"：专用服务端使用。
- side = "both"：客户端和服务端均使用。

例子仅展示字段，不对应某个实际模组：

~~~toml
name = "Example Mod"
filename = "example-mod.jar"
side = "both"

[download]
url = "https://example.invalid/example-mod.jar"
hash-format = "sha256"
hash = "REPLACE_WITH_REAL_SHA256"
~~~

不要把 example.invalid 或占位哈希用于真实构建。运行侧必须根据模组作者说明和实际测试确认，不能只凭模组名称判断。

### 6.4 更新索引和构建导出

当添加、修改或移除模组及配置文件后，运行：

~~~bash
packwiz refresh
~~~

Modrinth 客户端包导出：

~~~bash
packwiz modrinth export -o ../dist/Beyond-the-Workshop-0.1.0-dev.1.mrpack
~~~

CurseForge 客户端包（只有确认目标平台合规、模组可分发后才执行）：

~~~bash
packwiz curseforge export --side client -o ../dist/Beyond-the-Workshop-0.1.0-dev.1-curseforge.zip
~~~

Packwiz 支持导出 Modrinth 与 CurseForge 格式，但 CurseForge 格式对客户端/服务端侧标记与第三方模组有不同限制，必须检查最终导出内容和平台规则。

## 7. 第三方模组许可与发布合规

每个第三方模组、资源包、数据包、光影和字体都需要许可记录。

发布前逐项确认：
1. 该文件是否由 Modrinth 托管；必须确认是具体文件，不只是项目同名页面。
2. 若非 Modrinth 托管，是否有明确允许再分发的开源许可。
3. 项目说明是否明确允许整合包收录/分发。
4. 是否有作者针对本整合包的明确书面授权。
5. 是否存在必须附带的署名、链接或其他条件。
6. 对于 All Rights Reserved、无许可或许可不清楚的内容，默认不打包重新分发，先联系作者或更换替代品。

参考：[Modrinth 获取整合包许可](https://support.modrinth.com/en/articles/8797527-obtaining-modpack-permissions)、[CurseForge 整合包提交要求](https://support.curseforge.com/support/solutions/articles/9000197908)。

GitHub 的 MIT License 只适用于本仓库中确实由项目作者创作并采用 MIT 的内容，不能覆盖第三方模组。

## 8. 客户端构建流程

Alpha 0.1.0-alpha.1 已通过 GitHub Actions 成功导出 Modrinth .mrpack，并与 SHA-256 文件一起上传到 Actions Artifact。干净启动器导入和 Minecraft 实际启动仍待用户机器验证。

1. 选择一个已通过回归的 Git commit/tag。
2. 检查 pack.toml 中的 Minecraft 和 NeoForge 版本。
3. 执行 packwiz refresh。
4. 执行模组清单校验脚本，检查重复文件、依赖缺失、状态不是 accepted 的条目和哈希缺失。
5. 执行 packwiz modrinth export 生成 .mrpack。
6. 在干净的启动器实例中导入，不复用开发者已有的 mods/config 缓存。
7. 首次启动、创建新世界、退出、再次启动。
8. 验证任务、配方、资源包、低配预设、光影默认关闭和客户端模组加载。
9. 生成 SHA-256 文件，保存最终模组清单和测试结果。
10. 将 .mrpack 作为 Release 附件发布。

Modrinth .mrpack 是 ZIP 容器，根目录包含 modrinth.index.json，其中登记依赖版本和需要下载的文件。平台对下载域名有白名单及格式要求。

参考：[Modrinth Modpack Format](https://support.modrinth.com/en/articles/8802351-modrinth-modpack-format-mrpack)。

## 9. 服务端构建流程

Alpha 已提供 Windows/Linux 的服务端安装引导脚本和配置模板，并由 CI 打包为 server-bootstrap ZIP。该包不包含第三方 JAR；安装脚本会在服务器机器上下载官方 NeoForge 安装器及 Packwiz 模组。真实服务器安装和联机测试仍待完成。

### 9.1 构建原则

服务端不能直接复制客户端的整个 mods 目录。应从同一套 Packwiz 元数据中选择 both 和 server 条目，并单独应用 server/overrides 配置。

### 9.2 原生 NeoForge 服务端

1. 根据版本矩阵确定 NeoForge 精确构建号。
2. 从 NeoForged 官方来源获取对应安装器。
3. 使用 Java 21 运行服务器安装流程，生成服务端目录。
4. 将服务端侧模组及通用模组安装到对应目录。
5. 应用服务端配置、defaultconfigs、KubeJS 和任务数据。
6. 首次启动，检查日志和缺失依赖。
7. 由服务器管理者阅读并自行确认 Minecraft EULA；不要在脚本中自动代替管理者接受协议。
8. 完成新世界创建、客户端登录、区块探索、自动化机器、重启和备份恢复测试。
9. 打包服务端部署 ZIP：包括配置、启动脚本、版本信息和安装说明，不包含不允许分发的第三方 JAR，也不包含 Minecraft 游戏本体。

参考：[NeoForged 安装服务端说明](https://docs.neoforged.net/user/docs/server/)。

### 9.3 Arclight 实验流程

- 只有原生 NeoForge 模组组合已稳定后才进行。
- 锁定 Arclight 发布标签/构建文件与匹配 NeoForge 构建。
- 只加入确实需要的 Bukkit/Paper 插件。
- 逐项测试权限、命令、聊天、区块保护、事件、实体、方块交互、任务、备份和重启。
- 对比相同世界、相同模组、相同负载下的 MSPT 和崩溃日志。
- 发现数据不一致、插件事件异常或存档风险时，停止采用混合端，回到原生 NeoForge。

## 10. 性能和兼容性测试矩阵

### 10.1 客户端场景

| 场景 | 检查内容 |
|---|---|
| 普通平原 | 基础 FPS、区块加载和内存 |
| 密集森林 | 植被与实体渲染 |
| 宏伟山脉/河谷 | 地形生成、视距和帧时间 |
| 村庄/大型结构 | 方块实体、NPC 和结构性能 |
| 大型 Create 工厂 | 动画、机械实体、逻辑同步 |
| 多人出生点 | 玩家、实体、区块和网络同步 |

低配预设起点：关闭光影、默认 16× 材质、渲染距离 6–8、模拟距离 4–5、减少粒子和非必要动画。相同硬件和相同路线下比较 FPS 平均值、1% low、帧时间、CPU/GPU、显存和内存。

最低规划目标：普通探索场景约 30 FPS；该数字为测试门槛，不是对所有设备的保证。不能达到时，优先找出瓶颈并删减内容。

### 10.2 服务端场景

- 逐步测试 1、5、10 名玩家；确定正式目标在线人数后，再做目标负载测试。
- 测试多玩家同时探索新区块、Create 工厂、实体密集区域和出生点。
- 记录 TPS、MSPT 平均值与 P95、CPU、内存、GC、区块生成速度和日志。
- 目标维持 20 TPS，并尽量把计划负载下 MSPT P95 控制在 50ms 以下。
- 使用 spark 分析瓶颈，不要只看 TPS 一项。

### 10.3 回归检查

每次改动至少执行：
- 客户端冷启动、单人新世界创建、退出和重进。
- 客户端连接原生 NeoForge 服务端。
- Create 动力链、移动结构、漏斗、比较器和基本红石逻辑。
- 农业、食物、配方和任务。
- 世界生成、结构、传送、领地和多人数据同步。
- 备份、恢复、服务端重启与升级。
- 观察长时间内存变化和崩溃日志。

## 11. 版本管理与发布策略

| 阶段 | 版本示例 | 内容 |
|---|---|---|
| 开发 | 0.1.0-dev.N | 结构、核心模组和初步配置 |
| Alpha | 0.1.0-alpha.N | 核心玩法原型，允许明显缺项 |
| Beta | 0.5.0-beta.N | 内容扩展和多人测试 |
| RC | 0.9.0-rc.N | 功能冻结、兼容与性能回归 |
| 正式版 | 1.0.0 | 清单、配置和服务器部署锁定 |

每次发布应包含：
- 客户端 .mrpack。
- 独立服务端部署包。
- mod-list.csv、配置变更和已知问题。
- SHA-256 校验文件。
- 测试报告和回滚说明。
- 对应 Git tag 和 GitHub Release。

正式版之后只发布有明确变更记录的更新；世界生成器变更、主要维度变化和大版本模组替换要视为高风险升级，要求先备份并测试独立存档。

## 12. 自动化构建建议

在 Packwiz 清单与脚本稳定后，再添加 GitHub Actions：

### PR/提交验证任务

- 检查 TOML 格式和必需字段。
- 检查模组清单中的游戏版本、加载器、运行侧、许可状态和 SHA-256。
- 检查重复模组 ID、重复文件名和缺失依赖记录。
- 运行 Packwiz refresh/export。
- 检查导出包文件名、目录结构及索引。
- 确认仓库没有日志、存档、密钥或不应提交的第三方 JAR。

### Release 任务

- 只从指定 Git tag 构建。
- 生成客户端 .mrpack 和服务端包。
- 生成校验和与模组清单。
- 归档构建日志和版本矩阵。
- 上传 GitHub Release。

自动化构建只负责重复执行流程，不会自动证明模组组合真的兼容；启动、联机和性能测试仍需专门的测试环境。

## 13. 进入正式打包前的检查清单

- [ ] Minecraft 版本确认是 1.21.1。
- [ ] NeoForge 精确构建号已锁定。
- [ ] Java 21 64 位运行环境已验证。
- [ ] 核心模组版本、依赖和许可登记完成。
- [ ] 地形生成器独立测试并最终选定。
- [ ] 客户端/服务端运行侧全部明确。
- [ ] 低配和标准预设都已生成。
- [ ] Packwiz refresh 和导出成功。
- [ ] 干净实例安装成功。
- [ ] 原生服务端启动和客户端联机成功。
- [ ] 任务、配方、Create、农业、结构和领地回归通过。
- [ ] 低配性能及服务器负载达到项目门槛。
- [ ] 备份恢复测试通过。
- [ ] 所有第三方内容分发权限已核对。
- [ ] Release 文件与 SHA-256 校验清单齐全。

## 14. 当前实施状态

此文档定义了后续构建方法，**不代表 Packwiz 已初始化、模组已经安装或构建包已生成**。实际执行从 P0 开始：建立 Packwiz 目录，锁定 NeoForge 版本矩阵，再构建第一批核心垂直切片。
