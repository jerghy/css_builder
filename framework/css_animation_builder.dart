// CSS Animation Builder
// This file contains a function to generate CSS animations based on style transitions

import 'css_builder.dart';

/// Builds a CSS animation string based on transition between two CSS rule sets
/// 
/// Parameters:
/// - beginStyles: Original CSS rules
/// - endStyles: Target CSS rules
/// - timingFunction: CSS timing function (e.g., 'ease', 'cubic-bezier(0.4, 0.0, 0.2, 1)')
/// - duration: Animation duration in seconds
/// - delay: Animation delay in seconds (default: 0)
/// - iterationCount: Number of times the animation should repeat (default: 1)
/// - direction: Animation direction (default: 'normal')
/// - fillMode: Animation fill mode (default: 'forwards')
/// - playState: Animation play state (default: 'running')
String buildCssAnimation(
  List<CssRule> beginStyles, 
  List<CssRule> endStyles, 
  String timingFunction, 
  double duration, {
  double delay = 0,
  String iterationCount = '1',
  String direction = 'normal',
  String fillMode = 'forwards',
  String playState = 'running'
}) {
  // Maps to store CSS rules by selector for easy lookup
  final beginRulesMap = <String, CssRule>{};
  final endRulesMap = <String, CssRule>{};
  
  // Populate begin rules map
  _populateRulesMap(beginStyles, beginRulesMap);
  
  // Populate end rules map
  _populateRulesMap(endStyles, endRulesMap);
  
  // Generate keyframes and animations
  final keyframes = <String>[];
  final animations = <String>[];
  
  // Handle rules that exist in both begin and end styles
  for (var entry in beginRulesMap.entries) {
    final selector = entry.key;
    final beginRule = entry.value;
    
    if (endRulesMap.containsKey(selector)) {
      // Both have this rule - create transition animation
      final endRule = endRulesMap[selector]!;
      final keyframeName = _generateKeyframeName(selector);
      
      final beginStylesStr = _cssDeclarationToString(beginRule);
      final endStylesStr = _cssDeclarationToString(endRule);
      
      keyframes.add('@keyframes ' + keyframeName + ' {\n'
          '    from { ' + beginStylesStr + ' }\n'
          '    to { ' + endStylesStr + ' }\n'
          '}');
      
      animations.add(selector + ' {\n'
          '  animation: ' + keyframeName + ' ' + duration.toString() + 's ' + timingFunction + ' ' + delay.toString() + 's ' + iterationCount + ' ' + direction + ' ' + fillMode + ' ' + playState + ';\n'
          '}');
    } else {
      // Only in begin - fade out animation
      final keyframeName = _generateFadeOutKeyframeName(selector);
      
      keyframes.add('@keyframes ' + keyframeName + ' {\n'
          '  from { opacity: 1; }\n'
          '  to { opacity: 0; }\n'
          '}');
      
      animations.add(selector + ' {\n'
          '  animation: ' + keyframeName + ' ' + (duration / 2).toString() + 's ' + timingFunction + ' ' + delay.toString() + 's ' + fillMode + ' ' + playState + ';\n'
          '}');
    }
  }
  
  // Handle rules that only exist in end styles - fade in animation
  for (var entry in endRulesMap.entries) {
    final selector = entry.key;
    
    if (!beginRulesMap.containsKey(selector)) {
      final keyframeName = _generateFadeInKeyframeName(selector);
      
      keyframes.add('@keyframes ' + keyframeName + ' {\n'
          '  from { opacity: 0; }\n'
          '  to { opacity: 1; }\n'
          '}');
      
      animations.add(selector + ' {\n'
          '  animation: ' + keyframeName + ' ' + (duration / 2).toString() + 's ' + timingFunction + ' ' + (delay + duration / 2).toString() + 's ' + fillMode + ' ' + playState + ';\n'
          '}');
    }
  }
  
  // Combine all keyframes and animations
  final result = keyframes.join('\n\n') + '\n\n' + animations.join('\n');
  return result;
}

