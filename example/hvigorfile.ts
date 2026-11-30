import { hvigor } from '@ohos/hvigor';
import { appTasks, OhosAppContext, OhosPluginId } from '@ohos/hvigor-ohos-plugin';
import { assembleSeqPlugin } from '@ohos/hvigor-multi-target-package-plugin';

const root = hvigor.getRootNode();
root.afterNodeEvaluate(() => {
  const app = root.getContext(OhosPluginId.OHOS_APP_PLUGIN) as OhosAppContext;
  if (app.getBuildMode() === 'release') {
    const selectors = hvigor.getParameter().getExtParam('module') || '';
    const hasTools = selectors.split(',').some(spec => spec.split('@').slice(1).includes('withTools'));
    if (app.getCurrentProduct().getProductName() === 'withTools' || hasTools) {
      throw new Error('DevTools is disabled in release builds. Select product default and target entry@default.');
    }
  }
});

export default { system: appTasks, plugins: [assembleSeqPlugin()] };
