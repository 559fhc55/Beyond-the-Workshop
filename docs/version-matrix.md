# 技术版本锁定矩阵

> 状态：待核心模组文件核验；此文件是决策记录，不代表已经完成安装或测试。

## 当前确定项

| 组件 | 目标 | 锁定状态 | 锁定规则 |
|---|---|---|---|
| Minecraft Java | 1.21.1 | 已确定 | 不在本轮开发中途升级游戏大版本 |
| Java Runtime | 21，64 位 | 已确定 | 客户端与服务端统一使用 Java 21 |
| Mod Loader | NeoForge | 已确定 | 不混用 Fabric、Quilt 或 Forge 文件 |
| NeoForge | 21.1.x | **未锁定** | 必须由核心模组的真实发布文件交集决定 |
| Packwiz | 当前官方 CLI | 待本地初始化 | 生成 pack.toml / index.toml 后纳入版本控制 |
| 客户端格式 | Modrinth .mrpack | 目标格式 | 导出后在干净实例导入测试 |
| 服务端基线 | NeoForge 原生服务端 | 已确定 | Arclight 只作为后续实验分支 |

## NeoForge 构建号选择规则

不能仅凭“最新”或其他整合包使用的版本号锁定 NeoForge。按以下顺序处理：

1. 核验 Create 对应 Minecraft 1.21.1 的 NeoForge 文件和最低加载器要求。
2. 核验 Create: Aeronautics 对应文件及其对 Create、NeoForge 的依赖约束。
3. 核验 Farmer's Delight 的 NeoForge 1.21.1 文件。
4. 核验首批必须纳入的地形生成器及其依赖。
5. 选择能满足上述核心文件要求的共同 NeoForge 构建；若存在多个可用版本，优先选择核心模组均已在该构建上验证、且没有必须追逐最新版本的理由的构建。
6. 记录每个官方文件页面、文件版本、发布时间、依赖约束和测试结果。
7. 锁定后，任何升级都必须经过完整回归测试并更新本文件。

## 核心模组核验表

| 项目 | 必须核验 | 当前状态 |
|---|---|---|
| Create | 1.21.1 NeoForge 文件、依赖、最低 NeoForge build | 待核验 |
| Create: Aeronautics | 1.21.1 NeoForge 文件、Create 版本约束、依赖 | 待核验 |
| Farmer's Delight | 1.21.1 NeoForge 文件及依赖 | 待核验 |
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
