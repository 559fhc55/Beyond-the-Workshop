# 安装说明

## 当前状态

Alpha 0.1.0-alpha.1 的客户端 Modrinth .mrpack 已构建，可开始进行单机安装测试。它是核心原型，不是完整整合包，尚未由项目维护者在真实游戏环境完成启动测试。

## 预期客户端环境

- Minecraft Java Edition 1.21.1
- Java 21
- 与发布包匹配的 NeoForge 安装配置
- 足够的内存与磁盘空间（具体建议待性能测试后确定）

## Alpha 0.1.0-alpha.1 安装步骤

1. 打开 [GitHub Alpha Pre-release 0.1.0-alpha.1](https://github.com/559fhc55/Beyond-the-Workshop/releases/tag/v0.1.0-alpha.1)。
2. 下载 `Beyond-the-Workshop-0.1.0-alpha.1.mrpack`。
3. 使用支持 Modrinth `.mrpack` 的启动器导入并创建全新实例。
4. 确认启动器使用 64 位 Java 21，并按整合包文件安装 NeoForge 21.1.247。
5. 首次测试不要复制旧世界、旧 `mods` 或旧 `config`。
6. 按 [Alpha 测试计划](alpha-test-plan.md)创建新世界并完成回归。
7. 如发生崩溃，保留 crash-report 与 latest.log，并在分享前删除个人信息。

同一 Release 还提供 `.mrpack.sha256` 和服务器引导 ZIP。也可打开[对应 GitHub Actions 构建记录](https://github.com/559fhc55/Beyond-the-Workshop/actions/runs/53095503324)查看步骤。

## 服务端

Alpha 另含服务器安装引导 ZIP，详见 [Alpha 专用服务器安装说明](../server/alpha/README.md)。不能将客户端 mods 文件夹直接复制到服务器；脚本会按 Packwiz 的运行侧标记下载 both/server 模组。该服务器流程尚未完成真实机器测试。
