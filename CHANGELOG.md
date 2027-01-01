# Changelog

本文件记录 Beyond the Workshop 的重要变化。

## [Unreleased]

### Added
- 建立阶段性项目报告与完整构建方案。
- 确定 Packwiz 作为模组元数据和版本管理工具的实施路线。
- 规划 Modrinth .mrpack 客户端包、独立服务端部署包和 GitHub Releases 交付。
- 补充模组许可审核、版本锁定、客户端/服务端运行侧、性能门槛和自动化构建要求。
- 建立 Packwiz 工作区说明、模组审核 CSV、技术版本矩阵和清单元数据校验脚本。
- 增加 GitHub Actions 工作流，在模组清单或校验脚本变化时执行自动检查；修正 URL 校验规则后，最新一次工作流运行通过。
- 增加首批核心模组候选文件记录：Create 6.0.10、Create Aeronautics 1.3.3、Farmer's Delight 1.3.5、Realistic Tectonics 0.1.8。
- 完成 Alpha 0.1.0-alpha.1 的 Packwiz 锁定清单和 Modrinth `.mrpack` 自动构建。
- 增加 Windows/Linux 原生 NeoForge 专用服务器安装引导脚本与服务器配置模板。
- 增加 Alpha 测试计划和测试结果记录模板。
- 发布 GitHub Pre-release `v0.1.0-alpha.1`，包含客户端 `.mrpack`、SHA-256 校验文件和服务端引导 ZIP。
- 增加 CI 服务端安装冒烟测试：实际安装 NeoForge 21.1.247 和服务器/通用模组，验证客户端专用模组被排除；不启动服务器或自动接受 EULA。
- 最新 Alpha 构建与 Pre-release 发布、服务器安装冒烟测试均通过。
- 锁定 NeoForge 21.1.247 作为 Alpha 测试构建，Packwiz CLI 固定到明确源码提交。

### Changed
- 将约 600 个客户端模组 JAR 明确为规划目标上限，不作为必须凑齐的数量。
- 明确 NeoForge 原生服务端为兼容基线，Arclight 仅在专项测试通过后采用。
- 将项目阶段推进至 P1：Alpha 客户端包和服务端引导包已发布；Minecraft 实际运行测试尚未完成。
- 将 Realistic Tectonics 候选更新至 0.1.8，并将尚未确认的运行侧保留为 unknown。

### Notes
- Packwiz 的 `pack.toml` / `index.toml` 已由 CI 生成并提交，索引哈希由 Packwiz 真实计算。
- NeoForge 21.1.247 已锁定为 Alpha 测试目标，不代表已实测兼容。
- 首批模组均为 candidate，未标记为 accepted；尚未完成同一实例的兼容性测试。
- 当前有 Alpha `.mrpack` 和服务器安装引导 ZIP；尚无完整模组集合、正式服务器发行版或稳定版。
