# CSS Builder Documentation

This document explains how to use all the features of the `css_builder.dart` library.

## Display

Represents CSS display property values.

### Usage
```dart
css('div').styles(
  display: Display.flex,
  // or
  display: Display.grid,
  // or
  display: Display.block,
  // etc.
);
```

### Available Values
- `flex`
- `block`
- `inline`
- `inlineBlock`
- `grid`
- `inlineGrid`
- `none`
- `table`
- `tableRow`
- `tableCell`
- `contents`
- `flowRoot`
- `flexbox`
- `inlineFlex`
- `gridFlow`
- `inlineGridFlow`
- `listItem`
- `runIn`
- `ruby`
- `rubyBase`
- `rubyText`
- `rubyBaseContainer`
- `rubyTextContainer`
- `gridTemplate`
- `inlineGridTemplate`
- `subgrid`
- `inlineSubgrid`
- `math`
- `inlineMath`
- `flow`
- `tableColumn`
- `tableColumnGroup`
- `tableHeaderGroup`
- `tableFooterGroup`
- `tableRowGroup`
- `tableCaption`

## Position

Represents CSS position property values.

### Usage
```dart
css('div').styles(
  position: Position.relative,
  // or
  position: Position.absolute,
  // etc.
);
```

### Available Values
- `relative`
- `absolute`
- `fixed`
- `sticky`
- `staticPosition`

## GridTemplateColumns

Represents CSS grid-template-columns property values.

### Usage
```dart
css('div').styles(
  gridTemplateColumns: GridTemplateColumns.repeat(3, '1fr'),
  // or
  gridTemplateColumns: GridTemplateColumns.fitContent('200px'),
  // or
  gridTemplateColumns: GridTemplateColumns.minmax('100px', '1fr'),
  // or
  gridTemplateColumns: GridTemplateColumns.custom('100px 1fr max-content'),
);
```

### Methods
- `repeat(int count, String size)`: Creates a repeating grid template.
- `fitContent(String size)`: Creates a fit-content grid template.
- `minmax(String min, String max)`: Creates a minmax grid template.
- `custom(String value)`: Creates a custom grid template.

## GridTemplateRows

Represents CSS grid-template-rows property values.

### Usage
```dart
css('div').styles(
  gridTemplateRows: GridTemplateRows.repeat(3, '100px'),
  // or
  gridTemplateRows: GridTemplateRows.fitContent('200px'),
  // or
  gridTemplateRows: GridTemplateRows.minmax('100px', '1fr'),
  // or
  gridTemplateRows: GridTemplateRows.custom('100px 1fr max-content'),
);
```

### Methods
- `repeat(int count, String size)`: Creates a repeating grid template.
- `fitContent(String size)`: Creates a fit-content grid template.
- `minmax(String min, String max)`: Creates a minmax grid template.
- `custom(String value)`: Creates a custom grid template.

## GridColumn

Represents CSS grid-column property values.

### Usage
```dart
css('div').styles(
  gridColumn: GridColumn.span(2),
  // or
  gridColumn: GridColumn.custom('1 / 3'),
);
```

### Methods
- `span(int count)`: Spans the element across a number of columns.
- `custom(String value)`: Sets a custom grid column value.

## GridRow

Represents CSS grid-row property values.

### Usage
```dart
css('div').styles(
  gridRow: GridRow.span(2),
  // or
  gridRow: GridRow.custom('1 / 3'),
);
```

### Methods
- `span(int count)`: Spans the element across a number of rows.
- `custom(String value)`: Sets a custom grid row value.

## Gap

Represents CSS gap property values.

### Usage
```dart
css('div').styles(
  gap: Gap.all('10px'),
  // or
  gap: Gap.rowColumn('10px', '20px'),
);
```

### Methods
- `all(String value)`: Sets the same gap for rows and columns.
- `rowColumn(String row, String column)`: Sets different gaps for rows and columns.

## Cursor

Represents CSS cursor property values.

### Usage
```dart
css('div').styles(
  cursor: Cursor.pointer,
  // or
  cursor: Cursor.grab,
  // etc.
);
```

