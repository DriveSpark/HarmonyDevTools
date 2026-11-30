export class PageTools {
  constructor(_context: () => UIContext) {}
  handleBack(): boolean { return false; }
  dispose(): void {}
}

export interface ToolOverlayState {
  tools: PageTools;
  foreground: boolean;
}

@Builder
export function renderTools($$: ToolOverlayState) {}
