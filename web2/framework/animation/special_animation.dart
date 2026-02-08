String buildStaggeredAnimation(
  String name,
  Map<String, Map<String, String>> keyframes,
  List<String> selectors,
  double duration,
  double staggerDelay, {
  String timingFunction = 'ease'
}) {
  final keyframeBuffer = StringBuffer();
  keyframeBuffer.writeln('@keyframes ' + name + ' {');
  
  keyframes.forEach((percentage, styles) {
    keyframeBuffer.writeln('  ' + percentage + ' {');
    styles.forEach((property, value) {
      keyframeBuffer.writeln('    ' + property + ': ' + value + ';');
    });
    keyframeBuffer.writeln('  }');
  });
  
  keyframeBuffer.writeln('}');
  
  final animationBuffer = StringBuffer();
  
  for (int i = 0; i < selectors.length; i++) {
    final selector = selectors[i];
    final delay = i * staggerDelay;
    animationBuffer.writeln(selector + ' {');
    animationBuffer.writeln('  animation: ' + name + ' ' + duration.toString() + 's ' + timingFunction + ' ' + delay.toString() + 's;');
    animationBuffer.writeln('}');
  }
  
  return keyframeBuffer.toString() + '\n\n' + animationBuffer.toString();
}

String buildSpringAnimation(
  String name,
  Map<String, Map<String, String>> keyframes,
  List<String> selectors,
  double duration, {
  double delay = 0
}) {
  final keyframeBuffer = StringBuffer();
  keyframeBuffer.writeln('@keyframes ' + name + ' {');
  
  keyframes.forEach((percentage, styles) {
    keyframeBuffer.writeln('  ' + percentage + ' {');
    styles.forEach((property, value) {
      keyframeBuffer.writeln('    ' + property + ': ' + value + ';');
    });
    keyframeBuffer.writeln('  }');
  });
  
  keyframeBuffer.writeln('}');
  
  final animationBuffer = StringBuffer();
  
  for (final selector in selectors) {
    animationBuffer.writeln(selector + ' {');
    animationBuffer.writeln('  animation: ' + name + ' ' + duration.toString() + 's cubic-bezier(0.68, -0.55, 0.265, 1.55) ' + delay.toString() + 's;');
    animationBuffer.writeln('}');
  }
  
  return keyframeBuffer.toString() + '\n\n' + animationBuffer.toString();
}

String build3DAnimation(
  String name,
  Map<String, Map<String, String>> keyframes,
  List<String> selectors,
  double duration, {
  String timingFunction = 'ease',
  double delay = 0,
  String iterationCount = '1',
  String direction = 'normal',
  String fillMode = 'forwards',
  String playState = 'running',
  bool preserve3d = false
}) {
  final keyframeBuffer = StringBuffer();
  keyframeBuffer.writeln('@keyframes ' + name + ' {');
  
  keyframes.forEach((percentage, styles) {
    keyframeBuffer.writeln('  ' + percentage + ' {');
    styles.forEach((property, value) {
      keyframeBuffer.writeln('    ' + property + ': ' + value + ';');
    });
    keyframeBuffer.writeln('  }');
  });
  
  keyframeBuffer.writeln('}');
  
  final animationBuffer = StringBuffer();
  
  for (final selector in selectors) {
    animationBuffer.writeln(selector + ' {');
    if (preserve3d) {
      animationBuffer.writeln('  transform-style: preserve-3d;');
    }
    animationBuffer.writeln('  animation: ' + name + ' ' + duration.toString() + 's ' + timingFunction + ' ' + delay.toString() + 's ' + iterationCount + ' ' + direction + ' ' + fillMode + ' ' + playState + ';');
    animationBuffer.writeln('}');
  }
  
  return keyframeBuffer.toString() + '\n\n' + animationBuffer.toString();
}

String buildPhysicsBasedAnimation(
  String name,
  Map<String, Map<String, String>> keyframes,
  List<String> selectors,
  double duration, {
  String physicsType = 'bounce',
  double delay = 0
}) {
  final physicsFunctions = {
    'bounce': 'cubic-bezier(0.68, -0.55, 0.265, 1.55)',
    'elastic': 'cubic-bezier(0.65, 0, 0.35, 1)',
    'overshoot': 'cubic-bezier(0.5, -0.5, 0.5, 1.5)'
  };
  
  final timingFunction = physicsFunctions[physicsType] ?? 'ease';
  
  final keyframeBuffer = StringBuffer();
  keyframeBuffer.writeln('@keyframes ' + name + ' {');
  
  keyframes.forEach((percentage, styles) {
    keyframeBuffer.writeln('  ' + percentage + ' {');
    styles.forEach((property, value) {
      keyframeBuffer.writeln('    ' + property + ': ' + value + ';');
    });
    keyframeBuffer.writeln('  }');
  });
  
  keyframeBuffer.writeln('}');
  
  final animationBuffer = StringBuffer();
  
  for (final selector in selectors) {
    animationBuffer.writeln(selector + ' {');
    animationBuffer.writeln('  animation: ' + name + ' ' + duration.toString() + 's ' + timingFunction + ' ' + delay.toString() + 's;');
    animationBuffer.writeln('}');
  }
  
  return keyframeBuffer.toString() + '\n\n' + animationBuffer.toString();
}

String buildCustomEasingAnimation(
  String name,
  Map<String, Map<String, String>> keyframes,
  List<String> selectors,
  double duration, {
  String easing = 'ease',
  double delay = 0,
  String iterationCount = '1',
  String direction = 'normal',
  String fillMode = 'forwards',
  String playState = 'running'
}) {
  final keyframeBuffer = StringBuffer();
  keyframeBuffer.writeln('@keyframes ' + name + ' {');
  
  keyframes.forEach((percentage, styles) {
    keyframeBuffer.writeln('  ' + percentage + ' {');
    styles.forEach((property, value) {
      keyframeBuffer.writeln('    ' + property + ': ' + value + ';');
    });
    keyframeBuffer.writeln('  }');
  });
  
  keyframeBuffer.writeln('}');
  
  final animationBuffer = StringBuffer();
  
  for (final selector in selectors) {
    animationBuffer.writeln(selector + ' {');
    animationBuffer.writeln('  animation: ' + name + ' ' + duration.toString() + 's ' + easing + ' ' + delay.toString() + 's ' + iterationCount + ' ' + direction + ' ' + fillMode + ' ' + playState + ';');
    animationBuffer.writeln('}');
  }
  
  return keyframeBuffer.toString() + '\n\n' + animationBuffer.toString();
}