### Available Values
- `pointer`
- `defaultCursor`
- `text`
- `grab`
- `grabbing`
- `move`
- `notAllowed`
- `zoomIn`
- `zoomOut`

## TextAlign

Represents CSS text-align property values.

### Usage
```dart
css('p').styles(
  textAlign: TextAlign.center,
  // or
  textAlign: TextAlign.left,
  // etc.
);
```

### Available Values
- `center`
- `left`
- `right`
- `justify`

## BoxSizing

Represents CSS box-sizing property values.

### Usage
```dart
css('div').styles(
  boxSizing: BoxSizing.borderBox,
  // or
  boxSizing: BoxSizing.contentBox,
);
```

### Available Values
- `borderBox`
- `contentBox`

## ObjectFit

Represents CSS object-fit property values.

### Usage
```dart
css('img').styles(
  objectFit: ObjectFit.cover,
  // or
  objectFit: ObjectFit.contain,
  // etc.
);
```

### Available Values
- `fill`
- `contain`
- `cover`
- `none`
- `scaleDown`

## ObjectPosition

Represents CSS object-position property values.

### Usage
```dart
css('img').styles(
  objectPosition: ObjectPosition.centerCenter,
  // or
  objectPosition: ObjectPosition.leftTop,
  // etc.
);
```

### Available Values
- `leftTop`
- `leftCenter`
- `leftBottom`
- `rightTop`
- `rightCenter`
- `rightBottom`
- `centerTop`
- `centerCenter`
- `centerBottom`

## Transition

Represents CSS transition property values.

### Usage
```dart
css('div').styles(
  transition: Transition.single('all', '0.3s'),
  // or
  transition: Transition.multiple([
    Transition.single('opacity', '0.3s'),
    Transition.single('transform', '0.3s'),
  ]),
);
```

### Methods
- `single(String property, String duration, [String timingFunction = 'ease', String delay = '0s'])`: Creates a single transition.
- `multiple(List<Transition> transitions)`: Combines multiple transitions.

## Animation

Represents CSS animation property values.

### Usage
```dart
css('div').styles(
  animation: Animation.single('fadeIn', '1s'),
  // or
  animation: Animation.multiple([
    Animation.single('fadeIn', '1s'),
    Animation.single('slideIn', '1s'),
  ]),
);
```

### Methods
- `single(String name, String duration, {String timingFunction = 'ease', String delay = '0s', String iterationCount = '1', String direction = 'normal', String fillMode = 'none', String playState = 'running'})`: Creates a single animation.
- `multiple(List<Animation> animations)`: Combines multiple animations.

## Transform

Represents CSS transform property values.

### Usage
```dart
css('div').styles(
  transform: Transform.translate('10px', '20px'),
  // or
  transform: Transform.scale('1.5'),
  // or
  transform: Transform.rotate('45deg'),
  // or
  transform: Transform.skew('10deg', '20deg'),
  // or
  transform: Transform.matrix('1', '0', '0', '1', '10', '20'),
  // or
  transform: Transform.multiple([
    Transform.translate('10px', '20px'),
    Transform.rotate('45deg'),
  ]),
);
```

### Methods
- `translate(String x, [String? y])`: Translates the element.
- `scale(String x, [String? y])`: Scales the element.
- `rotate(String angle)`: Rotates the element.
- `skew(String x, [String? y])`: Skews the element.
- `matrix(String a, String b, String c, String d, String e, String f)`: Applies a matrix transformation.
- `multiple(List<Transform> transforms)`: Combines multiple transformations.

## JustifyContent

Represents CSS justify-content property values.

### Usage
```dart
css('div').styles(
  justifyContent: JustifyContent.center,
  // or
  justifyContent: JustifyContent.spaceBetween,
  // etc.
);
```

### Available Values
- `center`
- `flexStart`
- `flexEnd`
- `spaceBetween`
- `spaceAround`
- `spaceEvenly`

## AlignItems

Represents CSS align-items property values.

### Usage
```dart
css('div').styles(
  alignItems: AlignItems.center,
  // or
  alignItems: AlignItems.stretch,
  // etc.
);
```

