/// A modern CSS builder that mimics Jaspr's CSS functionality with enhanced features
///
/// Example usage:
/// ```dart
/// final styles = [
///   css('.counter', [
///     css('&').styles(
///       display: Display.flex,
///       padding: '10px 0',
///     ),
///     css('button', [
///       css('&').styles(
///         width: '2em',
///         height: '2em',
///       ),
///       css('&:hover').styles(
///         backgroundColor: '#0001',
///       ),
///     ]),
///   ]),
/// ];
/// 
/// final cssString = exportToCss(styles);
/// ```

/// Represents CSS display property values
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
  
  // Modern display values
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
  
  // Additional modern display values
  static const gridTemplate = Display._('grid-template');
  static const inlineGridTemplate = Display._('inline-grid-template');
  static const subgrid = Display._('subgrid');
  static const inlineSubgrid = Display._('inline-subgrid');
  static const math = Display._('math');
  static const inlineMath = Display._('inline-math');
  
  // Newer display values
  static const flow = Display._('flow');
  static const tableColumn = Display._('table-column');
  static const tableColumnGroup = Display._('table-column-group');
  static const tableHeaderGroup = Display._('table-header-group');
  static const tableFooterGroup = Display._('table-footer-group');
  static const tableRowGroup = Display._('table-row-group');
  static const tableCaption = Display._('table-caption');
}

/// Represents CSS position property values
class Position {
  final String value;
  
  const Position._(this.value);
  
  static const relative = Position._('relative');
  static const absolute = Position._('absolute');
  static const fixed = Position._('fixed');
  static const sticky = Position._('sticky');
  static const staticPosition = Position._('static');
}

/// Represents CSS grid-template-columns property values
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

/// Represents CSS grid-template-rows property values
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

/// Represents CSS grid-column property values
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

/// Represents CSS grid-row property values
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

/// Represents CSS gap property values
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

/// Represents CSS cursor property values
class Cursor {
  final String value;
  
  const Cursor._(this.value);
  
  static const pointer = Cursor._('pointer');
  static const defaultCursor = Cursor._('default');
  static const text = Cursor._('text');
  static const grab = Cursor._('grab');
  static const grabbing = Cursor._('grabbing');
  static const move = Cursor._('move');
  static const notAllowed = Cursor._('not-allowed');
  static const zoomIn = Cursor._('zoom-in');
  static const zoomOut = Cursor._('zoom-out');
}

/// Represents CSS text-align property values
class TextAlign {
  final String value;
  
  const TextAlign._(this.value);
  
  static const center = TextAlign._('center');
  static const left = TextAlign._('left');
  static const right = TextAlign._('right');
  static const justify = TextAlign._('justify');
}

/// Represents CSS box-sizing property values
class BoxSizing {
  final String value;
  
  const BoxSizing._(this.value);
  
  static const borderBox = BoxSizing._('border-box');
  static const contentBox = BoxSizing._('content-box');
}

/// Represents CSS object-fit property values
class ObjectFit {
  final String value;
  
  const ObjectFit._(this.value);
  
  static const fill = ObjectFit._('fill');
  static const contain = ObjectFit._('contain');
  static const cover = ObjectFit._('cover');
  static const none = ObjectFit._('none');
  static const scaleDown = ObjectFit._('scale-down');
}

/// Represents CSS object-position property values
class ObjectPosition {
  final String value;
  
  const ObjectPosition._(this.value);
  
  static const leftTop = ObjectPosition._('left top');
  static const leftCenter = ObjectPosition._('left center');
  static const leftBottom = ObjectPosition._('left bottom');
  static const rightTop = ObjectPosition._('right top');
  static const rightCenter = ObjectPosition._('right center');
  static const rightBottom = ObjectPosition._('right bottom');
  static const centerTop = ObjectPosition._('center top');
  static const centerCenter = ObjectPosition._('center center');
  static const centerBottom = ObjectPosition._('center bottom');
}

/// Represents CSS transition property values
class Transition {
  final String value;
  
  const Transition._(this.value);
  
  static Transition single(String property, String duration, [String timingFunction = 'ease', String delay = '0s']) {
    return Transition._('$property $duration $timingFunction $delay');
  }
  
  static Transition multiple(List<Transition> transitions) {
    return Transition._(transitions.map((t) => t.value).join(', '));
  }
}

/// Represents CSS animation property values
class Animation {
  final String value;
  
  const Animation._(this.value);
  
  static Animation single(String name, String duration, {
    String timingFunction = 'ease',
    String delay = '0s',
    String iterationCount = '1',
    String direction = 'normal',
    String fillMode = 'none',
    String playState = 'running'
  }) {
    return Animation._('$duration $timingFunction $delay $iterationCount $direction $fillMode $playState $name');
  }
  
  static Animation multiple(List<Animation> animations) {
    return Animation._(animations.map((a) => a.value).join(', '));
  }
}

/// Represents CSS transform property values
class Transform {
  final String value;
  
  const Transform._(this.value);
  
  static Transform translate(String x, [String? y]) {
    return Transform._('translate($x${y != null ? ', $y' : ''})');
  }
  
  static Transform scale(String x, [String? y]) {
    return Transform._('scale($x${y != null ? ', $y' : ''})');
  }
  