/// Builds a CSS animation with timeline support
/// 
/// Parameters:
/// - name: Name of the animation
/// - keyframes: Map of keyframe percentages to CSS properties
/// - selectors: List of CSS selectors to apply the animation to
/// - duration: Animation duration in seconds
/// - timingFunction: CSS timing function (default: 'ease')
/// - delay: Animation delay in seconds (default: 0)
/// - iterationCount: Number of times the animation should repeat (default: 1)
/// - direction: Animation direction (default: 'normal')
/// - fillMode: Animation fill mode (default: 'forwards')
/// - playState: Animation play state (default: 'running')
/// - timeline: Animation timeline (default: 'auto')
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
  // Create keyframes CSS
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
  
  // Create animation CSS for each selector
  final animationBuffer = StringBuffer();
  
  for (final selector in selectors) {
    animationBuffer.writeln(selector + ' {');
    animationBuffer.writeln('  animation: ' + name + ' ' + duration.toString() + 's ' + timingFunction + ' ' + delay.toString() + 's ' + iterationCount + ' ' + direction + ' ' + fillMode + ' ' + playState + ';');
    animationBuffer.writeln('  animation-timeline: ' + timeline + ';');
    animationBuffer.writeln('}');
  }
  
  return keyframeBuffer.toString() + '\n\n' + animationBuffer.toString();
}

/// Builds a CSS animation with view transition support
/// 
/// Parameters:
/// - name: Name of the animation
/// - keyframes: Map of keyframe percentages to CSS properties
/// - selectors: List of CSS selectors to apply the animation to
/// - duration: Animation duration in seconds
/// - timingFunction: CSS timing function (default: 'ease')
/// - delay: Animation delay in seconds (default: 0)
/// - iterationCount: Number of times the animation should repeat (default: 1)
/// - direction: Animation direction (default: 'normal')
/// - fillMode: Animation fill mode (default: 'forwards')
/// - playState: Animation play state (default: 'running')
/// - viewTransitionName: View transition name (default: 'none')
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
  // Create keyframes CSS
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
  
  // Create animation CSS for each selector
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

/// Builds a CSS animation with custom keyframes and modern options
/// 
/// Parameters:
/// - name: Name of the animation
/// - keyframes: Map of keyframe percentages to CSS properties
/// - selectors: List of CSS selectors to apply the animation to
/// - duration: Animation duration in seconds
/// - timingFunction: CSS timing function (default: 'ease')
/// - delay: Animation delay in seconds (default: 0)
/// - iterationCount: Number of times the animation should repeat (default: 1)
/// - direction: Animation direction (default: 'normal')
/// - fillMode: Animation fill mode (default: 'forwards')
/// - playState: Animation play state (default: 'running')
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
  // Create keyframes CSS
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
  
  // Create animation CSS for each selector
  final animationBuffer = StringBuffer();
  
  for (final selector in selectors) {
    animationBuffer.writeln(selector + ' {');
    animationBuffer.writeln('  animation: ' + name + ' ' + duration.toString() + 's ' + timingFunction + ' ' + delay.toString() + 's ' + iterationCount + ' ' + direction + ' ' + fillMode + ' ' + playState + ';');
    animationBuffer.writeln('}');
  }
  
  return keyframeBuffer.toString() + '\n\n' + animationBuffer.toString();
}