### Available Values
- `center`
- `flexStart`
- `flexEnd`
- `stretch`
- `baseline`

## AlignSelf

Represents CSS align-self property values.

### Usage
```dart
css('div').styles(
  alignSelf: AlignSelf.center,
  // or
  alignSelf: AlignSelf.stretch,
  // etc.
);
```

### Available Values
- `auto`
- `center`
- `flexStart`
- `flexEnd`
- `stretch`
- `baseline`

## FlexDirection

Represents CSS flex-direction property values.

### Usage
```dart
css('div').styles(
  flexDirection: FlexDirection.row,
  // or
  flexDirection: FlexDirection.column,
  // etc.
);
```

### Available Values
- `row`
- `rowReverse`
- `column`
- `columnReverse`

## FlexWrap

Represents CSS flex-wrap property values.

### Usage
```dart
css('div').styles(
  flexWrap: FlexWrap.wrap,
  // or
  flexWrap: FlexWrap.nowrap,
  // etc.
);
```

### Available Values
- `wrap`
- `nowrap`
- `wrapReverse`

## Overflow

Represents CSS overflow property values.

### Usage
```dart
css('div').styles(
  overflow: Overflow.hidden,
  // or
  overflow: Overflow.both(Overflow.scroll),
  // or
  overflow: Overflow.xy(Overflow.hidden, Overflow.scroll),
);
```

### Available Values
- `visible`
- `hidden`
- `scroll`
- `auto`
- `both(Overflow value)`: Sets the same overflow for both axes.
- `xy(Overflow x, Overflow y)`: Sets different overflows for x and y axes.

## Border

Represents CSS border property values.

### Usage
```dart
css('div').styles(
  border: Border.solid(color: '#000', width: '1px'),
  // or
  border: Border.dashed(color: '#000', width: '1px'),
  // or
  border: Border.dotted(color: '#000', width: '1px'),
  // or
  border: Border.none(),
  // or
  border: Border.unset,
);
```

### Methods
- `solid({String? color, String? width})`: Creates a solid border.
- `dashed({String? color, String? width})`: Creates a dashed border.
- `dotted({String? color, String? width})`: Creates a dotted border.
- `none()`: Removes the border.
- `unset`: Unsets the border.

## BorderRadius

Represents CSS border-radius property values.

### Usage
```dart
css('div').styles(
  borderRadius: BorderRadius.all(Radius.circular('10px')),
  // or
  borderRadius: BorderRadius.only(
    topLeft: Radius.circular('10px'),
    topRight: Radius.circular('20px'),
    bottomLeft: Radius.circular('30px'),
    bottomRight: Radius.circular('40px'),
  ),
);
```

### Methods
- `all(Radius radius)`: Sets the same border radius for all corners.
- `only({Radius? topLeft, Radius? topRight, Radius? bottomLeft, Radius? bottomRight})`: Sets different border radii for different corners.

## Radius

Represents CSS radius values.

### Usage
```dart
Radius.circular('10px');
```

### Methods
- `circular(String value)`: Creates a circular radius.

## Padding

Represents CSS padding property values.

### Usage
```dart
css('div').styles(
  padding: Padding.symmetric(vertical: '10px', horizontal: '20px'),
  // or
  padding: Padding.all('10px'),
  // or
  padding: Padding.only(top: '10px', right: '20px', bottom: '30px', left: '40px'),
);
```

### Methods
- `symmetric({String? vertical, String? horizontal})`: Sets symmetric padding.
- `all(String value)`: Sets the same padding for all sides.
- `only({String? top, String? right, String? bottom, String? left})`: Sets different padding for different sides.

## Margin

Represents CSS margin property values.

### Usage
```dart
css('div').styles(
  margin: Margin.symmetric(vertical: '10px', horizontal: '20px'),
  // or
  margin: Margin.all('10px'),
  // or
  margin: Margin.only(top: '10px', right: '20px', bottom: '30px', left: '40px'),
);
```

