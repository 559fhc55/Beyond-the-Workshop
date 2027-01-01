# 社区服务器部署规划

## 当前状态

已提供 Alpha 0.1.0-alpha.1 的 Windows/Linux 专用服务器安装引导脚本，位于 [`server/alpha/`](../server/alpha/)。可先用于小规模测试服安装，但**尚未在真实机器上执行验证**，不应视为正式服务器发行版。

- 目标为 Minecraft 1.21.1、NeoForge 21.1.247、Java 21。
- 脚本从 NeoForged Maven 下载服务器安装器，从官方 Packwiz Installer Bootstrap 和项目固定提交读取服务器/通用模组清单。
- 仅下载 `both` / `server` 运行侧；Embeddium 等客户端专用项不会安装进专用服务器。
- 引导 ZIP 不包含第三方模组 JAR，避免未经授权重新分发。
- CI 已在临时 Linux 环境成功执行安装引导并验证 NeoForge 文件、Packwiz 服务端模组下载和 client-only 排除规则。
- 该测试没有启动实际服务器，也没有验证世界创建或玩家登录；真实 Windows 环境也尚未测试。
- 详细步骤见 [Alpha 专用服务器安装说明](../server/alpha/README.md)。

## 目标

- 以 NeoForge 原生服务端作为兼容性基线。
- 在完成模组和插件组合测试后，再决定是否提供 Arclight 版本。
- 主要使用模组提供组队、任务和领地等功能；插件仅补充必要管理能力。

## 规划中的社区功能

- 组队与玩家协作；
- 区块/领地保护；
- 新手任务、阶段目标和社区活动；
- 公共出生点与公共建筑区域；
- 玩家私人建设空间；
- 聊天管理与基础反滥用措施；
- 定期备份、恢复演练和版本回退。

## Alpha 首次测试步骤

1. 解压 Actions Artifact 中的服务器引导 ZIP 到全新目录。
2. 按 `server/alpha/README.md` 选择 Windows 或 Linux 安装脚本。
3. 首次手动启动一次 NeoForge 生成 `eula.txt`；阅读 Minecraft EULA，只有同意后才手动设置 `eula=true`。
4. 复制 `server.properties.example` 为 `server.properties`，初始模板使用较低视距并启用白名单。
5. 先用 1–2 名测试玩家验证登录、区块生成、Create 和 Aeronautics 存档，再扩展测试规模。
6. 开始前备份，结束后保留日志和崩溃报告。

## 运维要求

1. 正式更新前备份世界、配置和玩家数据。
2. 先在测试服验证更新，再部署到正式服。
3. 记录服务端核心、Java、模组和插件的精确版本。
4. 监控崩溃日志、内存、TPS/MSPT、区块生成和存档增长。
5. 定期进行备份恢复演练；仅有备份文件不代表恢复方案有效。
6. 不要公开分享 RCON 密码、管理令牌、IP 白名单隐私信息或完整敏感日志。

## Arclight 注意事项

混合端的模组和插件兼容性不能仅靠启动测试确认。若核心玩法、存档稳定性或关键管理功能出现问题，应优先回退到 NeoForge 原生服务端。