/// Builds a staggered animation for multiple elements
/// 
/// Parameters:
/// - name: Name of the animation
/// - keyframes: Map of keyframe percentages to CSS properties
/// - selectors: List of CSS selectors to apply the animation to
/// - duration: Animation duration in seconds
/// - staggerDelay: Delay between each element's animation start
/// - timingFunction: CSS timing function (default: 'ease')
String buildStaggeredAnimation(
  String name,
  Map<String, Map<String, String>> keyframes,
  List<String> selectors,
  double duration,
  double staggerDelay, {
  String timingFunction = 'ease'
}) {
  // Create keyframes CSS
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
  
  // Create animation CSS for each selector with staggered delays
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

/// Builds a CSS animation with spring-like physics
/// 
/// Parameters:
/// - name: Name of the animation
/// - keyframes: Map of keyframe percentages to CSS properties
/// - selectors: List of CSS selectors to apply the animation to
/// - duration: Animation duration in seconds
/// - delay: Animation delay in seconds (default: 0)
String buildSpringAnimation(
  String name,
  Map<String, Map<String, String>> keyframes,
  List<String> selectors,
  double duration, {
  double delay = 0
}) {
  // Create keyframes CSS with spring-like easing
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
  
  // Create animation CSS for each selector with spring timing function
  final animationBuffer = StringBuffer();
  
  for (final selector in selectors) {
    animationBuffer.writeln(selector + ' {');
    animationBuffer.writeln('  animation: ' + name + ' ' + duration.toString() + 's cubic-bezier(0.68, -0.55, 0.265, 1.55) ' + delay.toString() + 's;');
    animationBuffer.writeln('}');
  }
  
  return keyframeBuffer.toString() + '\n\n' + animationBuffer.toString();
}

/// Builds a CSS animation with custom keyframes
/// 
/// Parameters:
/// - name: Name of the animation
/// - keyframes: Map of keyframe percentages to CSS properties
/// - selectors: List of CSS selectors to apply the animation to
/// - duration: Animation duration in seconds
/// - timingFunction: CSS timing function (default: 'ease')
/// - delay: Animation delay in seconds (default: 0)
/// - iterationCount: Number of times the animation should repeat (default: 1)
/// - direction: Animation direction (default: 'normal')
/// - fillMode: Animation fill mode (default: 'forwards')
/// - playState: Animation play state (default: 'running')
String buildKeyframeAnimation(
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
  // Create keyframes CSS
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
  
  // Create animation CSS for each selector
  final animationBuffer = StringBuffer();
  
  for (final selector in selectors) {
    animationBuffer.writeln(selector + ' {');
    animationBuffer.writeln('  animation: ' + name + ' ' + duration.toString() + 's ' + timingFunction + ' ' + delay.toString() + 's ' + iterationCount + ' ' + direction + ' ' + fillMode + ' ' + playState + ';');
    animationBuffer.writeln('}');
  }
  
  return keyframeBuffer.toString() + '\n\n' + animationBuffer.toString();
}

/// Builds a CSS animation string with custom keyframes
/// 
/// Parameters:
/// - keyframeName: Name of the keyframe animation
/// - keyframeStyles: Map of keyframe percentages to styles
/// - selectors: List of CSS selectors to apply the animation to
/// - duration: Animation duration in seconds
/// - timingFunction: CSS timing function (e.g., 'ease', 'cubic-bezier(0.4, 0.0, 0.2, 1)')
/// - delay: Animation delay in seconds (default: 0)
/// - iterationCount: Number of times the animation should repeat (default: 1)
/// - direction: Animation direction (default: 'normal')
/// - fillMode: Animation fill mode (default: 'forwards')
String buildCustomKeyframeAnimation(
  String keyframeName,
  Map<String, Map<String, String>> keyframeStyles,
  List<String> selectors,
  double duration, {
  String timingFunction = 'ease',
  double delay = 0,
  String iterationCount = '1',
  String direction = 'normal',
  String fillMode = 'forwards'
}) {
  // Create keyframe rule
  final keyframeRule = KeyframesRule(name: keyframeName, keyframeStyles: keyframeStyles);
  
  // Create animation rules for each selector
  final animationRules = <String>[];
  for (final selector in selectors) {
    animationRules.add(selector + ' {\n'
        '  animation: ' + keyframeName + ' ' + duration.toString() + 's ' + timingFunction + ' ' + delay.toString() + 's ' + iterationCount + ' ' + direction + ' ' + fillMode + ';\n'
        '}');
  }
  
  // Combine keyframe and animation rules
  final result = keyframeRule.toCssString() + '\n' + animationRules.join('\n');
  return result;
}

/// Builds a CSS animation with 3D transform support
/// 
/// Parameters:
/// - name: Name of the animation
/// - keyframes: Map of keyframe percentages to CSS properties
/// - selectors: List of CSS selectors to apply the animation to
/// - duration: Animation duration in seconds
/// - timingFunction: CSS timing function (default: 'ease')
/// - delay: Animation delay in seconds (default: 0)
/// - iterationCount: Number of times the animation should repeat (default: 1)
/// - direction: Animation direction (default: 'normal')
/// - fillMode: Animation fill mode (default: 'forwards')
/// - playState: Animation play state (default: 'running')
/// - preserve3d: Whether to preserve 3D transformations (default: false)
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
  // Create keyframes CSS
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
  
  // Create animation CSS for each selector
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

/// Builds a CSS animation with physics-based easing
/// 
/// Parameters:
/// - name: Name of the animation
/// - keyframes: Map of keyframe percentages to CSS properties
/// - selectors: List of CSS selectors to apply the animation to
/// - duration: Animation duration in seconds
/// - physicsType: Type of physics-based easing ('bounce', 'elastic', 'overshoot')
/// - delay: Animation delay in seconds (default: 0)
String buildPhysicsBasedAnimation(
  String name,
  Map<String, Map<String, String>> keyframes,
  List<String> selectors,
  double duration, {
  String physicsType = 'bounce',
  double delay = 0
}) {
  // Define physics-based timing functions
  final physicsFunctions = {
    'bounce': 'cubic-bezier(0.68, -0.55, 0.265, 1.55)',
    'elastic': 'cubic-bezier(0.65, 0, 0.35, 1)',
    'overshoot': 'cubic-bezier(0.5, -0.5, 0.5, 1.5)'
  };
  
  final timingFunction = physicsFunctions[physicsType] ?? 'ease';
  
  // Create keyframes CSS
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
  
  // Create animation CSS for each selector
  final animationBuffer = StringBuffer();
  
  for (final selector in selectors) {
    animationBuffer.writeln(selector + ' {');
    animationBuffer.writeln('  animation: ' + name + ' ' + duration.toString() + 's ' + timingFunction + ' ' + delay.toString() + 's;');
    animationBuffer.writeln('}');
  }
  
  return keyframeBuffer.toString() + '\n\n' + animationBuffer.toString();
}

/// Builds a CSS animation with custom easing function
/// 
/// Parameters:
/// - name: Name of the animation
/// - keyframes: Map of keyframe percentages to CSS properties
/// - selectors: List of CSS selectors to apply the animation to
/// - duration: Animation duration in seconds
/// - easing: Custom cubic-bezier easing function (e.g., 'cubic-bezier(0.4, 0.0, 0.2, 1)')
/// - delay: Animation delay in seconds (default: 0)
/// - iterationCount: Number of times the animation should repeat (default: 1)
/// - direction: Animation direction (default: 'normal')
/// - fillMode: Animation fill mode (default: 'forwards')
/// - playState: Animation play state (default: 'running')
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
  // Create keyframes CSS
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
  
  // Create animation CSS for each selector
  final animationBuffer = StringBuffer();
  
  for (final selector in selectors) {
    animationBuffer.writeln(selector + ' {');
    animationBuffer.writeln('  animation: ' + name + ' ' + duration.toString() + 's ' + easing + ' ' + delay.toString() + 's ' + iterationCount + ' ' + direction + ' ' + fillMode + ' ' + playState + ';');
    animationBuffer.writeln('}');
  }
  
  return keyframeBuffer.toString() + '\n\n' + animationBuffer.toString();
}