### Methods
- `symmetric({String? vertical, String? horizontal})`: Sets symmetric margin.
- `all(String value)`: Sets the same margin for all sides.
- `only({String? top, String? right, String? bottom, String? left})`: Sets different margin for different sides.

## FontWeight

Represents CSS font-weight property values.

### Usage
```dart
css('p').styles(
  fontWeight: FontWeight.bold,
  // or
  fontWeight: FontWeight.normal,
  // or
  fontWeight: FontWeight.numeric(700),
);
```

### Available Values
- `normal`
- `bold`
- `bolder`
- `lighter`
- `numeric(int weight)`: Sets a numeric font weight.

## FontStyle

Represents CSS font-style property values.

### Usage
```dart
css('p').styles(
  fontStyle: FontStyle.italic,
  // or
  fontStyle: FontStyle.normal,
  // or
  fontStyle: FontStyle.oblique,
);
```

### Available Values
- `normal`
- `italic`
- `oblique`

## TextDecoration

Represents CSS text-decoration property values.

### Usage
```dart
css('p').styles(
  textDecoration: TextDecoration.underline,
  // or
  textDecoration: TextDecoration.none,
  // or
  textDecoration: TextDecoration.combined([TextDecoration.underline, TextDecoration.lineThrough]),
);
```

### Available Values
- `none`
- `underline`
- `overline`
- `lineThrough`
- `combined(List<TextDecoration> decorations)`: Combines multiple text decorations.

## BackgroundRepeat

Represents CSS background-repeat property values.

### Usage
```dart
css('div').styles(
  backgroundRepeat: BackgroundRepeat.repeat,
  // or
  backgroundRepeat: BackgroundRepeat.noRepeat,
  // etc.
);
```

### Available Values
- `repeat`
- `repeatX`
- `repeatY`
- `noRepeat`
- `space`
- `round`

## BackgroundSize

Represents CSS background-size property values.

### Usage
```dart
css('div').styles(
  backgroundSize: BackgroundSize.cover,
  // or
  backgroundSize: BackgroundSize.contain,
  // or
  backgroundSize: BackgroundSize.custom('100px', '200px'),
);
```

### Available Values
- `cover`
- `contain`
- `auto`
- `custom(String width, [String? height])`: Sets a custom background size.

## BackgroundPosition

Represents CSS background-position property values.

### Usage
```dart
css('div').styles(
  backgroundPosition: BackgroundPosition.centerCenter,
  // or
  backgroundPosition: BackgroundPosition.leftTop,
  // etc.
);
```

### Available Values
- `leftTop`
- `leftCenter`
- `leftBottom`
- `rightTop`
- `rightCenter`
- `rightBottom`
- `centerTop`
- `centerCenter`
- `centerBottom`

## BoxShadow

Represents CSS box-shadow property values.

### Usage
```dart
css('div').styles(
  boxShadow: BoxShadow.simple(offsetX: '2px', offsetY: '2px', blurRadius: '5px', color: '#000'),
  // or
  boxShadow: BoxShadow.inset(offsetX: '2px', offsetY: '2px', blurRadius: '5px', color: '#000'),
  // or
  boxShadow: BoxShadow.multiple([
    BoxShadow.simple(offsetX: '2px', offsetY: '2px', blurRadius: '5px', color: '#000'),
    BoxShadow.simple(offsetX: '-2px', offsetY: '-2px', blurRadius: '5px', color: '#fff'),
  ]),
);
```

### Methods
- `simple({String? offsetX, String? offsetY, String? blurRadius, String? color})`: Creates a simple box shadow.
- `inset({String? offsetX, String? offsetY, String? blurRadius, String? color})`: Creates an inset box shadow.
- `multiple(List<BoxShadow> shadows)`: Combines multiple box shadows.

## Opacity

Represents CSS opacity property values.

### Usage
```dart
css('div').styles(
  opacity: Opacity.fromDouble(0.5),
);
```

### Methods
- `fromDouble(double opacity)`: Sets the opacity from a double value.

## Filter

Represents CSS filter property values.

