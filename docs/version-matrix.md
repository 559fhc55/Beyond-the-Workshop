# 技术版本锁定矩阵

> 状态：Alpha 0.1.0-alpha.1 的文件清单、Packwiz 索引和 NeoForge 21.1.247 已锁定并由 CI 构建成功；尚未完成 Minecraft 客户端/专用服务器的实际启动测试。

## 当前确定项

| 组件 | 目标 | 锁定状态 | 锁定规则 |
|---|---|---|---|
| Minecraft Java | 1.21.1 | 已确定 | 不在本轮开发中途升级游戏大版本 |
| Java Runtime | 21，64 位 | 已确定 | 客户端与服务端统一使用 Java 21 |
| Mod Loader | NeoForge | 已确定 | 不混用 Fabric、Quilt 或 Forge 文件 |
| NeoForge | 21.1.247 | **Alpha 已锁定，待运行时验证** | 由 Alpha 的 `pack.toml` 和 CI 构建脚本固定；不是“所有候选模组均实测兼容”的结论 |
| Packwiz | 固定源码提交 `170b22d...` | **CI 已固定** | Go install 指向不可变 Git commit；Packwiz 文件元数据和索引哈希已生成 |
| 客户端格式 | Modrinth .mrpack | 目标格式 | 导出后在干净实例导入测试 |
| 服务端基线 | NeoForge 原生服务端 | 已确定 | Arclight 只作为后续实验分支 |

## Alpha 已生成的锁定清单

Alpha 0.1.0-alpha.1 的 `pack.toml` 固定 Minecraft 1.21.1 / NeoForge 21.1.247。Packwiz 索引内目前有 9 个文件元数据：Create、Create Aeronautics、Sable、Farmer's Delight、Tectonic、Lithostitched、ModernFix、FerriteCore、Embeddium。8 个项目由构建脚本显式固定版本，Lithostitched 由 Packwiz 的依赖解析加入。

这表示**文件和哈希锁定完成**，不表示已在 Minecraft 中实际启动、创建世界或联机成功。所有条目在审核台账中仍为 candidate，直到实际回归测试后再升级状态。

## 已找到的核心候选文件

以下文件均已找到对应的 Minecraft 1.21.1 NeoForge 正式发布页面。**“找到文件”不等于“完成兼容性测试”**，也不代表已下载或已安装。

| 项目 | 候选版本 | Minecraft / Loader | 文件页面 | 当前判断 |
|---|---|---|---|---|
| Create | 6.0.10 | 1.21.1 / NeoForge | [Modrinth 文件](https://modrinth.com/mod/create/version/UjX6dr61) | Alpha 已固定；待游戏测试 |
| Create Aeronautics | 1.3.3 | 1.21.1 / NeoForge | [Modrinth 文件](https://modrinth.com/mod/create-aeronautics/version/demX2roU) | 核心候选；Create 精确兼容范围待核验 |
| Farmer's Delight | 1.3.5 | 1.21.1 / NeoForge | [Modrinth 文件](https://modrinth.com/mod/farmers-delight/version/xd71usVs) | Alpha 已固定；仍待运行测试 |
| Tectonic | 3.0.28 | 1.21.1 / NeoForge | [Modrinth 文件](https://modrinth.com/mod/tectonic/version/n4iyW7aB) | Alpha 地形基线；待生成世界测试 |
| Lithostitched | 1.8.1 | 1.21.1 / NeoForge | [Modrinth 文件](https://modrinth.com/mod/lithostitched/version/cZu4cHY3) | MIT；Packwiz 自动解析依赖；待运行测试 |
| Realistic Tectonics | 0.1.8 | 1.21.1 / NeoForge | [CurseForge 文件](https://www.curseforge.com/minecraft/mc-mods/realistic-tectonics/files/10766733) | 独立替换候选，不与 Tectonic 同装；新近发布，尚未实测 |

### 版本与许可注意事项

- Create 6.0.10 的 1.21.1 NeoForge 文件名为 create-1.21.1-6.0.10.jar，项目采用 Create Mod License；重新分发前必须遵守该许可。
- Create Aeronautics 1.3.3 采用 Simulated Project License。必须检查许可原文和整合包分发条款；本项目暂时只记录官方平台下载来源。
- Farmer's Delight 1.3.5 采用 MIT License，项目关系页显示没有必需依赖。
- Realistic Tectonics 0.1.8（2026-12-31）是当前找到的 1.21.1 NeoForge 文件，项目页列出 Apache-2.0 和 Client & Server。该版本增加大陆内部山脉、自然雨影、峡谷和海岸细节等地貌改进，方向非常贴合本项目；但发布很新、文件下载量仍低，必须做单独新世界测试和多人服务端测试后才能决定是否收录。
- 模组文件本身没有在当前资料中给出足以锁定全局 NeoForge build 的统一要求；不得从某个模组版本号推断最低 NeoForge build。

## NeoForge 构建号选择规则

不能仅凭“最新”或其他整合包使用的版本号锁定 NeoForge。按以下顺序处理：

1. 获取 Create 6.0.10、Create Aeronautics 1.3.3、Farmer's Delight 1.3.5 的实际元数据和依赖范围。
2. 核验首批必须纳入的地形生成器及其依赖、许可和服务端运行要求。
3. 核验首批性能模组（ModernFix、FerriteCore、Embeddium 等）对 NeoForge 的版本约束。
4. 选择能满足所有必选文件要求的共同 NeoForge 构建；若存在多个可用版本，优先选择经过核心组合实测的版本。
5. 当前 Alpha 已将 21.1.247 固定为测试构建；只有客户端与原生服务端均完成冷启动、创建世界、登录和基础玩法测试后，才可将其升级为稳定版兼容基线。
6. 记录每个官方文件页面、文件版本、发布时间、依赖约束、SHA-256 和测试结果。
7. 锁定后，任何升级都必须经过完整回归测试并更新本文件。

## 核心模组核验表

| 项目 | 必须核验 | 当前状态 |
|---|---|---|
| Create 6.0.10 | 1.21.1 NeoForge 文件、依赖、最低 NeoForge build、许可 | 文件已找到；其余待核验 |
| Create Aeronautics 1.3.3 | Create 精确版本约束、依赖、许可、客户端/服务端行为 | 文件已找到；其余待核验 |
| Farmer's Delight 1.3.5 | NeoForge build、依赖、许可 | 文件已找到；依赖页显示无必需依赖 |
| ReTerraForged / Realistic Tectonics / Tectonic | 每个候选分别核验；最终只选一个主地形生成器 | 待核验 |
| ModernFix / FerriteCore | 加载器版本、依赖和与核心组合的启动测试 | 待核验 |
| Embeddium | NeoForge 1.21.1 文件及渲染栈冲突检查 | 待核验 |
| Lithium（NeoForge 移植） | 文件来源、兼容范围及 Create/实体/红石回归 | 待核验 |

## 变更记录模板

每次更改加载器或核心模组版本时，记录：

- 日期与负责人
- 旧版本 → 新版本
- 变更原因及官方文件链接
- 依赖变化
- 客户端启动结果
- 服务端启动与登录结果
- 世界生成、Create、农业、任务和存档回归结果
- 性能数据变化
- 回滚到旧版本的方式
