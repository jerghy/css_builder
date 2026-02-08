import '../css/css_core.dart';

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
  final beginRulesMap = <String, CssRule>{};
  final endRulesMap = <String, CssRule>{};
  
  _populateRulesMap(beginStyles, beginRulesMap);
  _populateRulesMap(endStyles, endRulesMap);
  
  final keyframes = <String>[];
  final animations = <String>[];
  
  for (var entry in beginRulesMap.entries) {
    final selector = entry.key;
    final beginRule = entry.value;
    
    if (endRulesMap.containsKey(selector)) {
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
  
  final result = keyframes.join('\n\n') + '\n\n' + animations.join('\n');
  return result;
}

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
  final keyframeRule = KeyframesRule(name: keyframeName, keyframeStyles: keyframeStyles);
  
  final animationRules = <String>[];
  for (final selector in selectors) {
    animationRules.add(selector + ' {\n'
        '  animation: ' + keyframeName + ' ' + duration.toString() + 's ' + timingFunction + ' ' + delay.toString() + 's ' + iterationCount + ' ' + direction + ' ' + fillMode + ';\n'
        '}');
  }
  
  final result = keyframeRule.toCssString() + '\n' + animationRules.join('\n');
  return result;
}

void _populateRulesMap(List<CssRule> rules, Map<String, CssRule> rulesMap, [String parentSelector = '']) {
  for (var rule in rules) {
    final resolvedSelector = _resolveSelector(parentSelector, rule.selector);
    
    rulesMap[resolvedSelector] = rule;
    
    if (rule.children.isNotEmpty) {
      _populateRulesMap(rule.children, rulesMap, resolvedSelector);
    }
  }
}

String _resolveSelector(String parent, String selector) {
  if (selector.startsWith('&')) {
    return selector.replaceAll('&', parent);
  } else if (parent.isEmpty) {
    return selector;
  } else {
    return parent + ' ' + selector;
  }
}

String _generateKeyframeName(String selector) {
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

String _generateFadeInKeyframeName(String selector) {
  return 'fadeIn';
}

String _generateFadeOutKeyframeName(String selector) {
  return 'fadeOut';
}

String _cssDeclarationToString(CssRule rule) {
  final declarations = <String>[];
  
  rule.properties.forEach((key, value) {
    declarations.add(key + ': ' + value);
  });
  
  return declarations.join('; ');
}