### Usage
```dart
css('div').styles(
  filter: Filter.blur('5px'),
  // or
  filter: Filter.brightness('150%'),
  // or
  filter: Filter.contrast('200%'),
  // or
  filter: Filter.dropShadow('2px', '2px', '5px', '#000'),
  // or
  filter: Filter.grayscale('100%'),
  // or
  filter: Filter.hueRotate('90deg'),
  // or
  filter: Filter.invert('100%'),
  // or
  filter: Filter.opacity('50%'),
  // or
  filter: Filter.saturate('200%'),
  // or
  filter: Filter.sepia('100%'),
  // or
  filter: Filter.multiple([
    Filter.blur('5px'),
    Filter.brightness('150%'),
  ]),
  // or
  filter: Filter.url('#filter-id'),
  // or
  filter: Filter.saturateHueRotate('200%', '90deg'),
);
```

### Methods
- `blur(String radius)`: Applies a blur filter.
- `brightness(String amount)`: Adjusts the brightness.
- `contrast(String amount)`: Adjusts the contrast.
- `dropShadow(String offsetX, String offsetY, String blurRadius, [String? color])`: Applies a drop shadow.
- `grayscale(String amount)`: Converts to grayscale.
- `hueRotate(String angle)`: Rotates the hue.
- `invert(String amount)`: Inverts the colors.
- `opacity(String amount)`: Adjusts the opacity.
- `saturate(String amount)`: Adjusts the saturation.
- `sepia(String amount)`: Applies a sepia tone.
- `multiple(List<Filter> filters)`: Combines multiple filters.
- `url(String url)`: Applies a filter from a URL.
- `saturateHueRotate(String saturateAmount, String hueRotateAngle)`: Combines saturate and hue-rotate.

## ContainerType

Represents CSS container-type property values.

### Usage
```dart
css('div').styles(
  containerType: ContainerType.size,
  // or
  containerType: ContainerType.inlineSize,
  // or
  containerType: ContainerType.normal,
);
```

### Available Values
- `normal`
- `size`
- `inlineSize`

## ContainerName

Represents CSS container-name property values.

### Usage
```dart
css('div').styles(
  containerName: ContainerName.named('sidebar'),
  // or
  containerName: ContainerName.multiple(['sidebar', 'main']),
);
```

### Methods
- `named(String name)`: Sets a single container name.
- `multiple(List<String> names)`: Sets multiple container names.

## AspectRatio

Represents CSS aspect-ratio property values.

### Usage
```dart
css('div').styles(
  aspectRatio: AspectRatio.square,
  // or
  aspectRatio: AspectRatio.video,
  // or
  aspectRatio: AspectRatio.photo,
  // or
  aspectRatio: AspectRatio.custom('16 / 9'),
  // or
  aspectRatio: AspectRatio.auto,
);
```

### Available Values
- `auto`
- `custom(String ratio)`: Sets a custom aspect ratio.
- `square`: 1:1 aspect ratio.
- `video`: 16:9 aspect ratio.
- `photo`: 4:3 aspect ratio.

## ScrollBehavior

Represents CSS scroll-behavior property values.

### Usage
```dart
css('html').styles(
  scrollBehavior: ScrollBehavior.smooth,
  // or
  scrollBehavior: ScrollBehavior.auto,
);
```

### Available Values
- `auto`
- `smooth`

## ScrollSnapType

Represents CSS scroll-snap-type property values.

### Usage
```dart
css('div').styles(
  scrollSnapType: ScrollSnapType.x,
  // or
  scrollSnapType: ScrollSnapType.mandatory('y'),
  // or
  scrollSnapType: ScrollSnapType.proximity('both'),
);
```

### Available Values
- `none`
- `x`
- `y`
- `block`
- `inline`
- `both`
- `mandatory(String axis)`: Sets mandatory snapping for an axis.
- `proximity(String axis)`: Sets proximity snapping for an axis.

## ScrollSnapAlign

Represents CSS scroll-snap-align property values.

### Usage
```dart
css('div').styles(
  scrollSnapAlign: ScrollSnapAlign.start,
  // or
  scrollSnapAlign: ScrollSnapAlign.both('end'),
);
```

