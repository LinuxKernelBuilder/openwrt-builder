# openwrt-builder

调用内核项目已实现的 OpenWrt 签名验证和 ImageBuilder、SDK 或源码构建流程。

运行 `./run.sh firmware imagebuilder --version 25.12.6 --target x86/64 --device generic`。可选 catalog、sdk、full。执行完整构建前依据固定生产仓库 scripts/xolt/support-deps.sh 安装 openwrt 依赖。PR 验证签名的设备目录；生成固件需要运行 imagebuilder 或 full。

## 验证

使用 Ubuntu 24.04。运行 `./test.sh` 执行与 PR 相同的验收。查看 Actions 工件 evidence 获取本次日志、摘要或原始测量结果。

项目原创脚本采用 MIT 许可证。外部软件及被处理的文件保留其上游许可证。

Build OpenWrt x86-64 firmware 工作流实际构建 generic 固件，上传 firmware.json 和相应镜像。
