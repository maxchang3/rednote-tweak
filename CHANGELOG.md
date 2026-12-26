# Changelog

## [2.9.0](https://github.com/maxchang3/rednote-tweak/compare/v2.8.0...v2.9.0) (2026-12-26)


### Features

* **safari:** add a SwiftUI host for macOS ([d734de4](https://github.com/maxchang3/rednote-tweak/commit/d734de461c22a8eb2b8390125d11890805678c74))
* **safari:** 新增 macOS SwiftUI 宿主应用 ([d734de4](https://github.com/maxchang3/rednote-tweak/commit/d734de461c22a8eb2b8390125d11890805678c74))

## [2.8.0](https://github.com/maxchang3/rednote-tweak/compare/v2.7.2...v2.8.0) (2026-12-26)

### Features

- **explore:** add toggles to hide Diandian shortcuts and the Ask Diandian button ([aaf8345](https://github.com/maxchang3/rednote-tweak/commit/aaf8345af1f60aa83b250c66a146159ec5244710))
- **explore:** 新增隐藏点点快捷入口和「问点点」按钮的选项 ([aaf8345](https://github.com/maxchang3/rednote-tweak/commit/aaf8345af1f60aa83b250c66a146159ec5244710))

### Bug Fixes

- **popup:** handle missing active tabs ([923e944](https://github.com/maxchang3/rednote-tweak/commit/923e9449178692fac3ebc6a8263ddee50c97d87b))
- **popup:** 处理没有活动标签页的情况 ([923e944](https://github.com/maxchang3/rednote-tweak/commit/923e9449178692fac3ebc6a8263ddee50c97d87b))
- **search:** hide AI chat section in search results ([f01c083](https://github.com/maxchang3/rednote-tweak/commit/f01c0833be4e6f1c7295418129e2242b2206b0d6))
- **search:** 隐藏搜索结果 AI 聊天的分割线 ([f01c083](https://github.com/maxchang3/rednote-tweak/commit/f01c0833be4e6f1c7295418129e2242b2206b0d6))

## [2.7.2](https://github.com/maxchang3/rednote-tweak/compare/v2.7.1...v2.7.2) (2026-08-12)

### Bug Fixes

- **feed:** correct icon state on feed toggle ([85cdf8f](https://github.com/maxchang3/rednote-tweak/commit/85cdf8f28d1f7275e1b5d32dcba0e44d4f5a6b3b))
- **feed:** prevent text selection on feed toggle button ([c71c988](https://github.com/maxchang3/rednote-tweak/commit/c71c988783616475eff2cae789566f5d061e308c))
- **feed:** support updated feed container structure ([72f6854](https://github.com/maxchang3/rednote-tweak/commit/72f68544ddb841b7b5a67429a02da718490263c0))
- **feed:** 修正信息流切换按钮的图标状态 ([85cdf8f](https://github.com/maxchang3/rednote-tweak/commit/85cdf8f28d1f7275e1b5d32dcba0e44d4f5a6b3b))
- **feed:** 兼容更新后的信息流容器结构 ([72f6854](https://github.com/maxchang3/rednote-tweak/commit/72f68544ddb841b7b5a67429a02da718490263c0)), closes [#24](https://github.com/maxchang3/rednote-tweak/issues/24)
- **feed:** 防止信息流切换按钮文本被选中 ([c71c988](https://github.com/maxchang3/rednote-tweak/commit/c71c988783616475eff2cae789566f5d061e308c))

## [2.7.1](https://github.com/maxchang3/rednote-tweak/compare/v2.7.0...v2.7.1) (2026-08-12)

### Bug Fixes

- **feed:** adapt hidden feed layout to new style ([4415a90](https://github.com/maxchang3/rednote-tweak/commit/4415a902eb4a34e7b60aea0fbafcfb79dfb8d69d))
- **feed:** 适配新版小红书的隐藏信息流布局 ([4415a90](https://github.com/maxchang3/rednote-tweak/commit/4415a902eb4a34e7b60aea0fbafcfb79dfb8d69d)), closes [#24](https://github.com/maxchang3/rednote-tweak/issues/24)
- **search:** show AI search results by default ([a9c1055](https://github.com/maxchang3/rednote-tweak/commit/a9c10552e2b990d1988553a80f43eb1353c212d4))
- **search:** 默认显示 AI 搜索结果 ([a9c1055](https://github.com/maxchang3/rednote-tweak/commit/a9c10552e2b990d1988553a80f43eb1353c212d4))

## [2.7.0](https://github.com/maxchang3/rednote-tweak/compare/v2.6.0...v2.7.0) (2026-08-02)

### Features

- add hideAISearchResult feature to hide AI card on search page ([8c1d076](https://github.com/maxchang3/rednote-tweak/commit/8c1d07624c4b49e5a1a3efa54a466c873bc4df30))
- 新增 hideAISearchResult 功能,可隐藏搜索结果页右侧的 AI 卡片 ([8c1d076](https://github.com/maxchang3/rednote-tweak/commit/8c1d07624c4b49e5a1a3efa54a466c873bc4df30))
- **hideFeed:** add floating feed visibility toggle ([1d3df7c](https://github.com/maxchang3/rednote-tweak/commit/1d3df7c1a0d841549401a31a4964e943ee975b14))
- **hideFeed:** 新增悬浮信息流显示切换按钮 ([1d3df7c](https://github.com/maxchang3/rednote-tweak/commit/1d3df7c1a0d841549401a31a4964e943ee975b14))

### Bug Fixes

- **hideFeed:** keep bottom-right refresh/floating buttons usable when feed hidden ([f3b956b](https://github.com/maxchang3/rednote-tweak/commit/f3b956b204bcdb6fd547e2caa3f7cc61d3ec6c43))
- **hideFeed:** 修复隐藏信息流后右下角刷新按钮与悬浮按钮不可用的问题 ([f3b956b](https://github.com/maxchang3/rednote-tweak/commit/f3b956b204bcdb6fd547e2caa3f7cc61d3ec6c43))
- **slashFocus:** use optional chaining to safely focus last input ([d4ae9a9](https://github.com/maxchang3/rednote-tweak/commit/d4ae9a9230c9c06bb2d03c74e1f5c08f6ad6551c))

## [2.6.0](https://github.com/maxchang3/rednote-tweak/compare/v2.5.0...v2.6.0) (2026-06-06)

### Features

- add hideWorldcup feature to hide World Cup 2026 sidebar entry ([f0da519](https://github.com/maxchang3/rednote-tweak/commit/f0da519192dea1ce8fe4111746c39a0a59b5b0e9))

## [2.5.0](https://github.com/maxchang3/rednote-tweak/compare/v2.4.0...v2.5.0) (2026-05-31)

### Features

- add site-specific visibility constraints to feature keys ([ad5a3c9](https://github.com/maxchang3/rednote-tweak/commit/ad5a3c98557489a797a2d5e232dd72ea7219f87b))

### Bug Fixes

- **i18n:** improve English translation ([25a3f44](https://github.com/maxchang3/rednote-tweak/commit/25a3f44995177a7425b75a877457a3dcb8be96fd))

## [2.4.0](https://github.com/maxchang3/rednote-tweak/compare/v2.3.1...v2.4.0) (2026-05-30)

### Features

- **popup:** add PopupFooter ([7270d6c](https://github.com/maxchang3/rednote-tweak/commit/7270d6c0b2f64dfe635d9f10505bd0172a34e3b0))

## [2.3.1](https://github.com/maxchang3/rednote-tweak/compare/v2.3.0...v2.3.1) (2026-05-28)

### Bug Fixes

- optimize animation frame images ([247b056](https://github.com/maxchang3/rednote-tweak/commit/247b05637e2391a8beca1640b2c1bc457100cd24))
- **popup:** adapt to dark mode ([5340552](https://github.com/maxchang3/rednote-tweak/commit/53405528e6d10354910868c56ced6c577db9d682))

## [2.3.0](https://github.com/maxchang3/rednote-tweak/compare/v2.2.0...v2.3.0) (2026-05-27)

### Features

- **popup:** add typing animation ([3b5472d](https://github.com/maxchang3/rednote-tweak/commit/3b5472d22937026cf79ad0b93f13d6dbceab910d))
- **search:** place search tabs next to same-domain tabs ([9646238](https://github.com/maxchang3/rednote-tweak/commit/9646238325121bb02f5009cfb176a70f4224864c))

### Bug Fixes

- **config:** change default locale from zh_CN to en ([83f41aa](https://github.com/maxchang3/rednote-tweak/commit/83f41aaa7aca205bcec9ac5e5ef167e5497b0f48))
- **slashFocus:** improve input focus handling ([f7d2d93](https://github.com/maxchang3/rednote-tweak/commit/f7d2d93326dfb31219b61f340905c62c46113e03)), closes [#11](https://github.com/maxchang3/rednote-tweak/issues/11)

## [2.2.0](https://github.com/maxchang3/rednote-tweak/compare/v2.1.0...v2.2.0) (2026-05-26)

### Features

- add kawaii character on the search page ([682486a](https://github.com/maxchang3/rednote-tweak/commit/682486afa73b12b7eacb95d8fe404128df06e83b))
- **feature/sidebar:** add hideRedVideo feature ([da1b518](https://github.com/maxchang3/rednote-tweak/commit/da1b5181e99b9f58f45de97a3db62aadd620a799))
- rename extension to 小红 (Rednote Tweak) ([42265e6](https://github.com/maxchang3/rednote-tweak/commit/42265e6eafbac1db95cf4aef228d22a1f1b47399))

## [2.1.0](https://github.com/maxchang3/rednote-tweak/compare/v2.0.3...v2.1.0) (2026-05-25)

### Features

- add international search support and alert ([4c23dba](https://github.com/maxchang3/rednote-tweak/commit/4c23dba426a5a81970a36281cbd66bf1369d8383))
- support rednote.com domain ([8cfd202](https://github.com/maxchang3/rednote-tweak/commit/8cfd202fc2a113e389e2b72e8a728f76295bbfe4))

## [2.0.3](https://github.com/maxchang3/rednote-tweak/compare/v2.0.2...v2.0.3) (2026-05-23)

### Bug Fixes

- remove unused content script ([1c29e5b](https://github.com/maxchang3/rednote-tweak/commit/1c29e5b251e19ca0e3781dd2ec0137ab2759543e))

## [2.0.2](https://github.com/maxchang3/rednote-tweak/compare/v2.0.1...v2.0.2) (2026-05-22)

### Bug Fixes

- **popup/searchPage:** resolve width inconsistency between Chrome and Firefox ([a4e81dd](https://github.com/maxchang3/rednote-tweak/commit/a4e81dd5e3f299e53f948d07bd80fe6d3c909c67))

## [2.0.1](https://github.com/maxchang3/rednote-tweak/compare/v2.0.0...v2.0.1) (2026-05-22)

### Bug Fixes

- **hideFeed:** refine condition for toggling root class ([4fb8562](https://github.com/maxchang3/rednote-tweak/commit/4fb85628d99a56175f5882d8f0ec9166c7d2e73a))

## [2.0.0](https://github.com/maxchang3/rednote-tweak/compare/v1.0.2...v2.0.0) (2026-05-22)

### ⚠ BREAKING CHANGES

- v2 implementation overhaul

### Features

- add context menu for searching selected text ([a8d1764](https://github.com/maxchang3/rednote-tweak/commit/a8d1764160db7706de3b45a7d7543e925d6deaa2))
- add feature to hide AI Chat button in sidebar ([37010d9](https://github.com/maxchang3/rednote-tweak/commit/37010d959b18c251f7b942f879be5dbc338bc2fd))
- add popup search page ([b3f81bb](https://github.com/maxchang3/rednote-tweak/commit/b3f81bbb0f1baf91beec5dfac3217d755ac0cc77))
- **popup:** grid layout for sidebar features; remove sidebar descriptions; update locales ([bb88bc1](https://github.com/maxchang3/rednote-tweak/commit/bb88bc1aefa236810ba78ea767b2020bf27373c0))
- v2 implementation overhaul ([f756d00](https://github.com/maxchang3/rednote-tweak/commit/f756d00ac149f4d27e67f8c2c5f1798d4a105f1a))
  - **Architecture**: Introduced a brand-new project structure utilizing Vue, UnoCSS, shadcn-vue, and vite-plus.
  - **i18n**: Added dynamic language switching via vue-i18n, resolving #2. (Special thanks to @ChouChiu for the initial implementation in #4!)
  - **Mobile**: Fixed mobile layout and responsiveness.
- 适配新版样式（点点 AI） ([92146f0](https://github.com/maxchang3/rednote-tweak/commit/92146f01070680aac76904e3b5d6aedc9b7bc9e5))

### Bug Fixes

- **context-menu:** use browser i18n for menu title ([e83df68](https://github.com/maxchang3/rednote-tweak/commit/e83df68a6aaac206969a42aca43e9b649e72ebc8))

## [1.0.1](https://github.com/maxchang3/rednote-tweak/compare/v1.0.0...v1.0.1) (2026-03-24)

### Bug Fixes

- **i18n:** refine description for hideFeed feature ([4e74e1b](https://github.com/maxchang3/rednote-tweak/commit/4e74e1b62629c065e1a4caf69904651c3757dd4f))
- **i18n:** update extDescription ([1cba024](https://github.com/maxchang3/rednote-tweak/commit/1cba024119a5db38b8ad7d6ac63ea413927ff115))
- **i18n:** update reset button text ([d446efe](https://github.com/maxchang3/rednote-tweak/commit/d446efef52f89b3116c8bfcd8b3bb5522b567b49))

## 1.0.0 (2026-03-19)

### Features

- add extension i18n support ([71757d0](https://github.com/maxchang3/rednote-tweak/commit/71757d0c8e9cff67ee7d31078e51e179a3de5498))
- add feature authoring guidelines to AGENTS.md ([ebf3ab1](https://github.com/maxchang3/rednote-tweak/commit/ebf3ab1719dcb6b504b116665ce1c36242b2c131))
- add hide livelist navigation feature ([c789c24](https://github.com/maxchang3/rednote-tweak/commit/c789c24ce0eb1f1f79e64455623f19d3289e30fc))
- add hide search suggestions feature ([24df897](https://github.com/maxchang3/rednote-tweak/commit/24df8975e0bf722d28680cfdbcf13aca17e9507a))
- add hide sidebar nav and refactor feature settings model ([09ef5df](https://github.com/maxchang3/rednote-tweak/commit/09ef5dfa79147c1f30346facdd33d5aaeccdfdb6))
- add popup color tokens and dark mode ([68966f2](https://github.com/maxchang3/rednote-tweak/commit/68966f2d144d8b90074fe3533d4a0f7890cd8fed))
- add routing and UI features ([959d27a](https://github.com/maxchang3/rednote-tweak/commit/959d27aab05ab6048994a695abfb2b5b74618994))
- add skills and create AGENTS.md ([e54400a](https://github.com/maxchang3/rednote-tweak/commit/e54400aaf0493de56a37428650ffeba7b3f0ae42))
- add support for title and description keys in i18n ally usage matching ([67bc1a7](https://github.com/maxchang3/rednote-tweak/commit/67bc1a765f75f8c4de4eadc4da1dc27d637c0783))
- hide notification badge ([84ffe1e](https://github.com/maxchang3/rednote-tweak/commit/84ffe1e50c2593770e83744b69edb217177641ce))
- implement feature management and UI enhancements ([c4d5063](https://github.com/maxchang3/rednote-tweak/commit/c4d5063ec36333ea22adfc326b6a894ca064d0b8))

### Bug Fixes

- only hide search suggestions with header ([f08adcf](https://github.com/maxchang3/rednote-tweak/commit/f08adcf06155892e5b48b021710ba801b35d1ef4))
- typo ([af68cc8](https://github.com/maxchang3/rednote-tweak/commit/af68cc83f80707631435771f749cfd11b0cac3ce))