### Available Values
- `none`
- `start`
- `end`
- `center`
- `both(String value)`: Sets the same alignment for both axes.

## TextTransform

Represents CSS text-transform property values.

### Usage
```dart
css('p').styles(
  textTransform: TextTransform.uppercase,
  // or
  textTransform: TextTransform.capitalize,
  // etc.
);
```

### Available Values
- `none`
- `capitalize`
- `uppercase`
- `lowercase`
- `fullWidth`

## WordBreak

Represents CSS word-break property values.

### Usage
```dart
css('p').styles(
  wordBreak: WordBreak.breakAll,
  // or
  wordBreak: WordBreak.keepAll,
  // etc.
);
```

### Available Values
- `normal`
- `breakAll`
- `keepAll`
- `breakWord`

## OverflowWrap

Represents CSS overflow-wrap property values.

### Usage
```dart
css('p').styles(
  overflowWrap: OverflowWrap.breakWord,
  // or
  overflowWrap: OverflowWrap.anywhere,
  // etc.
);
```

### Available Values
- `normal`
- `breakWord`
- `anywhere`

## Hyphens

Represents CSS hyphens property values.

### Usage
```dart
css('p').styles(
  hyphens: Hyphens.auto,
  // or
  hyphens: Hyphens.manual,
  // etc.
);
```

### Available Values
- `none`
- `manual`
- `auto`

## TextOrientation

Represents CSS text-orientation property values.

### Usage
```dart
css('p').styles(
  textOrientation: TextOrientation.upright,
  // or
  textOrientation: TextOrientation.sideways,
  // etc.
);
```

### Available Values
- `mixed`
- `upright`
- `sideways`
- `sidewaysRight`
- `sidewaysLeft`
- `useGlyphOrientation`

## WritingMode

Represents CSS writing-mode property values.

### Usage
```dart
css('p').styles(
  writingMode: WritingMode.verticalRl,
  // or
  writingMode: WritingMode.horizontalTb,
  // etc.
);
```

### Available Values
- `horizontalTb`
- `verticalRl`
- `verticalLr`
- `sidewaysRl`
- `sidewaysLr`

## TextCombineUpright

Represents CSS text-combine-upright property values.

### Usage
```dart
css('p').styles(
  textCombineUpright: TextCombineUpright.all,
  // or
  textCombineUpright: TextCombineUpright.digits(2),
);
```

### Available Values
- `none`
- `all`
- `digits(int digits)`: Combines a specific number of digits.

## FontKerning

Represents CSS font-kerning property values.

### Usage
```dart
css('p').styles(
  fontKerning: FontKerning.auto,
  // or
  fontKerning: FontKerning.normal,
  // etc.
);
```

### Available Values
- `auto`
- `normal`
- `none`

## FontVariant

Represents CSS font-variant property values.

### Usage
```dart
css('p').styles(
  fontVariant: FontVariant.smallCaps,
  // or
  fontVariant: FontVariant.allSmallCaps,
  // etc.
);
```

### Available Values
- `normal`
- `smallCaps`
- `allSmallCaps`
- `petiteCaps`
- `allPetiteCaps`
- `unicase`
- `titlingCaps`

## FontFeatureSettings

Represents CSS font-feature-settings property values.

### Usage
```dart
css('p').styles(
  fontFeatureSettings: FontFeatureSettings.normal,
  // or
  fontFeatureSettings: FontFeatureSettings.custom('"liga" 1, "kern" 1'),
);
```

### Available Values
- `normal`
- `custom(String settings)`: Sets custom font feature settings.

## FontOpticalSizing

Represents CSS font-optical-sizing property values.

### Usage
```dart
css('p').styles(
  fontOpticalSizing: FontOpticalSizing.auto,
  // or
  fontOpticalSizing: FontOpticalSizing.none,
);
```

### Available Values
- `auto`
- `none`

## FontVariationSettings

Represents CSS font-variation-settings property values.

### Usage
```dart
css('p').styles(
  fontVariationSettings: FontVariationSettings.normal,
  // or
  fontVariationSettings: FontVariationSettings.custom('"wght" 700, "wdth" 100'),
);
```

