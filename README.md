# 小红 RedNote Tweak

<div align="center">
  <img width="50%" src="https://github.com/user-attachments/assets/8a90a147-4533-4246-bec7-89d5091b8419" />
  <img width="22%" src="https://github.com/user-attachments/assets/e1c195c0-093d-4c76-b256-f7e4eac63402" />

[![Latest Version][extension-release-shield]][github-release-link]
[![GitHub Stars][github-star-shield]][github-star-link]<br/>

**简体中文** · [English](./README.en.md)

</div>

小红 RedNote Tweak 是一个增强小红书网页版的浏览器插件。目前的主要功能有：

<img width="15%" align="right" src="https://github.com/user-attachments/assets/231de877-807f-4ea9-8b96-290003c0a670" />

**搜索增强**：

- **弹窗搜索**：任意网页，点击插件图标，在弹窗中直接搜索小红书内容
- **选中文本右键搜索**：任意网页选中页面文本后，通过右键菜单快速在小红书中搜索
- **斜杠聚焦搜索**：按下 `/` 时，自动聚焦到搜索框

**页面优化**：

- **隐藏首页信息流**：隐藏主页信息流，搜索框页面居中
- **隐藏「猜你想搜」**：隐藏搜索框下方的默认搜索建议
- **隐藏侧边栏元素**：**直播按钮**、**AI 聊天按钮**、**发布按钮**、**通知按钮**、**通知小红点**

> 💡 所有功能均可在弹窗设置中独立开启或关闭。

## 安装

由于各浏览器插件商店的审核机制存在差异，版本更新可能会存在一定时间延迟。最新版本以 GitHub Releases 为准。

<!-- prettier-ignore -->
| 平台 | 版本 |
| - | - |
| [GitHub Releases][github-release-link] | [![Latest Version][extension-release-shield]][github-release-link] |
| [Chrome][chrome-store-link] | [![Chrome Version][chrome-version-shield]][chrome-store-link] 或 [国内镜像][crxsoso-link] |
| [Firefox][firefox-store-link] | [![Firefox Version][firefox-version-shield]][firefox-store-link] |
| [Edge][edge-store-link] | [![Edge Version][edge-version-shield]][edge-store-link] |
| [Safari (macOS)][github-release-link] | [![Safari Version][extension-release-shield]][github-release-link] |

<details>
<summary><strong>Safari 版安装须知（macOS 13 及以上）</strong></summary>

Safari 版采用临时签名，未经 Apple 公证；**每次重开 Safari 后需重做第 3 步**。

1. **安装应用**：从 GitHub Releases 下载 `-safari.zip`，解压后将 `小红 RedNote Tweak.app` 拖入「应用程序」并打开一次（请保留该应用）。
2. **开启开发者选项**：Safari → 设置（`⌘ ,`）→ 高级，勾选「显示网页开发者功能」（Safari 16 为「在菜单栏中显示“开发”菜单」）。
3. **允许未签名的扩展**：按提示完成验证。
   - **Safari 17 及以上**：Safari → 设置 → 开发者 → 允许未签名的扩展。
   - **Safari 16**：菜单栏「开发」→「允许未签名的扩展」。
4. **启用扩展**：Safari → 设置 → 扩展，勾选「小红 RedNote Tweak」。打开小红书，允许访问当前网站后刷新即可。

**常见问题**

- **提示无法验证开发者**：确认来自本仓库后，前往「系统设置」→「隐私与安全性」点按「仍要打开」；若提示损坏或含恶意软件，请停止安装。详见 [Apple 支持说明](https://support.apple.com/zh-cn/102445)。
- **扩展列表中找不到**：确认已从「应用程序」打开过应用且第 3 步已勾选，切回应用点按「重新检测」。
- **启用后无变化**：检查当前网站的访问权限；若使用多个 Safari 个人资料，需在当前个人资料中单独启用。

</details>

## License

[GPL v3](./LICENSE) License © [maxchang3](https://github.com/maxchang3)

<!-- Badge reference links, grouped by store -->

[github-release-link]: https://github.com/maxchang3/rednote-tweak/releases
[github-star-link]: https://github.com/maxchang3/rednote-tweak/stargazers
[extension-release-shield]: https://img.shields.io/github/package-json/v/maxchang3/rednote-tweak?filename=package.json&style=flat-square&label=Latest%20Version&color=brightgreen&labelColor=red
[github-star-shield]: https://img.shields.io/github/stars/maxchang3/rednote-tweak?style=flat-square&label=Stars&color=yellow&labelColor=red
[chrome-store-link]: https://chromewebstore.google.com/detail/lgeopkdefgjoeijlpdgccfejfpomjihf
[chrome-version-shield]: https://img.shields.io/chrome-web-store/v/lgeopkdefgjoeijlpdgccfejfpomjihf?style=flat-square&label=Chrome%20Version&labelColor=red&color=yellow
[edge-store-link]: https://microsoftedge.microsoft.com/addons/detail/galfaogioipafnkphghioiimlmbkklld
[edge-version-shield]: https://img.shields.io/badge/dynamic/json?style=flat-square&logo=microsoft-edge&label=Edge%20Version&query=%24.version&url=https://microsoftedge.microsoft.com/addons/getproductdetailsbycrxid/galfaogioipafnkphghioiimlmbkklld&labelColor=red&color=blue&prefix=v
[firefox-store-link]: https://addons.mozilla.org/en-US/firefox/addon/rednote-tweak/
[firefox-version-shield]: https://img.shields.io/amo/v/rednote-tweak?style=flat-square&label=Firefox%20Version&labelColor=red&color=orange
[crxsoso-link]: https://www.crxsoso.com/webstore/detail/lgeopkdefgjoeijlpdgccfejfpomjihf
