# Packwiz 工作区

本目录是整合包的清单与配置工作区。当前为 P0 初始化准备阶段，**尚未生成正式的 Packwiz pack.toml / index.toml，也没有锁定 NeoForge 精确构建号**。

## 为什么暂不伪造 Packwiz 索引

Packwiz 的 `pack.toml` 需要包含真实的索引哈希；`index.toml` 应由 Packwiz 根据实际文件生成和刷新。手工填写占位哈希会造成不可用或误导性的构建状态。

待核心模组版本矩阵确认后，在本目录运行：

```bash
packwiz init --name "Beyond the Workshop" --author "559fhc55" --version "0.1.0-dev.1" --mc-version "1.21.1" --modloader neoforge --neoforge-version "<锁定的 21.1.x 构建号>"
```

随后由 Packwiz 生成并维护 `pack.toml`、`index.toml` 和模组元数据。不要把第三方 JAR 直接提交到公开仓库。

## 当前文件

- `mod-catalog.csv`：人工审核台账，记录项目来源、精确文件版本、运行侧、许可、哈希与测试状态。
- `mods/README.md`：Packwiz 模组元数据的管理规则。

## 状态流转

`candidate → reviewed → tested → accepted`

遇到版本不符、依赖缺失、许可不清、崩溃或性能回归时，状态设为 `blocked`。只有 `accepted` 条目才允许进入发布清单。