### Available Values
- `normal`
- `custom(String settings)`: Sets custom font variation settings.

## TextRendering

Represents CSS text-rendering property values.

### Usage
```dart
css('p').styles(
  textRendering: TextRendering.optimizeLegibility,
  // or
  textRendering: TextRendering.optimizeSpeed,
  // etc.
);
```

### Available Values
- `auto`
- `optimizeSpeed`
- `optimizeLegibility`
- `geometricPrecision`

## UserSelect

Represents CSS user-select property values.

### Usage
```dart
css('p').styles(
  userSelect: UserSelect.none,
  // or
  userSelect: UserSelect.text,
  // etc.
);
```

### Available Values
- `auto`
- `text`
- `none`
- `contain`
- `all`

## TouchAction

Represents CSS touch-action property values.

### Usage
```dart
css('div').styles(
  touchAction: TouchAction.panX,
  // or
  touchAction: TouchAction.pinchZoom,
  // etc.
);
```

### Available Values
- `auto`
- `none`
- `panX`
- `panY`
- `panLeft`
- `panRight`
- `panUp`
- `panDown`
- `pinchZoom`
- `manipulation`

## PointerEvents

Represents CSS pointer-events property values.

### Usage
```dart
css('div').styles(
  pointerEvents: PointerEvents.none,
  // or
  pointerEvents: PointerEvents.auto,
  // etc.
);
```

### Available Values
- `auto`
- `none`
- `visiblePainted`
- `visibleFill`
- `visibleStroke`
- `visible`
- `painted`
- `fill`
- `stroke`
- `all`

## Resize

Represents CSS resize property values.

### Usage
```dart
css('textarea').styles(
  resize: Resize.both,
  // or
  resize: Resize.horizontal,
  // etc.
);
```

### Available Values
- `none`
- `both`
- `horizontal`
- `vertical`
- `block`
- `inline`

## Contain

Represents CSS contain property values.

### Usage
```dart
css('div').styles(
  contain: Contain.layout,
  // or
  contain: Contain.size,
  // or
  contain: Contain.custom('layout style'),
);
```

### Available Values
- `none`
- `strict`
- `content`
- `size`
- `layout`
- `style`
- `paint`
- `custom(String value)`: Sets custom containment.

## ContentVisibility

Represents CSS content-visibility property values.

### Usage
```dart
css('div').styles(
  contentVisibility: ContentVisibility.auto,
  // or
  contentVisibility: ContentVisibility.hidden,
  // etc.
);
```

### Available Values
- `visible`
- `auto`
- `hidden`

## WillChange

Represents CSS will-change property values.

### Usage
```dart
css('div').styles(
  willChange: WillChange.scrollPosition,
  // or
  willChange: WillChange.contents,
  // or
  willChange: WillChange.custom('transform, opacity'),
);
```

### Available Values
- `auto`
- `scrollPosition`
- `contents`
- `custom(String properties)`: Sets custom properties that will change.

## BackdropFilter

Represents CSS backdrop-filter property values.

### Usage
```dart
css('div').styles(
  backdropFilter: BackdropFilter.blur('5px'),
  // or
  backdropFilter: BackdropFilter.brightness('150%'),
  // or
  backdropFilter: BackdropFilter.contrast('200%'),
  // or
  backdropFilter: BackdropFilter.grayscale('100%'),
  // or
  backdropFilter: BackdropFilter.hueRotate('90deg'),
  // or
  backdropFilter: BackdropFilter.invert('100%'),
  // or
  backdropFilter: BackdropFilter.opacity('50%'),
  // or
  backdropFilter: BackdropFilter.saturate('200%'),
  // or
  backdropFilter: BackdropFilter.sepia('100%'),
  // or
  backdropFilter: BackdropFilter.multiple([
    BackdropFilter.blur('5px'),
    BackdropFilter.brightness('150%'),
  ]),
  // or
  backdropFilter: BackdropFilter.dropShadow('2px', '2px', '5px', '#000'),
  // or
  backdropFilter: BackdropFilter.url('#filter-id'),
);
```

