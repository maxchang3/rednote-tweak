import { defineFeature, toggleRootClass } from './utils'

const defineExploreSearchFeature = (key: FeatureKey, className: string) =>
  defineFeature({
    key,
    setup: async ({ onRouteChange, onFeatureChange, onDispose }) => {
      let enabled = false
      let isExplore = false
      const apply = () => toggleRootClass(className, enabled && isExplore)

      const unsubscribe = onRouteChange((path) => {
        isExplore = path === '/explore' || path === '/explore/'
        apply()
      })

      onDispose(() => {
        unsubscribe()
        toggleRootClass(className, false)
      })

      await onFeatureChange((value) => {
        enabled = value
        apply()
      })
    },
  })

export const exploreSearchFeatures = [
  defineExploreSearchFeature('hideDiandianShortcuts', 'RS_hide-diandian-shortcuts'),
  defineExploreSearchFeature('hideAskDiandianButton', 'RS_hide-ask-diandian-button'),
]