  static Transform rotate(String angle) {
    return Transform._('rotate($angle)');
  }
  
  static Transform skew(String x, [String? y]) {
    return Transform._('skew($x${y != null ? ', $y' : ''})');
  }
  
  static Transform matrix(String a, String b, String c, String d, String e, String f) {
    return Transform._('matrix($a, $b, $c, $d, $e, $f)');
  }
  
  static Transform multiple(List<Transform> transforms) {
    return Transform._(transforms.map((t) => t.value).join(' '));
  }
}

/// Represents CSS justify-content property values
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

/// Represents CSS align-items property values
class AlignItems {
  final String value;
  
  const AlignItems._(this.value);
  
  static const center = AlignItems._('center');
  static const flexStart = AlignItems._('flex-start');
  static const flexEnd = AlignItems._('flex-end');
  static const stretch = AlignItems._('stretch');
  static const baseline = AlignItems._('baseline');
}

/// Represents CSS align-self property values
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

/// Represents CSS flex-direction property values
class FlexDirection {
  final String value;
  
  const FlexDirection._(this.value);
  
  static const row = FlexDirection._('row');
  static const rowReverse = FlexDirection._('row-reverse');
  static const column = FlexDirection._('column');
  static const columnReverse = FlexDirection._('column-reverse');
}

/// Represents CSS flex-wrap property values
class FlexWrap {
  final String value;
  
  const FlexWrap._(this.value);
  
  static const wrap = FlexWrap._('wrap');
  static const nowrap = FlexWrap._('nowrap');
  static const wrapReverse = FlexWrap._('wrap-reverse');
}

/// Represents CSS overflow property values
class Overflow {
  final String value;
  
  const Overflow._(this.value);
  
  static const visible = Overflow._('visible');
  static const hidden = Overflow._('hidden');
  static const scroll = Overflow._('scroll');
  static const auto = Overflow._('auto');
  
  static Overflow both(Overflow value) {
    return Overflow._('${value.value} ${value.value}');
  }
  
  static Overflow xy(Overflow x, Overflow y) {
    return Overflow._('${x.value} ${y.value}');
  }
}

/// Represents CSS border property values
class Border {
  final String value;
  
  const Border._(this.value);
  
  static const unset = Border._('unset');
  