/// Builds a CSS animation with scroll-driven animations support
/// 
/// Parameters:
/// - name: Name of the animation
/// - keyframes: Map of keyframe percentages to CSS properties
/// - selectors: List of CSS selectors to apply the animation to
/// - timeline: Animation timeline (e.g., 'scroll(root)', 'scroll(inline)')
/// - timeRange: Time range for the animation (e.g., '0 1000ms')
String buildScrollDrivenAnimation(
  String name,
  Map<String, Map<String, String>> keyframes,
  List<String> selectors, {
  String timeline = 'scroll(root)',
  String timeRange = '0 1000ms'
}) {
  // Create keyframes CSS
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
  
  // Create animation CSS for each selector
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

/// Populates a map with CSS rules from a list of rules
void _populateRulesMap(List<CssRule> rules, Map<String, CssRule> rulesMap, [String parentSelector = '']) {
  for (var rule in rules) {
    final resolvedSelector = _resolveSelector(parentSelector, rule.selector);
    
    // Add the rule to the map
    rulesMap[resolvedSelector] = rule;
    
    // Process children recursively
    if (rule.children.isNotEmpty) {
      _populateRulesMap(rule.children, rulesMap, resolvedSelector);
    }
  }
}

/// Resolves a selector based on parent selector
String _resolveSelector(String parent, String selector) {
  if (selector.startsWith('&')) {
    return selector.replaceAll('&', parent);
  } else if (parent.isEmpty) {
    return selector;
  } else {
    return parent + ' ' + selector;
  }
}

/// Generates a keyframe name from a CSS selector
String _generateKeyframeName(String selector) {
  // Remove special characters and replace spaces with dashes
  final cleanSelector = selector
      .replaceAll('.', '')
      .replaceAll('#', '')
      .replaceAll(' ', '-')
      .replaceAll('>', '-')
      .replaceAll('+', '-')
      .replaceAll('~', '-')
      .replaceAll('&', '');
  
  return cleanSelector + '-animation';
}

/// Generates a fade in keyframe name from a CSS selector
String _generateFadeInKeyframeName(String selector) {
  return 'fadeIn';
}

/// Generates a fade out keyframe name from a CSS selector
String _generateFadeOutKeyframeName(String selector) {
  return 'fadeOut';
}

/// Converts a CSS declaration to a string representation
String _cssDeclarationToString(CssRule rule) {
  final declarations = <String>[];
  
  rule.properties.forEach((key, value) {
    declarations.add(key + ': ' + value);
  });
  
  return declarations.join('; ');
}