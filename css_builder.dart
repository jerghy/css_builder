/// A simple CSS builder that mimics Jaspr's CSS functionality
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
  static const none = Display._('none');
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
    String? transform,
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
    addProperty('transform', transform);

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