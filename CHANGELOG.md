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

### Changed
- 将约 600 个客户端模组 JAR 明确为规划目标上限，不作为必须凑齐的数量。
- 明确 NeoForge 原生服务端为兼容基线，Arclight 仅在专项测试通过后采用。
- 将项目阶段从纯方案规划推进到 P0 构建基础准备；尚未进入可玩版本交付。
- 将 Realistic Tectonics 候选更新至 0.1.8，并将尚未确认的运行侧保留为 unknown。

### Notes
- Packwiz 的 pack.toml / index.toml 尚未初始化，等待核心模组兼容矩阵确定后生成真实索引哈希。
- NeoForge 21.1.x 精确构建号尚未锁定。
- 首批模组均为 candidate，未标记为 accepted；尚未完成同一实例的兼容性测试。
- 当前没有正式客户端 .mrpack 或服务端包。
