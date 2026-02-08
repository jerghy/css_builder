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
