# Packwiz 工作区

本目录是整合包的清单与配置工作区。**Packwiz 已完成初始化，Alpha 0.1.0-alpha.1 的 pack.toml / index.toml 已由 CI 生成并提交**。当前构建锁定 Minecraft 1.21.1、NeoForge 21.1.247；它是 Alpha 测试基线，尚未通过实际 Minecraft 启动与联机验证。

## 为什么暂不伪造 Packwiz 索引

Packwiz 的 `pack.toml` 需要包含真实的索引哈希；`index.toml` 应由 Packwiz 根据实际文件生成和刷新。手工填写占位哈希会造成不可用或误导性的构建状态。

重新建立一个全新的 Packwiz 工作区时，才需要运行初始化命令；本项目现有 Alpha 工作区不要重复初始化：

```bash
packwiz init --name "Beyond the Workshop" --author "559fhc55" --version "0.1.0-dev.1" --mc-version "1.21.1" --modloader neoforge --neoforge-version "<锁定的 21.1.x 构建号>"
```

Packwiz 会生成并维护 `pack.toml`、`index.toml` 和模组元数据。当前 Alpha 的索引哈希由工具真实生成，禁止手工填写占位哈希。不要把第三方 JAR 直接提交到公开仓库。

## Alpha 当前锁定状态

- Pack 版本：`0.1.0-alpha.1`
- Minecraft：`1.21.1`
- NeoForge：`21.1.247`（Alpha 构建目标，尚未游戏实测）
- 已显式锁定 8 个项目；Packwiz 解析依赖后生成 9 个模组元数据文件，其中包括 Lithostitched。
- 构建脚本：`scripts/build-alpha.sh`
- GitHub Actions：`.github/workflows/build-alpha.yml`
- 构建产物：Modrinth `.mrpack` 和服务器引导脚本 ZIP。服务器引导包不携带第三方 JAR。

重建 Alpha 时，CI 使用固定 Packwiz 源码提交 `170b22d785959dda5876b54b7f16e1b807a57fb6`，并通过项目 ID + 不可变版本 ID 安装模组。

## 当前文件

- `mod-catalog.csv`：人工审核台账，记录项目来源、精确文件版本、运行侧、许可、哈希与测试状态。
- `mods/README.md`：Packwiz 模组元数据的管理规则。

## 状态流转

`candidate → reviewed → tested → accepted`

遇到版本不符、依赖缺失、许可不清、崩溃或性能回归时，状态设为 `blocked`。只有 `accepted` 条目才允许进入发布清单。
