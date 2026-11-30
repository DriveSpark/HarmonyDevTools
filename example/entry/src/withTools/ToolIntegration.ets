import { DevToolsController, DevToolsOverlay } from 'com.ttxz.devtools';

export class PageTools extends DevToolsController {
  constructor(getContext: () => UIContext) {
    super();
    let currentEnvironment: string = '测试环境';
    this.register({
      id: 'demo.environment',
      title: '切换环境',
      group: '我的工具',
      onSelect: (): void => {
        getContext().showAlertDialog({
          title: '切换环境',
          message: `当前环境：${currentEnvironment}`,
          primaryButton: { value: '测试环境', action: (): void => { currentEnvironment = '测试环境'; } },
          secondaryButton: { value: '预发环境', action: (): void => { currentEnvironment = '预发环境'; } }
        });
      }
    });
  }
}

export interface ToolOverlayState {
  tools: PageTools;
  foreground: boolean;
}

@Builder
export function renderTools($$: ToolOverlayState) {
  DevToolsOverlay({ controller: $$.tools, foreground: $$.foreground, captureHiLog: true })
}
