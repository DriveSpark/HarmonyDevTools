import { PageTools, renderTools } from 'entry/ToolIntegration';

@Entry
@ComponentV2
struct Index {
  @Local foreground: boolean = false;
  private readonly tools: PageTools = new PageTools((): UIContext => this.getUIContext());

  onPageShow(): void { this.foreground = true; }
  onPageHide(): void { this.foreground = false; }
  onBackPress(): boolean { return this.tools.handleBack(); }
  aboutToDisappear(): void { this.tools.dispose(); }

  build() {
    Stack() {
      Text('示例应用').fontSize(22)
      renderTools({ tools: this.tools, foreground: this.foreground })
    }.width('100%').height('100%')
  }
}
