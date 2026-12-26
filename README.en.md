# 小红 RedNote Tweak

<div align="center">
  <img width="50%" src="https://github.com/user-attachments/assets/3caf37a4-21a6-44f0-9ca5-bb434a4f3fb8" />
  <img width="22%" src="https://github.com/user-attachments/assets/7d3e8f73-b6f4-4135-a723-20b6105bb5cf" />

[![Latest Version][extension-release-shield]][github-release-link]
[![GitHub Stars][github-star-shield]][github-star-link]<br/>

[简体中文](./README.md) · **English**

</div>

RedNote Tweak is a browser extension that enhances the RedNote (Xiaohongshu) web experience. Key features:

<img width="15%" align="right" src="https://github.com/user-attachments/assets/231de877-807f-4ea9-8b96-290003c0a670" />

**Search Enhancements**:

- **Popup Search**: Click the extension icon on any page to search RedNote directly from the popup
- **Search Selected Text**: Right-click selected text on any page to search RedNote via the context menu
- **Slash to Focus**: Press `/` to instantly focus the search box

**Page Optimizations**:

- **Hide Home Feed**: Hide the homepage feed and center the search box
- **Hide "You may like"**: Remove the default search suggestions below the search box
- **Hide Sidebar Items**: **Live**, **AI Chat**, **Publish**, **Notifications**, and **Notification Badge**

> 💡 All features can be toggled independently in the popup settings.

## Installation

Due to differences in review processes across browser extension stores, version updates may experience delays. The latest version is always available on GitHub Releases.

<!-- prettier-ignore -->
| Platform | Version |
| - | - |
| [GitHub Releases][github-release-link] | [![Latest Version][extension-release-shield]][github-release-link] |
| [Chrome][chrome-store-link] | [![Chrome Version][chrome-version-shield]][chrome-store-link] |
| [Firefox][firefox-store-link] | [![Firefox Version][firefox-version-shield]][firefox-store-link] |
| [Edge][edge-store-link] | [![Edge Version][edge-version-shield]][edge-store-link] |
| [Safari (macOS)][github-release-link] | [![Safari Version][extension-release-shield]][github-release-link] |

<details>
<summary><strong>Safari Installation (macOS 13+)</strong></summary>

The Safari build is ad-hoc signed and not notarized by Apple. **Repeat step 3 each time you reopen Safari.**

1. **Install the app**: Download `-safari.zip` from GitHub Releases, unzip it, drag `小红 RedNote Tweak.app` to Applications, and open it once (keep it there).
2. **Show developer options**: Safari → Settings (`⌘ ,`) → Advanced, and enable “Show features for web developers” (“Show Develop menu in menu bar” on Safari 16).
3. **Allow unsigned extensions**: Authenticate if prompted.
   - **Safari 17+**: Safari → Settings → Developer → Allow unsigned extensions.
   - **Safari 16**: Menu bar → Develop → Allow Unsigned Extensions.
4. **Enable the extension**: Safari → Settings → Extensions, and enable “小红 RedNote Tweak”. Open Xiaohongshu, allow access to the site, and reload.

**Troubleshooting**

- **Unverified developer warning**: If you trust the build from this repository, go to System Settings → Privacy & Security and click “Open Anyway”. Stop if macOS reports damage or malware. See [Apple Support](https://support.apple.com/en-us/102445).
- **Extension not listed**: Confirm the app was opened from Applications and step 3 is still enabled, then return to the app and click “Check Again”.
- **No effect after enabling**: Check site permissions for the current website, and ensure it is enabled in your active Safari profile.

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
