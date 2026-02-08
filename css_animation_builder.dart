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
String buildCssAnimation(List<CssRule> beginStyles, List<CssRule> endStyles, 
    String timingFunction, double duration) {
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
      
      keyframes.add('@keyframes $keyframeName {\n'
          '    from { $beginStylesStr }\n'
          '    to { $endStylesStr }\n'
          '}');
      
      animations.add('$selector {\n'
          '  animation: $keyframeName ${duration}s $timingFunction forwards;\n'
          '}');
    } else {
      // Only in begin - fade out animation
      final keyframeName = _generateFadeOutKeyframeName(selector);
      
      keyframes.add('@keyframes $keyframeName {\n'
          '  from { opacity: 1; }\n'
          '  to { opacity: 0; }\n'
          '}');
      
      animations.add('$selector {\n'
          '  animation: $keyframeName ${duration / 2}s $timingFunction forwards;\n'
          '}');
    }
  }
  
  // Handle rules that only exist in end styles - fade in animation
  for (var entry in endRulesMap.entries) {
    final selector = entry.key;
    
    if (!beginRulesMap.containsKey(selector)) {
      final keyframeName = _generateFadeInKeyframeName(selector);
      
      keyframes.add('@keyframes $keyframeName {\n'
          '  from { opacity: 0; }\n'
          '  to { opacity: 1; }\n'
          '}');
      
      animations.add('$selector {\n'
          '  animation: $keyframeName ${duration / 2}s $timingFunction ${duration / 2}s forwards;\n'
          '}');
    }
  }
  
  // Combine all keyframes and animations
  final result = keyframes.join('\n\n') + '\n\n' + animations.join('\n');
  return result;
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
    return '$parent $selector';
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
  
  return '$cleanSelector-animation';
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
    declarations.add('$key: $value');
  });
  
  return declarations.join('; ');
}