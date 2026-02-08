import 'layout_properties.dart';
import 'box_model_properties.dart';
import 'text_properties.dart';
import 'background_properties.dart';
import 'visual_effects.dart';
import 'transition_animation.dart';
import 'container_scroll.dart';
import 'interaction_properties.dart';
import 'object_properties.dart';

class CssRule {
  final String selector;
  final Map<String, String> properties;
  final List<CssRule> children;

  CssRule({
    required this.selector,
    required this.properties,
    this.children = const [],
  });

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
    GridTemplateColumns? gridTemplateColumns,
    GridTemplateRows? gridTemplateRows,
    String? gridTemplateAreas,
    String? gridColumn,
    String? gridRow,
    Gap? gap,
    Gap? rowGap,
    Gap? columnGap,
    ObjectFit? objectFit,
    ObjectPosition? objectPosition,
    Transition? transition,
    Animation? animation,
    Filter? filter,
    BackdropFilter? backdropFilter,
    ClipPath? clipPath,
    ContainerType? containerType,
    ContainerName? containerName,
    AspectRatio? aspectRatio,
    ScrollBehavior? scrollBehavior,
    ScrollSnapType? scrollSnapType,
    ScrollSnapAlign? scrollSnapAlign,
    TextTransform? textTransform,
    WordBreak? wordBreak,
    OverflowWrap? overflowWrap,
    Hyphens? hyphens,
    String? lineHeight,
    String? letterSpacing,
    String? wordSpacing,
    TextOrientation? textOrientation,
    WritingMode? writingMode,
    TextCombineUpright? textCombineUpright,
    FontKerning? fontKerning,
    FontVariant? fontVariant,
    FontFeatureSettings? fontFeatureSettings,
    FontOpticalSizing? fontOpticalSizing,
    FontVariationSettings? fontVariationSettings,
    TextRendering? textRendering,
    UserSelect? userSelect,
    TouchAction? touchAction,
    PointerEvents? pointerEvents,
    Resize? resize,
    Contain? contain,
    ContentVisibility? contentVisibility,
    WillChange? willChange,
    Map<String, String>? variables,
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
    
    addClassProperty<GridTemplateColumns>('grid-template-columns', gridTemplateColumns, (g) => g.value);
    addClassProperty<GridTemplateRows>('grid-template-rows', gridTemplateRows, (g) => g.value);
    addProperty('grid-template-areas', gridTemplateAreas);
    addProperty('grid-column', gridColumn);
    addProperty('grid-row', gridRow);
    addClassProperty<Gap>('gap', gap, (g) => g.value);
    addClassProperty<Gap>('row-gap', rowGap, (g) => g.value);
    addClassProperty<Gap>('column-gap', columnGap, (g) => g.value);
    
    addClassProperty<ObjectFit>('object-fit', objectFit, (o) => o.value);
    addClassProperty<ObjectPosition>('object-position', objectPosition, (o) => o.value);
    
    addClassProperty<Transition>('transition', transition, (t) => t.value);
    addClassProperty<Animation>('animation', animation, (a) => a.value);
    
    addClassProperty<Filter>('filter', filter, (f) => f.value);
    addClassProperty<BackdropFilter>('backdrop-filter', backdropFilter, (b) => b.value);
    
    addClassProperty<ClipPath>('clip-path', clipPath, (c) => c.value);
    
    addClassProperty<ContainerType>('container-type', containerType, (c) => c.value);
    addClassProperty<ContainerName>('container-name', containerName, (c) => c.value);
    
    addClassProperty<AspectRatio>('aspect-ratio', aspectRatio, (a) => a.value);
    
    addClassProperty<ScrollBehavior>('scroll-behavior', scrollBehavior, (s) => s.value);
    addClassProperty<ScrollSnapType>('scroll-snap-type', scrollSnapType, (s) => s.value);
    addClassProperty<ScrollSnapAlign>('scroll-snap-align', scrollSnapAlign, (s) => s.value);
    
    addClassProperty<TextTransform>('text-transform', textTransform, (t) => t.value);
    addClassProperty<WordBreak>('word-break', wordBreak, (w) => w.value);
    addClassProperty<OverflowWrap>('overflow-wrap', overflowWrap, (o) => o.value);
    addClassProperty<Hyphens>('hyphens', hyphens, (h) => h.value);
    addProperty('line-height', lineHeight);
    addProperty('letter-spacing', letterSpacing);
    addProperty('word-spacing', wordSpacing);
    
    addClassProperty<TextOrientation>('text-orientation', textOrientation, (t) => t.value);
    addClassProperty<WritingMode>('writing-mode', writingMode, (w) => w.value);
    addClassProperty<TextCombineUpright>('text-combine-upright', textCombineUpright, (t) => t.value);
    addClassProperty<FontKerning>('font-kerning', fontKerning, (f) => f.value);
    addClassProperty<FontVariant>('font-variant', fontVariant, (f) => f.value);
    addClassProperty<FontFeatureSettings>('font-feature-settings', fontFeatureSettings, (f) => f.value);
    addClassProperty<FontOpticalSizing>('font-optical-sizing', fontOpticalSizing, (f) => f.value);
    addClassProperty<FontVariationSettings>('font-variation-settings', fontVariationSettings, (f) => f.value);
    addClassProperty<TextRendering>('text-rendering', textRendering, (t) => t.value);
    
    addClassProperty<UserSelect>('user-select', userSelect, (u) => u.value);
    addClassProperty<TouchAction>('touch-action', touchAction, (t) => t.value);
    addClassProperty<PointerEvents>('pointer-events', pointerEvents, (p) => p.value);
    
    addClassProperty<Resize>('resize', resize, (r) => r.value);
    addClassProperty<Contain>('contain', contain, (c) => c.value);
    addClassProperty<ContentVisibility>('content-visibility', contentVisibility, (c) => c.value);
    addClassProperty<WillChange>('will-change', willChange, (w) => w.value);
    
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
  
  CssRule nest(List<CssRule> newChildren) {
    return CssRule(
      selector: selector,
      properties: properties,
      children: [...children, ...newChildren],
    );
  }
  
  CssRule withSelector(String newSelector) {
    return CssRule(
      selector: newSelector,
      properties: properties,
      children: children,
    );
  }
  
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

CssRule css(String selector, [List<CssRule> children = const []]) {
  return CssRule(selector: selector, properties: {}, children: children);
}

KeyframesRule keyframes(String name, Map<String, Map<String, String>> styles) {
  return KeyframesRule(name: name, keyframeStyles: styles);
}

String exportToCss(List<Object> rules) {
  final buffer = StringBuffer();
  
  for (final rule in rules) {
    if (rule is KeyframesRule) {
      buffer.write(rule.toCssString());
    }
  }
  
  for (final rule in rules) {
    if (rule is CssRule) {
      buffer.write(rule.toCssString());
    }
  }
  
  return buffer.toString();
}
