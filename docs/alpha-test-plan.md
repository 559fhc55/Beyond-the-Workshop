# Alpha 0.1.0 测试计划

> 目标：验证核心模组能否在 Minecraft 1.21.1 / NeoForge 21.1.247 / Java 21 下组成一个可启动的测试原型。
>
> 当前测试包由 8 个显式固定版本的模组项目构成，Packwiz 另自动解析出 Lithostitched，锁定索引共 9 个模组元数据文件。它仍是核心切片，不是完整整合包。构建文件生成不代表游戏运行已通过。

## 1. 测试包内容

见 [Alpha 核心模组清单](../pack/ALPHA-TEST-MODSET.md)。

核心路径：
- Create 6.0.10
- Create Aeronautics 1.3.3
- Sable 2.0.7（Aeronautics 必需依赖）
- Farmer's Delight 1.3.5
- Tectonic 3.0.28（第一轮地形基线）
- ModernFix、FerriteCore、Embeddium（第一轮性能基线）
- Lithostitched 1.8.1（Packwiz 依赖解析加入的世界生成库）

## 2. 客户端准备

1. 安装 64 位 Java 21。
2. 打开 [Build Alpha test package](https://github.com/559fhc55/Beyond-the-Workshop/actions/workflows/build-alpha.yml)，进入最近一次成功运行。
3. 在 Artifacts 区域下载 `Beyond-the-Workshop-0.1.0-alpha.1`。
4. 解压 Artifact 外层 ZIP，找到 `.mrpack` 文件。
5. 使用支持 Modrinth `.mrpack` 导入的启动器创建全新实例。
6. 首次测试不要复用旧整合包的 `mods`、`config` 或世界存档。
7. 先保持默认配置，不安装光影、额外材质包、C2ME 或 Voxy。

## 3. 首次启动与世界生成

- [ ] 启动器成功解析整合包依赖。
- [ ] 进入主菜单，无缺失模组或 Mixin 错误。
- [ ] 创建全新测试世界。
- [ ] 观察 Tectonic 的山脉、丘陵、平原、河谷和海岸。
- [ ] 探索新区块时没有持续崩溃、地形空洞或严重卡死。
- [ ] 退出世界并重新进入，存档可以正常读取。

重要：此世界只使用 Tectonic。不要在已生成的世界中途添加或替换 Realistic Tectonics / ReTerraForged。

## 4. 核心玩法回归

- [ ] Create：基础动力、齿轮、传动带、机械臂/基础机器可以放置和运行。
- [ ] Create：退出并重新进入后，机械结构状态正常。
- [ ] Aeronautics：对应零件可合成、放置和使用；测试移动结构的装配、保存、卸载和重载。
- [ ] Sable：检查移动子层结构在世界重载后是否保持。

**Sable 风险提醒：** 作者说明该库使用大量 Mixin、侵入性较强，兼容性风险高。此 Alpha 只用少量核心模组做垂直切片，若出现 Mixin 冲突，应优先保留最小复现日志，不要继续盲目添加更多 Mixin/渲染类模组。
- [ ] Farmer's Delight：农作物、烹饪锅和基础食物配方可正常使用。
- [ ] JEI/EMI 暂未加入；如配方查询影响测试效率，下一轮再选择并锁定一个配方查看器。

## 5. 性能记录

至少在同一台电脑、相同设置和同一条测试路线下记录：

| 指标 | 记录内容 |
|---|---|
| 设备 | CPU、GPU、内存、显存 |
| Java | 版本和分配堆内存 |
| 启动 | 冷启动到主菜单耗时 |
| 帧率 | 平均 FPS、1% low（可用工具测量时） |
| 内存 | 进入世界后和运行 30 分钟后的占用 |
| 场景 | 平原、密林、山脉、Create 工厂 |
| 异常 | 崩溃、卡顿、渲染错误、日志警告 |

初次调试使用低画面负载：关闭光影，渲染距离 6–8，模拟距离 4–5，减少粒子。不要把 Java 堆内存设置为占满系统内存；为系统和后台程序留出余量。

## 6. 服务端测试边界

本次自动构建已交付客户端 `.mrpack`，并把 `server/alpha/` 的 Windows/Linux 安装引导脚本打包为服务器引导 ZIP。该 ZIP 不含第三方模组 JAR；安装脚本会在运行机器上从官方 NeoForge Maven 与 Packwiz/Modrinth 来源获取文件。服务器安装流程还没有在真实服务器上运行验证。

- 不将本 Alpha 宣称为社区服务器发布包或已验证可联机版本。
- 不使用 Arclight 作为首次兼容性测试基线。
- 服务器测试必须使用相同的游戏、NeoForge 和 common/server 模组版本。
- Windows 见 [server/alpha 安装说明](../server/alpha/README.md)，Linux 也有对应脚本。
- 第一次启动服务端会生成 EULA 文件；请先阅读官方 EULA，只有同意后才手动设置 `eula=true`。引导脚本不会替用户接受 EULA。
- 在进行多人测试前，先备份测试存档；确认 Create/Aeronautics 移动结构保存、玩家重连和新区块加载正常。

## 7. 反馈材料

测试完成后请按 [Alpha 测试结果记录模板](alpha-test-results-template.md)整理结果。

出现问题时，保留：
- `logs/latest.log`
- `crash-reports/` 中对应报告（如果生成）
- 使用的整合包版本、启动器、Java 和 NeoForge 版本
- 出问题前执行的动作和是否能稳定复现

分享日志前请检查并移除可能包含的本地用户名、私有服务器地址或其他个人信息。

## 8. Alpha 通过门槛

只有同时满足以下条件，才可称为“核心原型可测试”：
- 干净实例可以导入并启动；
- 可创建新世界并完成核心功能检查；
- 存档退出后能重新加载；
- 没有阻断性崩溃；
- 客户端基础性能数据有记录；
- 专用服务器方案完成后，客户端能够正常登录并进行至少一次多人回归。

未达到门槛时，版本保持 Alpha，不进入大规模扩模组阶段。
