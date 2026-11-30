# HyperVibe A2540

把银色、Lightning 充电口的第二代 Apple TV Siri Remote 连接到 Mac，用实体键控制应用，用遥控器的麦克风口述文字。这个社区分支根据 A2540 的产品 ID 识别设备，也能识别以序列号作为蓝牙名称的遥控器。

**[下载 macOS 安装包和 SHA-256 校验文件](https://github.com/fang-zeqiang/HyperVibe-A2540/releases/tag/v0.2.0-a2540.1)** · [所有版本](https://github.com/fang-zeqiang/HyperVibe-A2540/releases)

## 遥控器怎么用

**哪颗键发送？** 在触控圆盘上滑动，把指针移到聊天框的「发送」按钮，**短按一下圆盘中央**。中央键相当于鼠标左键，点击的是指针所在位置。按住侧边 **Siri 键**负责说话，松开后先看草稿，再决定是否发送。

下面按 v0.2.0-a2540.1 的默认配置、基础层和已配置好的 Wispr Flow 说明。

| 想做什么 | Codex 桌面版 | Claude 桌面版或网页版 | Paseo 桌面版 |
| --- | --- | --- | --- |
| 选对对话 | 指向目标任务，短按中央键 | 指向目标聊天，短按中央键 | 先点目标工作区，再点要继续的 agent 会话 |
| 口述并修改草稿 | 点提示词输入框 → 按住 Siri 说需求 → 松开 | 点消息输入框 → 按住 Siri 说追问 → 松开 | 点当前 agent 的消息输入框 → 按住 Siri 说下一步要求 → 松开 |
| 发送 | 指向输入框的发送按钮，短按中央键 | 指向消息框的发送按钮，短按中央键 | 确认当前 agent 和草稿，再指向发送控件，短按中央键 |
| 回看回复 | 指针移到任务记录，在圆盘外圈绕圈滚动 | 指针移到聊天记录，在外圈绕圈滚动 | 指针移到当前 agent 的活动记录，在外圈绕圈滚动 |

**修正一个字。** 在原生桌面客户端的输入框里，按圆盘左、右方向键移动光标，短按返回键 `<` 向前删除一个字符。在 Chrome 或 Safari 的默认浏览器模式里，左右键会切换标签页，`<` 会返回上一页；使用 Claude 网页版时，用触控圆盘定位文本更合适。

**想按一颗实体键直接发送？** 在目标桌面应用专用的 HyperVibe 模式里，把「播放/暂停」单击映射为 `Enter`。当该应用设为 Enter 发送、光标位于消息输入框时，就可以**松开 Siri → 校对 → 按播放/暂停发送**。默认配置把播放/暂停用于媒体控制。Paseo 的应用模式可匹配 `sh.paseo.desktop`。该映射会向当前焦点发送 Enter，在 Paseo 的终端面板里会执行当前命令，请先点回 agent 消息框。

Siri → Fn 配合 Wispr Flow 已在一台 Mac 实测。上表中的点击、方向键和滚动依据[发布版默认键位](examples/config.jsonc)及[中央键点击实现](app/RemoteInputHandler.swift)整理；Claude 和 Paseo 的完整对话流程待实机验证。

## 安装和第一次听写

1. 准备 Apple Silicon Mac（M 系列）。安装包面向 macOS 13 及以上，当前实测系统为 macOS 26.6.2。
2. 从 Apple 的 [Additional Tools for Xcode](https://developer.apple.com/download/all/?q=Additional%20Tools%20for%20Xcode) 取得适合当前系统的版本，打开 DMG，把 Hardware 中的 PacketLogger.app 拖入「应用程序」。蓝牙语音采集服务使用这个固定位置。
3. 打开本项目的完整安装包。它使用管理员权限安装 HyperVibe、虚拟输入设备 Siri Remote Mic 和后台采集服务。此社区测试版的应用为 ad-hoc 签名，安装包未签名、未经 Apple 公证。安装会短暂重启系统音频。如已有上游版，请退出旧版，使用 /Applications 中安装的这一份。两者共用应用标识和系统组件。
4. 在「系统设置 → 蓝牙」中配对遥控器。如果被旧 Mac 或 Apple TV 回连，先让旧设备断开连接。打开 HyperVibe，在「隐私与安全性」中授予它「输入监控」和「辅助功能」权限。
5. 在听写应用中选择 Siri Remote Mic；使用系统默认输入的应用，可在「系统设置 → 声音 → 输入」中选择它。使用 Codex 时，点输入框的听写麦克风，等录音开始后，按住遥控器侧边 Siri 键说一句，松开并结束听写。检查输入框里的文字。

## 用 Wispr Flow 按住说话

全新安装默认将遥控器侧边 Siri 键绑定为 Fn。按住时 Fn 持续按下，松手时释放。Flow 的 Push to talk 选 Fn，麦克风选 Siri Remote Mic。在 Codex 或其他文本框放好光标，按住侧键说话，松开后等待文字进入草稿。已安装过 HyperVibe 的机器会保留已有配置，可在全局模式将 button.siri 设为 `{ "action": "repeatKey", "keys": "fn" }`。使用 Flow 时请关闭 HyperVibe 自带的 Voice 听写。参见 [Flow 快捷键](https://docs.wisprflow.ai/articles/2612050838-supported-unsupported-keyboard-hotkey-shortcuts)和[麦克风选择](https://docs.wisprflow.ai/articles/8884408990)。

## 怎么确认是遥控器在收音？

先用音量键确认蓝牙按键工作。然后把遥控器带离 Mac，按住 Siri 键贴近遥控器轻声说话。虚拟设备可以回落到 Mac 内置麦克风，看到设备名或音量条只说明输入端存在。收音期间，系统服务日志 /var/log/srm_captured.log 中的 `srm_router: voice stream` 表明采集到了遥控器语音流。

| 验证范围 | 结果 |
| --- | --- |
| 一只 A2540，Apple Silicon，macOS 26.6.2 | 已验证蓝牙按键、触控接口识别和遥控器麦克风。适配版记录到一次约 4.04 秒的非静音音频。 |
| Wispr Flow，以上同一台 Mac | 已验证按住 Siri 触发 Fn，松开结束听写，用户确认可用。 |
| 本预发布版 | 基于上述适配，更新入口改为本仓库 Releases。安装包已解包校验，尚待其他 Mac 全新安装验证。 |
| Codex 草稿转写、其他 macOS 版本 | 待用户反馈。请附系统版本、Mac 芯片、遥控器型号，以及验证到了哪一步。 |

## 更新与卸载

从本仓库 Releases 手动更新。在应用中点击检查更新会打开本项目发布页。卸载使用随包安装的 HyperVibe Uninstall。需要恢复原输入时，在「声音 → 输入」选回原麦克风。

## 来源与构建

基于 [HOLODATA-COM/SiriRemoteForge 0.2.0-beta.10](https://github.com/HOLODATA-COM/SiriRemoteForge/releases/tag/v0.2.0-beta.10)，保留原作者及第三方组件的署名和许可证。A2540 的识别和设备信息读取适配自 [gilwilliams520-hash 的 PR #3](https://github.com/HOLODATA-COM/SiriRemoteForge/pull/3)。参见 [GPL-3.0](LICENSE)、[NOTICE](NOTICE) 和[上游完整说明](README.upstream.md)。

在 Apple Silicon Mac 上安装 Xcode Command Line Tools，在 app 目录运行 `./build.sh`。从上述上游 Release 下载 arm64 Full Setup，然后从仓库根目录运行 `bash dist/package-a2540.sh /完整路径/上游安装包.pkg /完整路径/输出目录`。脚本校验上游包，保留原驱动和安装脚本，换入本分支构建的应用并生成可校验的完整包。