### Methods
- `blur(String radius)`: Applies a blur backdrop filter.
- `brightness(String amount)`: Adjusts the brightness.
- `contrast(String amount)`: Adjusts the contrast.
- `grayscale(String amount)`: Converts to grayscale.
- `hueRotate(String angle)`: Rotates the hue.
- `invert(String amount)`: Inverts the colors.
- `opacity(String amount)`: Adjusts the opacity.
- `saturate(String amount)`: Adjusts the saturation.
- `sepia(String amount)`: Applies a sepia tone.
- `multiple(List<BackdropFilter> filters)`: Combines multiple backdrop filters.
- `dropShadow(String offsetX, String offsetY, String blurRadius, [String? color])`: Applies a drop shadow.
- `url(String url)`: Applies a backdrop filter from a URL.

## ClipPath

Represents CSS clip-path property values.

### Usage
```dart
css('div').styles(
  clipPath: ClipPath.inset('10px', '20px', '30px', '40px'),
  // or
  clipPath: ClipPath.circle('50px', 'center', 'center'),
  // or
  clipPath: ClipPath.ellipse('50px', '100px', 'center', 'center'),
  // or
  clipPath: ClipPath.polygon('0 0, 100% 0, 100% 100%, 0 100%'),
  // or
  clipPath: ClipPath.path('M10 10 H 90 V 90 H 10 L 10 10'),
  // or
  clipPath: ClipPath.url('#clip-path-id'),
);
```

### Methods
- `inset(String top, String right, String bottom, String left)`: Creates an inset clip path.
- `circle(String radius, String positionX, String positionY)`: Creates a circular clip path.
- `ellipse(String radiusX, String radiusY, String positionX, String positionY)`: Creates an elliptical clip path.
- `polygon(String points)`: Creates a polygonal clip path.
- `path(String pathDefinition)`: Creates a clip path from an SVG path.
- `url(String url)`: Applies a clip path from a URL.

## CssRule

Represents a CSS rule.

### Usage
```dart
// Create a CSS rule
final rule = css('.my-class');

// Add styles to the rule
final styledRule = rule.styles(
  display: Display.flex,
  backgroundColor: '#f0f0f0',
);

// Nest child rules
final nestedRule = rule.nest([
  css('button').styles(
    color: 'blue',
  ),
]);

// Change the selector
final newSelectorRule = rule.withSelector('.new-class');

// Merge with another rule
final mergedRule = rule.merge(otherRule);

// Convert to CSS string
final cssString = rule.toCssString();
```

### Methods
- `styles(...)`: Adds styles to the rule. See individual style classes for available options.
- `nest(List<CssRule> newChildren)`: Adds child rules.
- `withSelector(String newSelector)`: Changes the selector.
- `merge(CssRule other)`: Merges with another rule.
- `toCssString([String parentSelector = ''])`: Converts the rule to a CSS string.

## KeyframesRule

Represents a CSS keyframes rule.

### Usage
```dart
final keyframes = keyframes('fadeIn', {
  '0%': {'opacity': '0'},
  '100%': {'opacity': '1'},
});

final cssString = keyframes.toCssString();
```

### Methods
- `toCssString()`: Converts the keyframes rule to a CSS string.

## css

Main CSS utility function.

### Usage
```dart
// Create a CSS rule
final rule = css('.my-class');

// Create a CSS rule with children
final ruleWithChildren = css('.parent', [
  css('.child').styles(
    color: 'red',
  ),
]);
```

## keyframes

Create keyframes rule.

### Usage
```dart
final keyframes = keyframes('fadeIn', {
  '0%': {'opacity': '0'},
  '100%': {'opacity': '1'},
});
```

## exportToCss

Export all rules to a CSS string.

### Usage
```dart
final styles = [
  css('.my-class').styles(
    display: Display.flex,
  ),
  keyframes('fadeIn', {
    '0%': {'opacity': '0'},
    '100%': {'opacity': '1'},
  }),
];

final cssString = exportToCss(styles);
```