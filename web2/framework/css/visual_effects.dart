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

class Opacity {
  final String value;
  
  const Opacity._(this.value);
  
  static Opacity fromDouble(double opacity) {
    return Opacity._('$opacity');
  }
}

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
  
  static Filter url(String url) {
    return Filter._('url($url)');
  }
  
  static Filter saturateHueRotate(String saturateAmount, String hueRotateAngle) {
    return Filter._('saturate($saturateAmount) hue-rotate($hueRotateAngle)');
  }
}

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
  
  static BackdropFilter dropShadow(String offsetX, String offsetY, String blurRadius, [String? color]) {
    return BackdropFilter._('drop-shadow($offsetX $offsetY $blurRadius${color != null ? ' $color' : ''})');
  }
  
  static BackdropFilter url(String url) {
    return BackdropFilter._('url($url)');
  }
}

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
  
  static ClipPath path(String pathDefinition) {
    return ClipPath._('path("$pathDefinition")');
  }
  
  static ClipPath url(String url) {
    return ClipPath._('url($url)');
  }
}
