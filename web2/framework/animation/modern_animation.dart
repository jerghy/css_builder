String buildTimelineAnimation(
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
  String timeline = 'auto'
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
    animationBuffer.writeln('  animation: ' + name + ' ' + duration.toString() + 's ' + timingFunction + ' ' + delay.toString() + 's ' + iterationCount + ' ' + direction + ' ' + fillMode + ' ' + playState + ';');
    animationBuffer.writeln('  animation-timeline: ' + timeline + ';');
    animationBuffer.writeln('}');
  }
  
  return keyframeBuffer.toString() + '\n\n' + animationBuffer.toString();
}

String buildViewTransitionAnimation(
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
  String viewTransitionName = 'none'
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
    animationBuffer.writeln('  animation: ' + name + ' ' + duration.toString() + 's ' + timingFunction + ' ' + delay.toString() + 's ' + iterationCount + ' ' + direction + ' ' + fillMode + ' ' + playState + ';');
    if (viewTransitionName != 'none') {
      animationBuffer.writeln('  view-transition-name: ' + viewTransitionName + ';');
    }
    animationBuffer.writeln('}');
  }
  
  return keyframeBuffer.toString() + '\n\n' + animationBuffer.toString();
}

String buildModernKeyframeAnimation(
  String name,
  Map<String, Map<String, String>> keyframes,
  List<String> selectors,
  double duration, {
  String timingFunction = 'ease',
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
    animationBuffer.writeln('  animation: ' + name + ' ' + duration.toString() + 's ' + timingFunction + ' ' + delay.toString() + 's ' + iterationCount + ' ' + direction + ' ' + fillMode + ' ' + playState + ';');
    animationBuffer.writeln('}');
  }
  
  return keyframeBuffer.toString() + '\n\n' + animationBuffer.toString();
}

String buildScrollDrivenAnimation(
  String name,
  Map<String, Map<String, String>> keyframes,
  List<String> selectors, {
  String timeline = 'scroll(root)',
  String timeRange = '0 1000ms'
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
    animationBuffer.writeln('  animation: ' + name + ' linear;');
    animationBuffer.writeln('  animation-timeline: ' + timeline + ';');
    animationBuffer.writeln('  animation-time-range: ' + timeRange + ';');
    animationBuffer.writeln('}');
  }
  
  return keyframeBuffer.toString() + '\n\n' + animationBuffer.toString();
}
