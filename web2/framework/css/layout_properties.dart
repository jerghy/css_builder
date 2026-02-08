class Display {
  final String value;
  
  const Display._(this.value);
  
  static const flex = Display._('flex');
  static const block = Display._('block');
  static const inline = Display._('inline');
  static const inlineBlock = Display._('inline-block');
  static const grid = Display._('grid');
  static const inlineGrid = Display._('inline-grid');
  static const none = Display._('none');
  static const table = Display._('table');
  static const tableRow = Display._('table-row');
  static const tableCell = Display._('table-cell');
  static const contents = Display._('contents');
  static const flowRoot = Display._('flow-root');
  
  static const flexbox = Display._('flexbox');
  static const inlineFlex = Display._('inline-flex');
  static const gridFlow = Display._('grid-flow');
  static const inlineGridFlow = Display._('inline-grid-flow');
  static const listItem = Display._('list-item');
  static const runIn = Display._('run-in');
  static const ruby = Display._('ruby');
  static const rubyBase = Display._('ruby-base');
  static const rubyText = Display._('ruby-text');
  static const rubyBaseContainer = Display._('ruby-base-container');
  static const rubyTextContainer = Display._('ruby-text-container');
  
  static const gridTemplate = Display._('grid-template');
  static const inlineGridTemplate = Display._('inline-grid-template');
  static const subgrid = Display._('subgrid');
  static const inlineSubgrid = Display._('inline-subgrid');
  static const math = Display._('math');
  static const inlineMath = Display._('inline-math');
  
  static const flow = Display._('flow');
  static const tableColumn = Display._('table-column');
  static const tableColumnGroup = Display._('table-column-group');
  static const tableHeaderGroup = Display._('table-header-group');
  static const tableFooterGroup = Display._('table-footer-group');
  static const tableRowGroup = Display._('table-row-group');
  static const tableCaption = Display._('table-caption');
}

class Position {
  final String value;
  
  const Position._(this.value);
  
  static const relative = Position._('relative');
  static const absolute = Position._('absolute');
  static const fixed = Position._('fixed');
  static const sticky = Position._('sticky');
  static const staticPosition = Position._('static');
}

class JustifyContent {
  final String value;
  
  const JustifyContent._(this.value);
  
  static const center = JustifyContent._('center');
  static const flexStart = JustifyContent._('flex-start');
  static const flexEnd = JustifyContent._('flex-end');
  static const spaceBetween = JustifyContent._('space-between');
  static const spaceAround = JustifyContent._('space-around');
  static const spaceEvenly = JustifyContent._('space-evenly');
}

class AlignItems {
  final String value;
  
  const AlignItems._(this.value);
  
  static const center = AlignItems._('center');
  static const flexStart = AlignItems._('flex-start');
  static const flexEnd = AlignItems._('flex-end');
  static const stretch = AlignItems._('stretch');
  static const baseline = AlignItems._('baseline');
}

class AlignSelf {
  final String value;
  
  const AlignSelf._(this.value);
  
  static const auto = AlignSelf._('auto');
  static const center = AlignSelf._('center');
  static const flexStart = AlignSelf._('flex-start');
  static const flexEnd = AlignSelf._('flex-end');
  static const stretch = AlignSelf._('stretch');
  static const baseline = AlignSelf._('baseline');
}

class FlexDirection {
  final String value;
  
  const FlexDirection._(this.value);
  
  static const row = FlexDirection._('row');
  static const rowReverse = FlexDirection._('row-reverse');
  static const column = FlexDirection._('column');
  static const columnReverse = FlexDirection._('column-reverse');
}

class FlexWrap {
  final String value;
  
  const FlexWrap._(this.value);
  
  static const wrap = FlexWrap._('wrap');
  static const nowrap = FlexWrap._('nowrap');
  static const wrapReverse = FlexWrap._('wrap-reverse');
}

class GridTemplateColumns {
  final String value;
  
  const GridTemplateColumns._(this.value);
  
  static GridTemplateColumns repeat(int count, String size) {
    return GridTemplateColumns._('repeat($count, $size)');
  }
  
  static GridTemplateColumns fitContent(String size) {
    return GridTemplateColumns._('fit-content($size)');
  }
  
  static GridTemplateColumns minmax(String min, String max) {
    return GridTemplateColumns._('minmax($min, $max)');
  }
  
  static GridTemplateColumns custom(String value) {
    return GridTemplateColumns._(value);
  }
}

class GridTemplateRows {
  final String value;
  
  const GridTemplateRows._(this.value);
  
  static GridTemplateRows repeat(int count, String size) {
    return GridTemplateRows._('repeat($count, $size)');
  }
  
  static GridTemplateRows fitContent(String size) {
    return GridTemplateRows._('fit-content($size)');
  }
  
  static GridTemplateRows minmax(String min, String max) {
    return GridTemplateRows._('minmax($min, $max)');
  }
  
  static GridTemplateRows custom(String value) {
    return GridTemplateRows._(value);
  }
}

class GridColumn {
  final String value;
  
  const GridColumn._(this.value);
  
  static GridColumn span(int count) {
    return GridColumn._('span $count');
  }
  
  static GridColumn custom(String value) {
    return GridColumn._(value);
  }
}

class GridRow {
  final String value;
  
  const GridRow._(this.value);
  
  static GridRow span(int count) {
    return GridRow._('span $count');
  }
  
  static GridRow custom(String value) {
    return GridRow._(value);
  }
}

class Gap {
  final String value;
  
  const Gap._(this.value);
  
  static Gap all(String value) {
    return Gap._(value);
  }
  
  static Gap rowColumn(String row, String column) {
    return Gap._('$row $column');
  }
}
