# HVF K80 Lite

面向 Redmi K80 至尊版（dali）的音量细调模块，基于 [HyperVolumeFine](https://github.com/usama6878786/HyperVolumeFine) 适配。设置页采用 Miuix，支持跟随系统切换深浅色。

## 安装与使用

1. 从本仓库 Releases 获取签名 APK，安装后在 LSPosed 中启用模块。
2. 确认作用域包含系统框架和系统界面，重启手机。
3. 在「音量细调」中查看模块状态。开启「自定义媒体档位」后可设置总档位，修改总档位或总开关后需要重启。

无需额外的 KSU 音量校准模块。如果曾安装旧版 hvf_k80_speaker，请注意旧版卸载脚本可能删除同包名应用及音量配置。

## 2.12.7 的变化

修复蓝牙 A2DP 重连时音量从 40 档降至 20 档的问题。系统恢复已保存的音量时，蓝牙绝对音量能力可能尚未完成初始化。现在模块会先核对音频库和实际媒体档位，再将原厂阈值按比例换算。

在 60 档设置下，20、30、40 档分别重连后均保持原值。尝试从 40 调到 41 档时出现系统警告，确认后允许继续升高。以 41 档断开时，实测重连稳定后回到 40 档。

## 兼容性与限制

- 测试环境为 K80 至尊版、HyperOS OS4.0.4.0.XONCNXM、LSPosed 2.2.3，模块需要 libxposed API 102。
- 外放使用原厂音量曲线和播放器增益补偿。自定义曲线依赖机型、系统 API 和音频库校验。系统更新后请重新检查模块状态。
- 重连测试使用一副蓝牙耳机和静音音轨。档位与蓝牙指令不能代表耳机实际声压，不同耳机、播放器或系统版本的表现可能不同。

## 从源码构建

构建输入包括 work/lite 中的 Smali 基础代码和资源、work/v217/module 中的补丁与 Java 源码，以及 work/v217/src 中的 Kotlin 设置页。脚本在临时目录中组装模块和界面，生成未签名的 APK。

Windows 环境使用 PowerShell 7、Python 3.12、JDK 25、Gradle 9.7.1、Android SDK Platform 36 和 37.2、Build Tools 36.0.0、Apktool 2.12.1。请将 Python 加入 PATH，配置 JAVA_HOME、ANDROID_HOME 和 APKTOOL_JAR。Gradle 可通过 PATH 或 GRADLE_BIN 指定。

在仓库根目录执行以下命令。

~~~powershell
./work/v217/build.ps1
~~~

依赖已缓存时可加 -Offline。生成的文件位于 outputs 目录，安装前需自行使用 apksigner 签名。自行签名的版本不能直接覆盖使用其他证书签名的版本。

## 致谢

上游 HyperVolumeFine 的 MIT 许可及版权声明见 [LICENSE](LICENSE)。界面使用 [Miuix](https://github.com/compose-miuix-ui/miuix)。本项目是独立适配版本。

Miuix 使用 [Apache License 2.0](LICENSE-APACHE-2.0.txt)。
