class TextAlign {
  final String value;
  
  const TextAlign._(this.value);
  
  static const center = TextAlign._('center');
  static const left = TextAlign._('left');
  static const right = TextAlign._('right');
  static const justify = TextAlign._('justify');
}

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

class FontStyle {
  final String value;
  
  const FontStyle._(this.value);
  
  static const normal = FontStyle._('normal');
  static const italic = FontStyle._('italic');
  static const oblique = FontStyle._('oblique');
}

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

class TextTransform {
  final String value;
  
  const TextTransform._(this.value);
  
  static const none = TextTransform._('none');
  static const capitalize = TextTransform._('capitalize');
  static const uppercase = TextTransform._('uppercase');
  static const lowercase = TextTransform._('lowercase');
  static const fullWidth = TextTransform._('full-width');
}

class WordBreak {
  final String value;
  
  const WordBreak._(this.value);
  
  static const normal = WordBreak._('normal');
  static const breakAll = WordBreak._('break-all');
  static const keepAll = WordBreak._('keep-all');
  static const breakWord = WordBreak._('break-word');
}

class OverflowWrap {
  final String value;
  
  const OverflowWrap._(this.value);
  
  static const normal = OverflowWrap._('normal');
  static const breakWord = OverflowWrap._('break-word');
  static const anywhere = OverflowWrap._('anywhere');
}

class Hyphens {
  final String value;
  
  const Hyphens._(this.value);
  
  static const none = Hyphens._('none');
  static const manual = Hyphens._('manual');
  static const auto = Hyphens._('auto');
}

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

class WritingMode {
  final String value;
  
  const WritingMode._(this.value);
  
  static const horizontalTb = WritingMode._('horizontal-tb');
  static const verticalRl = WritingMode._('vertical-rl');
  static const verticalLr = WritingMode._('vertical-lr');
  static const sidewaysRl = WritingMode._('sideways-rl');
  static const sidewaysLr = WritingMode._('sideways-lr');
}

class TextCombineUpright {
  final String value;
  
  const TextCombineUpright._(this.value);
  
  static const none = TextCombineUpright._('none');
  static const all = TextCombineUpright._('all');
  static TextCombineUpright digits(int digits) => TextCombineUpright._('digits $digits');
}

class FontKerning {
  final String value;
  
  const FontKerning._(this.value);
  
  static const auto = FontKerning._('auto');
  static const normal = FontKerning._('normal');
  static const none = FontKerning._('none');
}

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

class FontFeatureSettings {
  final String value;
  
  const FontFeatureSettings._(this.value);
  
  static const normal = FontFeatureSettings._('normal');
  static FontFeatureSettings custom(String settings) => FontFeatureSettings._(settings);
}

class FontOpticalSizing {
  final String value;
  
  const FontOpticalSizing._(this.value);
  
  static const auto = FontOpticalSizing._('auto');
  static const none = FontOpticalSizing._('none');
}

class FontVariationSettings {
  final String value;
  
  const FontVariationSettings._(this.value);
  
  static const normal = FontVariationSettings._('normal');
  static FontVariationSettings custom(String settings) => FontVariationSettings._(settings);
}

class TextRendering {
  final String value;
  
  const TextRendering._(this.value);
  
  static const auto = TextRendering._('auto');
  static const optimizeSpeed = TextRendering._('optimizeSpeed');
  static const optimizeLegibility = TextRendering._('optimizeLegibility');
  static const geometricPrecision = TextRendering._('geometricPrecision');
}
