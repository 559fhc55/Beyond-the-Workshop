# Beyond the Workshop Alpha 专用服务器安装说明

> 这是面向小规模联机验证的服务器安装引导，不是正式社区服务器发行版。
>
> 目标：Minecraft 1.21.1 / NeoForge 21.1.247 / Java 21。

## 安装前准备

- 64 位 Java 21。
- Windows 10/11 或现代 Linux。
- 安装目录建议使用英文路径，避免权限和编码问题。
- 稳定的网络连接，用于从 NeoForged Maven、GitHub 和 Modrinth 下载文件。
- 第一次运行请使用全新目录，不要覆盖已有世界。

## Windows

1. 解压构建产物里的服务器引导文件到一个新目录。
2. 在该目录中用 PowerShell 执行：

   `powershell -ExecutionPolicy Bypass -File .\install-windows.ps1`

3. 脚本会从 NeoForged 官方 Maven 下载 21.1.247 安装器，安装原生 NeoForge 服务端，然后使用 Packwiz Installer 从本项目固定提交下载 `both/server` 模组。
4. 首次手动运行一次 `run.bat`，让服务端生成 `eula.txt`。阅读 Minecraft EULA；只有在你同意时才将 `eula=false` 改为 `eula=true`。
5. 将 `server.properties.example` 复制为 `server.properties`，按测试需求调整。
6. 运行 `start-windows.bat`。

## Linux

1. 解压构建产物里的服务器引导文件到一个新目录。
2. 在该目录执行：

   `chmod +x install-linux.sh start-linux.sh`
   
   `./install-linux.sh`

3. 首次手动运行 `bash run.sh`，让服务端生成 `eula.txt`。阅读 Minecraft EULA；只有在你同意时才将 `eula=false` 改为 `eula=true`。
4. 将 `server.properties.example` 复制为 `server.properties`。
5. 执行 `./start-linux.sh`。

## 测试配置

示例 `server.properties` 使用较保守的区块视距和模拟距离，并默认开启白名单。先在本机或受控测试网络中验证，加入测试玩家时由服务器管理员维护白名单。

建议先测试 1–2 名玩家：
- 玩家登录、断线重连；
- 新区块生成和 Tectonic 地形；
- Create 机器运行；
- Aeronautics 移动结构装配、存档、重启后加载；
- Farmer's Delight 基础作物与配方；
- 服务器关闭、备份和恢复。

## 当前限制

- 服务端脚本仅负责安装官方 NeoForge 服务端与 Packwiz 模组；它不会替你接受 Minecraft EULA。
- Packwiz 清单固定指向 Alpha 的已提交版本，后续 Alpha 更新时需要相应更新锁定提交。
- 目前没有在本项目执行环境中启动 Minecraft 图形客户端或专用服务器，因此这份服务器流程仍需在实际机器上验证。
- 当前 Alpha 只含核心切片，不含完整任务、领地、聊天管理和完整社区管理体系。
- 请勿将本 Alpha 存档直接升级到以后变动地形生成器或模组注册表的版本；新版本先备份并用新世界测试。