  static Border solid({String? color, String? width}) {
    return Border._('${width ?? '1px'} solid ${color ?? '#000'}');
  }
  
  static Border dashed({String? color, String? width}) {
    return Border._('${width ?? '1px'} dashed ${color ?? '#000'}');
  }
  
  static Border dotted({String? color, String? width}) {
    return Border._('${width ?? '1px'} dotted ${color ?? '#000'}');
  }
  
  static Border none() {
    return Border._('none');
  }
}

/// Represents CSS border-radius property values
class BorderRadius {
  final String value;
  
  const BorderRadius._(this.value);
  
  static BorderRadius all(Radius radius) {
    return BorderRadius._(radius.value);
  }
  
  static BorderRadius only({Radius? topLeft, Radius? topRight, Radius? bottomLeft, Radius? bottomRight}) {
    // If all corners are the same, use shorthand
    if (topLeft != null && 
        topRight != null && 
        bottomLeft != null && 
        bottomRight != null &&
        topLeft.value == topRight.value &&
        topRight.value == bottomLeft.value &&
        bottomLeft.value == bottomRight.value) {
      return BorderRadius._(topLeft.value);
    }
    
    // Build the full border-radius value
    final tl = topLeft?.value ?? '0';
    final tr = topRight?.value ?? '0';
    final br = bottomRight?.value ?? '0';
    final bl = bottomLeft?.value ?? '0';
    
    // If top and bottom are the same
    if (tl == tr && bl == br) {
      if (tl == bl) {
        return BorderRadius._(tl); // All corners same
      } else {
        return BorderRadius._('$tl $bl'); // Top/bottom same
      }
    }
    
    // Full specification
    return BorderRadius._('$tl $tr $br $bl');
  }
}

/// Represents CSS radius values
class Radius {
  final String value;
  
  const Radius._(this.value);
  
  static Radius circular(String value) {
    return Radius._(value);
  }
}

/// Represents CSS padding property values
class Padding {
  final String value;
  
  const Padding._(this.value);
  
  static Padding symmetric({String? vertical, String? horizontal}) {
    if (vertical != null && horizontal != null) {
      return Padding._('$vertical $horizontal');
    } else if (vertical != null) {
      return Padding._('$vertical');
    } else if (horizontal != null) {
      return Padding._('0 $horizontal');
    }
    return Padding._('0');
  }
  
  static Padding all(String value) {
    return Padding._(value);
  }
  
  static Padding only({String? top, String? right, String? bottom, String? left}) {
    final t = top ?? '0';
    final r = right ?? '0';
    final b = bottom ?? '0';
    final l = left ?? '0';
    return Padding._('$t $r $b $l');
  }
}

/// Represents CSS margin property values
class Margin {
  final String value;
  
  const Margin._(this.value);
  
  static Margin symmetric({String? vertical, String? horizontal}) {
    if (vertical != null && horizontal != null) {
      return Margin._('$vertical $horizontal');
    } else if (vertical != null) {
      return Margin._('$vertical');
    } else if (horizontal != null) {
      return Margin._('0 $horizontal');
    }
    return Margin._('0');
  }
  
  static Margin all(String value) {
    return Margin._(value);
  }
  
  static Margin only({String? top, String? right, String? bottom, String? left}) {
    final t = top ?? '0';
    final r = right ?? '0';
    final b = bottom ?? '0';
    final l = left ?? '0';
    return Margin._('$t $r $b $l');
  }
}

/// Represents CSS font-weight property values
class FontWeight {
  final String value;
  
  const FontWeight._(this.value);
  
  static const normal = FontWeight._('normal');
  static const bold = FontWeight._('bold');
  static const bolder = FontWeight._('bolder');
  static const lighter = FontWeight._('lighter');
  
  static FontWeight numeric(int weight) {
    return FontWeight._('$weight');
  }
}

/// Represents CSS font-style property values
class FontStyle {
  final String value;
  
  const FontStyle._(this.value);
  
  static const normal = FontStyle._('normal');
  static const italic = FontStyle._('italic');
  static const oblique = FontStyle._('oblique');
}

/// Represents CSS text-decoration property values
class TextDecoration {
  final String value;
  
  const TextDecoration._(this.value);
  
  static const none = TextDecoration._('none');
  static const underline = TextDecoration._('underline');
  static const overline = TextDecoration._('overline');
  static const lineThrough = TextDecoration._('line-through');
  
  static TextDecoration combined(List<TextDecoration> decorations) {
    return TextDecoration._(decorations.map((d) => d.value).join(' '));
  }
}

/// Represents CSS background-repeat property values
class BackgroundRepeat {
  final String value;
  
  const BackgroundRepeat._(this.value);
  
  static const repeat = BackgroundRepeat._('repeat');
  static const repeatX = BackgroundRepeat._('repeat-x');
  static const repeatY = BackgroundRepeat._('repeat-y');
  static const noRepeat = BackgroundRepeat._('no-repeat');
  static const space = BackgroundRepeat._('space');
  static const round = BackgroundRepeat._('round');
}

/// Represents CSS background-size property values
class BackgroundSize {
  final String value;
  
  const BackgroundSize._(this.value);
  
  static const cover = BackgroundSize._('cover');
  static const contain = BackgroundSize._('contain');
  static const auto = BackgroundSize._('auto');
  
  static BackgroundSize custom(String width, [String? height]) {
    return BackgroundSize._('$width${height != null ? ' $height' : ''}');
  }
}

/// Represents CSS background-position property values
class BackgroundPosition {
  final String value;
  
  const BackgroundPosition._(this.value);
  
  static const leftTop = BackgroundPosition._('left top');
  static const leftCenter = BackgroundPosition._('left center');
  static const leftBottom = BackgroundPosition._('left bottom');
  static const rightTop = BackgroundPosition._('right top');
  static const rightCenter = BackgroundPosition._('right center');
  static const rightBottom = BackgroundPosition._('right bottom');
  static const centerTop = BackgroundPosition._('center top');
  static const centerCenter = BackgroundPosition._('center center');
  static const centerBottom = BackgroundPosition._('center bottom');
}

/// Represents CSS box-shadow property values
class BoxShadow {
  final String value;
  
  const BoxShadow._(this.value);
  
  static BoxShadow simple({String? offsetX, String? offsetY, String? blurRadius, String? color}) {
    return BoxShadow._('${offsetX ?? '0'} ${offsetY ?? '0'} ${blurRadius ?? '0'} ${color ?? '#000'}');
  }
  
  static BoxShadow inset({String? offsetX, String? offsetY, String? blurRadius, String? color}) {
    return BoxShadow._('inset ${offsetX ?? '0'} ${offsetY ?? '0'} ${blurRadius ?? '0'} ${color ?? '#000'}');
  }
  
  static BoxShadow multiple(List<BoxShadow> shadows) {
    return BoxShadow._(shadows.map((s) => s.value).join(', '));
  }
}

/// Represents CSS opacity property values
class Opacity {
  final String value;
  
  const Opacity._(this.value);
  
  static Opacity fromDouble(double opacity) {
    return Opacity._('$opacity');
  }
}

/// Represents CSS filter property values
class Filter {
  final String value;
  
  const Filter._(this.value);
  
  static Filter blur(String radius) {
    return Filter._('blur($radius)');
  }
  
  static Filter brightness(String amount) {
    return Filter._('brightness($amount)');
  }
  
  static Filter contrast(String amount) {
    return Filter._('contrast($amount)');
  }
  
  static Filter dropShadow(String offsetX, String offsetY, String blurRadius, [String? color]) {
    return Filter._('drop-shadow($offsetX $offsetY $blurRadius${color != null ? ' $color' : ''})');
  }
  
  static Filter grayscale(String amount) {
    return Filter._('grayscale($amount)');
  }
  
  static Filter hueRotate(String angle) {
    return Filter._('hue-rotate($angle)');
  }
  
  static Filter invert(String amount) {
    return Filter._('invert($amount)');
  }
  
  static Filter opacity(String amount) {
    return Filter._('opacity($amount)');
  }
  
  static Filter saturate(String amount) {
    return Filter._('saturate($amount)');
  }
  
  static Filter sepia(String amount) {
    return Filter._('sepia($amount)');
  }
  
  static Filter multiple(List<Filter> filters) {
    return Filter._(filters.map((f) => f.value).join(' '));
  }
  
  // Additional filter functions
  static Filter url(String url) {
    return Filter._('url($url)');
  }
  
  static Filter saturateHueRotate(String saturateAmount, String hueRotateAngle) {
    return Filter._('saturate($saturateAmount) hue-rotate($hueRotateAngle)');
  }
}

/// Represents CSS container-type property values
class ContainerType {
  final String value;
  
  const ContainerType._(this.value);
  
  static const normal = ContainerType._('normal');
  static const size = ContainerType._('size');
  static const inlineSize = ContainerType._('inline-size');
}

/// Represents CSS container-name property values
class ContainerName {
  final String value;
  
  const ContainerName._(this.value);
  
  static ContainerName named(String name) {
    return ContainerName._(name);
  }
  
  static ContainerName multiple(List<String> names) {
    return ContainerName._(names.join(' '));
  }
}

/// Represents CSS aspect-ratio property values
class AspectRatio {
  final String value;
  
  const AspectRatio._(this.value);
  
  static const auto = AspectRatio._('auto');
  static AspectRatio custom(String ratio) => AspectRatio._(ratio);
  static const square = AspectRatio._('1 / 1');
  static const video = AspectRatio._('16 / 9');
  static const photo = AspectRatio._('4 / 3');
}

/// Represents CSS scroll-behavior property values
class ScrollBehavior {
  final String value;
  
  const ScrollBehavior._(this.value);
  
  static const auto = ScrollBehavior._('auto');
  static const smooth = ScrollBehavior._('smooth');
}

/// Represents CSS scroll-snap-type property values
class ScrollSnapType {
  final String value;
  
  const ScrollSnapType._(this.value);
  
  static const none = ScrollSnapType._('none');
  static const x = ScrollSnapType._('x');
  static const y = ScrollSnapType._('y');
  static const block = ScrollSnapType._('block');
  static const inline = ScrollSnapType._('inline');
  static const both = ScrollSnapType._('both');
  
  static ScrollSnapType mandatory(String axis) {
    return ScrollSnapType._('$axis mandatory');
  }
  
  static ScrollSnapType proximity(String axis) {
    return ScrollSnapType._('$axis proximity');
  }
}

/// Represents CSS scroll-snap-align property values
class ScrollSnapAlign {
  final String value;
  
  const ScrollSnapAlign._(this.value);
  
  static const none = ScrollSnapAlign._('none');
  static const start = ScrollSnapAlign._('start');
  static const end = ScrollSnapAlign._('end');
  static const center = ScrollSnapAlign._('center');
  
  static ScrollSnapAlign both(String value) {
    return ScrollSnapAlign._('$value $value');
  }
}

/// Represents CSS text-transform property values
class TextTransform {
  final String value;
  
  const TextTransform._(this.value);
  
  static const none = TextTransform._('none');
  static const capitalize = TextTransform._('capitalize');
  static const uppercase = TextTransform._('uppercase');
  static const lowercase = TextTransform._('lowercase');
  static const fullWidth = TextTransform._('full-width');
}

/// Represents CSS word-break property values
class WordBreak {
  final String value;
  
  const WordBreak._(this.value);
  
  static const normal = WordBreak._('normal');
  static const breakAll = WordBreak._('break-all');
  static const keepAll = WordBreak._('keep-all');
  static const breakWord = WordBreak._('break-word');
}

/// Represents CSS overflow-wrap property values
class OverflowWrap {
  final String value;
  
  const OverflowWrap._(this.value);
  
  static const normal = OverflowWrap._('normal');
  static const breakWord = OverflowWrap._('break-word');
  static const anywhere = OverflowWrap._('anywhere');
}

/// Represents CSS hyphens property values
class Hyphens {
  final String value;
  
  const Hyphens._(this.value);
  
  static const none = Hyphens._('none');
  static const manual = Hyphens._('manual');
  static const auto = Hyphens._('auto');
}

/// Represents CSS text-orientation property values
class TextOrientation {
  final String value;
  
  const TextOrientation._(this.value);
  
  static const mixed = TextOrientation._('mixed');
  static const upright = TextOrientation._('upright');
  static const sideways = TextOrientation._('sideways');
  static const sidewaysRight = TextOrientation._('sideways-right');
  static const sidewaysLeft = TextOrientation._('sideways-left');
  static const useGlyphOrientation = TextOrientation._('use-glyph-orientation');
}

/// Represents CSS writing-mode property values
class WritingMode {
  final String value;
  
  const WritingMode._(this.value);
  
  static const horizontalTb = WritingMode._('horizontal-tb');
  static const verticalRl = WritingMode._('vertical-rl');
  static const verticalLr = WritingMode._('vertical-lr');
  static const sidewaysRl = WritingMode._('sideways-rl');
  static const sidewaysLr = WritingMode._('sideways-lr');
}

/// Represents CSS text-combine-upright property values
class TextCombineUpright {
  final String value;
  
  const TextCombineUpright._(this.value);
  
  static const none = TextCombineUpright._('none');
  static const all = TextCombineUpright._('all');
  static TextCombineUpright digits(int digits) => TextCombineUpright._('digits $digits');
}

/// Represents CSS font-kerning property values
class FontKerning {
  final String value;
  
  const FontKerning._(this.value);
  
  static const auto = FontKerning._('auto');
  static const normal = FontKerning._('normal');
  static const none = FontKerning._('none');
}

/// Represents CSS font-variant property values
class FontVariant {
  final String value;
  
  const FontVariant._(this.value);
  
  static const normal = FontVariant._('normal');
  static const smallCaps = FontVariant._('small-caps');
  static const allSmallCaps = FontVariant._('all-small-caps');
  static const petiteCaps = FontVariant._('petite-caps');
  static const allPetiteCaps = FontVariant._('all-petite-caps');
  static const unicase = FontVariant._('unicase');
  static const titlingCaps = FontVariant._('titling-caps');
}

/// Represents CSS font-feature-settings property values
class FontFeatureSettings {
  final String value;
  
  const FontFeatureSettings._(this.value);
  
  static const normal = FontFeatureSettings._('normal');
  static FontFeatureSettings custom(String settings) => FontFeatureSettings._(settings);
}

/// Represents CSS font-optical-sizing property values
class FontOpticalSizing {
  final String value;
  
  const FontOpticalSizing._(this.value);
  
  static const auto = FontOpticalSizing._('auto');
  static const none = FontOpticalSizing._('none');
}

/// Represents CSS font-variation-settings property values
class FontVariationSettings {
  final String value;
  
  const FontVariationSettings._(this.value);
  
  static const normal = FontVariationSettings._('normal');
  static FontVariationSettings custom(String settings) => FontVariationSettings._(settings);
}

/// Represents CSS text-rendering property values
class TextRendering {
  final String value;
  
  const TextRendering._(this.value);
  
  static const auto = TextRendering._('auto');
  static const optimizeSpeed = TextRendering._('optimizeSpeed');
  static const optimizeLegibility = TextRendering._('optimizeLegibility');
  static const geometricPrecision = TextRendering._('geometricPrecision');
}

/// Represents CSS user-select property values
class UserSelect {
  final String value;
  
  const UserSelect._(this.value);
  
  static const auto = UserSelect._('auto');
  static const text = UserSelect._('text');
  static const none = UserSelect._('none');
  static const contain = UserSelect._('contain');
  static const all = UserSelect._('all');
}

/// Represents CSS touch-action property values
class TouchAction {
  final String value;
  
  const TouchAction._(this.value);
  
  static const auto = TouchAction._('auto');
  static const none = TouchAction._('none');
  static const panX = TouchAction._('pan-x');
  static const panY = TouchAction._('pan-y');
  static const panLeft = TouchAction._('pan-left');
  static const panRight = TouchAction._('pan-right');
  static const panUp = TouchAction._('pan-up');
  static const panDown = TouchAction._('pan-down');
  static const pinchZoom = TouchAction._('pinch-zoom');
  static const manipulation = TouchAction._('manipulation');
}

/// Represents CSS pointer-events property values
class PointerEvents {
  final String value;
  
  const PointerEvents._(this.value);
  
  static const auto = PointerEvents._('auto');
  static const none = PointerEvents._('none');
  static const visiblePainted = PointerEvents._('visiblePainted');
  static const visibleFill = PointerEvents._('visibleFill');
  static const visibleStroke = PointerEvents._('visibleStroke');
  static const visible = PointerEvents._('visible');
  static const painted = PointerEvents._('painted');
  static const fill = PointerEvents._('fill');
  static const stroke = PointerEvents._('stroke');
  static const all = PointerEvents._('all');
}

/// Represents CSS resize property values
class Resize {
  final String value;
  
  const Resize._(this.value);
  
  static const none = Resize._('none');
  static const both = Resize._('both');
  static const horizontal = Resize._('horizontal');
  static const vertical = Resize._('vertical');
  static const block = Resize._('block');
  static const inline = Resize._('inline');
}

/// Represents CSS contain property values
class Contain {
  final String value;
  
  const Contain._(this.value);
  
  static const none = Contain._('none');
  static const strict = Contain._('strict');
  static const content = Contain._('content');
  static const size = Contain._('size');
  static const layout = Contain._('layout');
  static const style = Contain._('style');
  static const paint = Contain._('paint');
  static Contain custom(String value) => Contain._(value);
}

/// Represents CSS content-visibility property values
class ContentVisibility {
  final String value;
  
  const ContentVisibility._(this.value);
  
  static const visible = ContentVisibility._('visible');
  static const auto = ContentVisibility._('auto');
  static const hidden = ContentVisibility._('hidden');
}

/// Represents CSS will-change property values
class WillChange {
  final String value;
  
  const WillChange._(this.value);
  
  static const auto = WillChange._('auto');
  static const scrollPosition = WillChange._('scroll-position');
  static const contents = WillChange._('contents');
  static WillChange custom(String properties) => WillChange._(properties);
}

/// Represents CSS backdrop-filter property values
class BackdropFilter {
  final String value;
  
  const BackdropFilter._(this.value);
  
  static BackdropFilter blur(String radius) {
    return BackdropFilter._('blur($radius)');
  }
  
  static BackdropFilter brightness(String amount) {
    return BackdropFilter._('brightness($amount)');
  }
  
  static BackdropFilter contrast(String amount) {
    return BackdropFilter._('contrast($amount)');
  }
  
  static BackdropFilter grayscale(String amount) {
    return BackdropFilter._('grayscale($amount)');
  }
  
  static BackdropFilter hueRotate(String angle) {
    return BackdropFilter._('hue-rotate($angle)');
  }
  
  static BackdropFilter invert(String amount) {
    return BackdropFilter._('invert($amount)');
  }
  
  static BackdropFilter opacity(String amount) {
    return BackdropFilter._('opacity($amount)');
  }
  
  static BackdropFilter saturate(String amount) {
    return BackdropFilter._('saturate($amount)');
  }
  
  static BackdropFilter sepia(String amount) {
    return BackdropFilter._('sepia($amount)');
  }
  
  static BackdropFilter multiple(List<BackdropFilter> filters) {
    return BackdropFilter._(filters.map((f) => f.value).join(' '));
  }
  
  // Additional backdrop-filter functions
  static BackdropFilter dropShadow(String offsetX, String offsetY, String blurRadius, [String? color]) {
    return BackdropFilter._('drop-shadow($offsetX $offsetY $blurRadius${color != null ? ' $color' : ''})');
  }
  
  static BackdropFilter url(String url) {
    return BackdropFilter._('url($url)');
  }
}

/// Represents CSS clip-path property values
class ClipPath {
  final String value;
  
  const ClipPath._(this.value);
  
  static ClipPath inset(String top, String right, String bottom, String left) {
    return ClipPath._('inset($top $right $bottom $left)');
  }
  
  static ClipPath circle(String radius, String positionX, String positionY) {
    return ClipPath._('circle($radius at $positionX $positionY)');
  }
  
  static ClipPath ellipse(String radiusX, String radiusY, String positionX, String positionY) {
    return ClipPath._('ellipse($radiusX $radiusY at $positionX $positionY)');
  }
  
  static ClipPath polygon(String points) {
    return ClipPath._('polygon($points)');
  }
  
  // Additional clip-path functions
  static ClipPath path(String pathDefinition) {
    return ClipPath._('path("$pathDefinition")');
  }
  
  static ClipPath url(String url) {
    return ClipPath._('url($url)');
  }
}

class CssRule {
  final String selector;
  final Map<String, String> properties;
  final List<CssRule> children;

  CssRule({
    required this.selector,
    required this.properties,
    this.children = const [],
  });

  /// Create a new rule with additional styles
  CssRule styles({
    Display? display,
    Position? position,
    String? top,
    String? right,
    String? bottom,
    String? left,
    String? width,
    String? height,
    Padding? padding,
    Margin? margin,
    String? backgroundColor,
    String? color,
    String? fontSize,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
    TextDecoration? textDecoration,
    TextAlign? textAlign,
    Border? border,
    BorderRadius? borderRadius,
    Cursor? cursor,
    JustifyContent? justifyContent,
    AlignItems? alignItems,
    AlignSelf? alignSelf,
    FlexDirection? flexDirection,
    FlexWrap? flexWrap,
    String? flex,
    String? zIndex,
    Overflow? overflow,
    BoxSizing? boxSizing,
    String? minWidth,
    String? minHeight,
    String? maxWidth,
    String? maxHeight,
    BackgroundRepeat? backgroundRepeat,
    BackgroundSize? backgroundSize,
    BackgroundPosition? backgroundPosition,
    String? backgroundImage,
    BoxShadow? boxShadow,
    Opacity? opacity,
    Transform? transform,
    // Grid properties
    GridTemplateColumns? gridTemplateColumns,
    GridTemplateRows? gridTemplateRows,
    String? gridTemplateAreas,
    String? gridColumn,
    String? gridRow,
    Gap? gap,
    Gap? rowGap,
    Gap? columnGap,
    // Object properties
    ObjectFit? objectFit,
    ObjectPosition? objectPosition,
    // Transition and animation
    Transition? transition,
    Animation? animation,
    // Filter effects
    Filter? filter,
    BackdropFilter? backdropFilter,
    // Clip path
    ClipPath? clipPath,
    // Container properties
    ContainerType? containerType,
    ContainerName? containerName,
    // Aspect ratio
    AspectRatio? aspectRatio,
    // Scroll properties
    ScrollBehavior? scrollBehavior,
    ScrollSnapType? scrollSnapType,
    ScrollSnapAlign? scrollSnapAlign,
    // Text properties
    TextTransform? textTransform,
    WordBreak? wordBreak,
    OverflowWrap? overflowWrap,
    Hyphens? hyphens,
    String? lineHeight,
    String? letterSpacing,
    String? wordSpacing,
    // New text properties
    TextOrientation? textOrientation,
    WritingMode? writingMode,
    TextCombineUpright? textCombineUpright,
    FontKerning? fontKerning,
    FontVariant? fontVariant,
    FontFeatureSettings? fontFeatureSettings,
    FontOpticalSizing? fontOpticalSizing,
    FontVariationSettings? fontVariationSettings,
    TextRendering? textRendering,
    // Interaction properties
    UserSelect? userSelect,
    TouchAction? touchAction,
    PointerEvents? pointerEvents,
    // Layout properties
    Resize? resize,
    Contain? contain,
    ContentVisibility? contentVisibility,
    WillChange? willChange,
    // Variables
    Map<String, String>? variables,
    // Custom properties
    Map<String, String>? custom,
  }) {
    final newProperties = <String, String>{};

    void addProperty(String key, String? value) {
      if (value != null) {
        newProperties[key] = value;
      }
    }

    void addClassProperty<T>(String key, T? value, String Function(T) converter) {
      if (value != null) {
        newProperties[key] = converter(value);
      }
    }

    addClassProperty<Display>('display', display, (d) => d.value);
    addClassProperty<Position>('position', position, (p) => p.value);
    addProperty('top', top);
    addProperty('right', right);
    addProperty('bottom', bottom);
    addProperty('left', left);
    addProperty('width', width);
    addProperty('height', height);
    addClassProperty<Padding>('padding', padding, (p) => p.value);
    addClassProperty<Margin>('margin', margin, (m) => m.value);
    addProperty('background-color', backgroundColor);
    addProperty('color', color);
    addProperty('font-size', fontSize);
    addClassProperty<FontWeight>('font-weight', fontWeight, (f) => f.value);
    addClassProperty<FontStyle>('font-style', fontStyle, (f) => f.value);
    addClassProperty<TextDecoration>('text-decoration', textDecoration, (t) => t.value);
    addClassProperty<TextAlign>('text-align', textAlign, (t) => t.value);
    addClassProperty<Border>('border', border, (b) => b.value);
    addClassProperty<BorderRadius>('border-radius', borderRadius, (b) => b.value);
    addClassProperty<Cursor>('cursor', cursor, (c) => c.value);
    addClassProperty<JustifyContent>('justify-content', justifyContent, (j) => j.value);
    addClassProperty<AlignItems>('align-items', alignItems, (a) => a.value);
    addClassProperty<AlignSelf>('align-self', alignSelf, (a) => a.value);
    addClassProperty<FlexDirection>('flex-direction', flexDirection, (f) => f.value);
    addClassProperty<FlexWrap>('flex-wrap', flexWrap, (f) => f.value);
    addProperty('flex', flex);
    addProperty('z-index', zIndex);
    addClassProperty<Overflow>('overflow', overflow, (o) => o.value);
    addClassProperty<BoxSizing>('box-sizing', boxSizing, (b) => b.value);
    addProperty('min-width', minWidth);
    addProperty('min-height', minHeight);
    addProperty('max-width', maxWidth);
    addProperty('max-height', maxHeight);
    addClassProperty<BackgroundRepeat>('background-repeat', backgroundRepeat, (b) => b.value);
    addClassProperty<BackgroundSize>('background-size', backgroundSize, (b) => b.value);
    addClassProperty<BackgroundPosition>('background-position', backgroundPosition, (b) => b.value);
    addProperty('background-image', backgroundImage);
    addClassProperty<BoxShadow>('box-shadow', boxShadow, (b) => b.value);
    addClassProperty<Opacity>('opacity', opacity, (o) => o.value);
    addClassProperty<Transform>('transform', transform, (t) => t.value);
    
    // Grid properties
    addClassProperty<GridTemplateColumns>('grid-template-columns', gridTemplateColumns, (g) => g.value);
    addClassProperty<GridTemplateRows>('grid-template-rows', gridTemplateRows, (g) => g.value);
    addProperty('grid-template-areas', gridTemplateAreas);
    addProperty('grid-column', gridColumn);
    addProperty('grid-row', gridRow);
    addClassProperty<Gap>('gap', gap, (g) => g.value);
    addClassProperty<Gap>('row-gap', rowGap, (g) => g.value);
    addClassProperty<Gap>('column-gap', columnGap, (g) => g.value);
    
    // Object properties
    addClassProperty<ObjectFit>('object-fit', objectFit, (o) => o.value);
    addClassProperty<ObjectPosition>('object-position', objectPosition, (o) => o.value);
    
    // Transition and animation
    addClassProperty<Transition>('transition', transition, (t) => t.value);
    addClassProperty<Animation>('animation', animation, (a) => a.value);
    
    // Filter effects
    addClassProperty<Filter>('filter', filter, (f) => f.value);
    addClassProperty<BackdropFilter>('backdrop-filter', backdropFilter, (b) => b.value);
    
    // Clip path
    addClassProperty<ClipPath>('clip-path', clipPath, (c) => c.value);
    
    // Container properties
    addClassProperty<ContainerType>('container-type', containerType, (c) => c.value);
    addClassProperty<ContainerName>('container-name', containerName, (c) => c.value);
    
    // Aspect ratio
    addClassProperty<AspectRatio>('aspect-ratio', aspectRatio, (a) => a.value);
    
    // Scroll properties
    addClassProperty<ScrollBehavior>('scroll-behavior', scrollBehavior, (s) => s.value);
    addClassProperty<ScrollSnapType>('scroll-snap-type', scrollSnapType, (s) => s.value);
    addClassProperty<ScrollSnapAlign>('scroll-snap-align', scrollSnapAlign, (s) => s.value);
    
    // Text properties
    addClassProperty<TextTransform>('text-transform', textTransform, (t) => t.value);
    addClassProperty<WordBreak>('word-break', wordBreak, (w) => w.value);
    addClassProperty<OverflowWrap>('overflow-wrap', overflowWrap, (o) => o.value);
    addClassProperty<Hyphens>('hyphens', hyphens, (h) => h.value);
    addProperty('line-height', lineHeight);
    addProperty('letter-spacing', letterSpacing);
    addProperty('word-spacing', wordSpacing);
    
    // New text properties
    addClassProperty<TextOrientation>('text-orientation', textOrientation, (t) => t.value);
    addClassProperty<WritingMode>('writing-mode', writingMode, (w) => w.value);
    addClassProperty<TextCombineUpright>('text-combine-upright', textCombineUpright, (t) => t.value);
    addClassProperty<FontKerning>('font-kerning', fontKerning, (f) => f.value);
    addClassProperty<FontVariant>('font-variant', fontVariant, (f) => f.value);
    addClassProperty<FontFeatureSettings>('font-feature-settings', fontFeatureSettings, (f) => f.value);
    addClassProperty<FontOpticalSizing>('font-optical-sizing', fontOpticalSizing, (f) => f.value);
    addClassProperty<FontVariationSettings>('font-variation-settings', fontVariationSettings, (f) => f.value);
    addClassProperty<TextRendering>('text-rendering', textRendering, (t) => t.value);
    
    // Interaction properties
    addClassProperty<UserSelect>('user-select', userSelect, (u) => u.value);
    addClassProperty<TouchAction>('touch-action', touchAction, (t) => t.value);
    addClassProperty<PointerEvents>('pointer-events', pointerEvents, (p) => p.value);
    
    // Layout properties
    addClassProperty<Resize>('resize', resize, (r) => r.value);
    addClassProperty<Contain>('contain', contain, (c) => c.value);
    addClassProperty<ContentVisibility>('content-visibility', contentVisibility, (c) => c.value);
    addClassProperty<WillChange>('will-change', willChange, (w) => w.value);
    
    // Variables
    if (variables != null) {
      variables.forEach((key, value) {
        newProperties['--$key'] = value;
      });
    }

    if (custom != null) {
      newProperties.addAll(custom);
    }

    return CssRule(
      selector: selector,
      properties: {...properties, ...newProperties},
      children: children,
    );
  }

  /// Convert this rule to CSS string
  String toCssString([String parentSelector = '']) {
    final resolvedSelector = _resolveSelector(parentSelector);
    final indent = parentSelector.isEmpty ? '' : '  ';
    
    final buffer = StringBuffer();
    
    if (properties.isNotEmpty) {
      buffer.writeln('$resolvedSelector {');
      properties.forEach((key, value) {
        buffer.writeln('  $indent$key: $value;');
      });
      buffer.writeln('}');
    }
    
    for (final child in children) {
      buffer.write(child.toCssString(resolvedSelector));
    }
    
    return buffer.toString();
  }

  String _resolveSelector(String parent) {
    if (selector.startsWith('&')) {
      return selector.replaceAll('&', parent);
    } else if (parent.isEmpty) {
      return selector;
    } else {
      return '$parent $selector';
    }
  }
  
  /// Create a new rule with additional children
  CssRule nest(List<CssRule> newChildren) {
    return CssRule(
      selector: selector,
      properties: properties,
      children: [...children, ...newChildren],
    );
  }
  
  /// Create a new rule with modified selector
  CssRule withSelector(String newSelector) {
    return CssRule(
      selector: newSelector,
      properties: properties,
      children: children,
    );
  }
  
  /// Create a new rule with merged properties
  CssRule merge(CssRule other) {
    return CssRule(
      selector: selector,
      properties: {...properties, ...other.properties},
      children: [...children, ...other.children],
    );
  }
}

class KeyframesRule {
  final String name;
  final Map<String, Map<String, String>> keyframeStyles;

  KeyframesRule({
    required this.name,
    required this.keyframeStyles,
  });

  String toCssString() {
    final buffer = StringBuffer();
    buffer.writeln('@keyframes $name {');
    
    keyframeStyles.forEach((keyframe, styles) {
      buffer.writeln('  $keyframe {');
      styles.forEach((property, value) {
        buffer.writeln('    $property: $value;');
      });
      buffer.writeln('  }');
    });
    
    buffer.writeln('}');
    return buffer.toString();
  }
}

/// Main CSS utility function
CssRule css(String selector, [List<CssRule> children = const []]) {
  return CssRule(selector: selector, properties: {}, children: children);
}

/// Create keyframes rule
KeyframesRule keyframes(String name, Map<String, Map<String, String>> styles) {
  return KeyframesRule(name: name, keyframeStyles: styles);
}

/// Export all rules to a CSS string
String exportToCss(List<Object> rules) {
  final buffer = StringBuffer();
  
  // First process keyframes
  for (final rule in rules) {
    if (rule is KeyframesRule) {
      buffer.write(rule.toCssString());
    }
  }
  
  // Then process regular CSS rules
  for (final rule in rules) {
    if (rule is CssRule) {
      buffer.write(rule.toCssString());
    }
  }
  
  return buffer.toString();
}