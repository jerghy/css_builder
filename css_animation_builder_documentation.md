# CSS Animation Builder 文档

## 简介

`css_animation_builder.dart` 文件提供了一套用于生成 CSS 动画的函数。这些函数可以创建从简单到复杂的各种动画效果，包括基于样式过渡的动画、关键帧动画、时间线动画、视图过渡动画等。

## 函数详解

### 1. `buildCssAnimation`

根据两个 CSS 规则集之间的过渡生成 CSS 动画字符串。

#### 参数
- `beginStyles`: 原始 CSS 规则列表
- `endStyles`: 目标 CSS 规则列表
- `timingFunction`: CSS 时间函数 (例如 'ease', 'cubic-bezier(0.4, 0.0, 0.2, 1)')
- `duration`: 动画持续时间（秒）
- `delay`: 动画延迟（秒，默认值: 0）
- `iterationCount`: 动画重复次数（默认值: '1'）
- `direction`: 动画方向（默认值: 'normal'）
- `fillMode`: 动画填充模式（默认值: 'forwards'）
- `playState`: 动画播放状态（默认值: 'running'）

#### 使用示例
```dart
final beginStyles = [
  CssRule(selector: '.box', properties: {'width': '100px', 'height': '100px', 'background-color': 'red'})
];

final endStyles = [
  CssRule(selector: '.box', properties: {'width': '200px', 'height': '200px', 'background-color': 'blue'})
];

final animation = buildCssAnimation(
  beginStyles,
  endStyles,
  'ease-in-out',
  2.0,
  delay: 0.5,
  iterationCount: 'infinite',
  direction: 'alternate'
);
```

### 2. `buildTimelineAnimation`

构建支持时间线的 CSS 动画。

#### 参数
- `name`: 动画名称
- `keyframes`: 关键帧百分比到 CSS 属性的映射
- `selectors`: 应用动画的 CSS 选择器列表
- `duration`: 动画持续时间（秒）
- `timingFunction`: CSS 时间函数（默认值: 'ease'）
- `delay`: 动画延迟（秒，默认值: 0）
- `iterationCount`: 动画重复次数（默认值: '1'）
- `direction`: 动画方向（默认值: 'normal'）
- `fillMode`: 动画填充模式（默认值: 'forwards'）
- `playState`: 动画播放状态（默认值: 'running'）
- `timeline`: 动画时间线（默认值: 'auto'）

#### 使用示例
```dart
final keyframes = {
  '0%': {'transform': 'translateX(0)'},
  '100%': {'transform': 'translateX(100px)'}
};

final animation = buildTimelineAnimation(
  'slide',
  keyframes,
  ['.box'],
  1.0,
  timeline: 'scroll(root)'
);
```

### 3. `buildViewTransitionAnimation`

构建支持视图过渡的 CSS 动画。

#### 参数
- `name`: 动画名称
- `keyframes`: 关键帧百分比到 CSS 属性的映射
- `selectors`: 应用动画的 CSS 选择器列表
- `duration`: 动画持续时间（秒）
- `timingFunction`: CSS 时间函数（默认值: 'ease'）
- `delay`: 动画延迟（秒，默认值: 0）
- `iterationCount`: 动画重复次数（默认值: '1'）
- `direction`: 动画方向（默认值: 'normal'）
- `fillMode`: 动画填充模式（默认值: 'forwards'）
- `playState`: 动画播放状态（默认值: 'running'）
- `viewTransitionName`: 视图过渡名称（默认值: 'none'）

#### 使用示例
```dart
final keyframes = {
  '0%': {'opacity': '0'},
  '100%': {'opacity': '1'}
};

final animation = buildViewTransitionAnimation(
  'fade',
  keyframes,
  ['.content'],
  0.5,
  viewTransitionName: 'content-transition'
);
```

### 4. `buildModernKeyframeAnimation`

构建具有现代选项的 CSS 关键帧动画。

#### 参数
- `name`: 动画名称
- `keyframes`: 关键帧百分比到 CSS 属性的映射
- `selectors`: 应用动画的 CSS 选择器列表
- `duration`: 动画持续时间（秒）
- `timingFunction`: CSS 时间函数（默认值: 'ease'）
- `delay`: 动画延迟（秒，默认值: 0）
- `iterationCount`: 动画重复次数（默认值: '1'）
- `direction`: 动画方向（默认值: 'normal'）
- `fillMode`: 动画填充模式（默认值: 'forwards'）
- `playState`: 动画播放状态（默认值: 'running'）

#### 使用示例
```dart
final keyframes = {
  '0%': {'transform': 'scale(1)'},
  '50%': {'transform': 'scale(1.2)'},
  '100%': {'transform': 'scale(1)'}
};

final animation = buildModernKeyframeAnimation(
  'pulse',
  keyframes,
  ['.button'],
  1.0,
  timingFunction: 'ease-in-out'
);
```

### 5. `buildStaggeredAnimation`

为多个元素构建交错动画。

#### 参数
- `name`: 动画名称
- `keyframes`: 关键帧百分比到 CSS 属性的映射
- `selectors`: 应用动画的 CSS 选择器列表
- `duration`: 动画持续时间（秒）
- `staggerDelay`: 每个元素动画开始之间的延迟
- `timingFunction`: CSS 时间函数（默认值: 'ease'）

#### 使用示例
```dart
final keyframes = {
  '0%': {'opacity': '0', 'transform': 'translateY(20px)'},
  '100%': {'opacity': '1', 'transform': 'translateY(0)'}
};

final animation = buildStaggeredAnimation(
  'fadeInUp',
  keyframes,
  ['.item:nth-child(1)', '.item:nth-child(2)', '.item:nth-child(3)'],
  0.5,
  0.1
);
```

### 6. `buildSpringAnimation`

构建具有弹簧物理效果的 CSS 动画。

#### 参数
- `name`: 动画名称
- `keyframes`: 关键帧百分比到 CSS 属性的映射
- `selectors`: 应用动画的 CSS 选择器列表
- `duration`: 动画持续时间（秒）
- `delay`: 动画延迟（秒，默认值: 0）

#### 使用示例
```dart
final keyframes = {
  '0%': {'transform': 'scale(0)'},
  '100%': {'transform': 'scale(1)'}
};

final animation = buildSpringAnimation(
  'springIn',
  keyframes,
  ['.modal'],
  0.8,
  delay: 0.2
);
```

### 7. `buildKeyframeAnimation`

构建具有自定义关键帧的 CSS 动画。

#### 参数
- `name`: 动画名称
- `keyframes`: 关键帧百分比到 CSS 属性的映射
- `selectors`: 应用动画的 CSS 选择器列表
- `duration`: 动画持续时间（秒）
- `timingFunction`: CSS 时间函数（默认值: 'ease'）
- `delay`: 动画延迟（秒，默认值: 0）
- `iterationCount`: 动画重复次数（默认值: '1'）
- `direction`: 动画方向（默认值: 'normal'）
- `fillMode`: 动画填充模式（默认值: 'forwards'）
- `playState`: 动画播放状态（默认值: 'running'）

#### 使用示例
```dart
final keyframes = {
  '0%': {'background-position': '0% 50%'},
  '50%': {'background-position': '100% 50%'},
  '100%': {'background-position': '0% 50%'}
};

final animation = buildKeyframeAnimation(
  'gradientShift',
  keyframes,
  ['.hero'],
  3.0,
  timingFunction: 'linear',
  iterationCount: 'infinite'
);
```

### 8. `buildCustomKeyframeAnimation`

构建具有自定义关键帧的 CSS 动画字符串。

#### 参数
- `keyframeName`: 关键帧动画名称
- `keyframeStyles`: 关键帧百分比到样式的映射
- `selectors`: 应用动画的 CSS 选择器列表
- `duration`: 动画持续时间（秒）
- `timingFunction`: CSS 时间函数（默认值: 'ease'）
- `delay`: 动画延迟（秒，默认值: 0）
- `iterationCount`: 动画重复次数（默认值: '1'）
- `direction`: 动画方向（默认值: 'normal'）
- `fillMode`: 动画填充模式（默认值: 'forwards'）

#### 使用示例
```dart
final keyframeStyles = {
  '0%': {'transform': 'rotate(0deg)'},
  '100%': {'transform': 'rotate(360deg)'}
};

final animation = buildCustomKeyframeAnimation(
  'spin',
  keyframeStyles,
  ['.loader'],
  1.0,
  timingFunction: 'linear',
  iterationCount: 'infinite'
);
```

### 9. `build3DAnimation`

构建支持 3D 变换的 CSS 动画。

#### 参数
- `name`: 动画名称
- `keyframes`: 关键帧百分比到 CSS 属性的映射
- `selectors`: 应用动画的 CSS 选择器列表
- `duration`: 动画持续时间（秒）
- `timingFunction`: CSS 时间函数（默认值: 'ease'）
- `delay`: 动画延迟（秒，默认值: 0）
- `iterationCount`: 动画重复次数（默认值: '1'）
- `direction`: 动画方向（默认值: 'normal'）
- `fillMode`: 动画填充模式（默认值: 'forwards'）
- `playState`: 动画播放状态（默认值: 'running'）
- `preserve3d`: 是否保留 3D 变换（默认值: false）

#### 使用示例
```dart
final keyframes = {
  '0%': {'transform': 'rotateY(0deg)'},
  '100%': {'transform': 'rotateY(360deg)'}
};

final animation = build3DAnimation(
  'flip',
  keyframes,
  ['.card'],
  1.0,
  preserve3d: true
);
```

### 10. `buildPhysicsBasedAnimation`

构建基于物理的缓动 CSS 动画。

#### 参数
- `name`: 动画名称
- `keyframes`: 关键帧百分比到 CSS 属性的映射
- `selectors`: 应用动画的 CSS 选择器列表
- `duration`: 动画持续时间（秒）
- `physicsType`: 物理缓动类型 ('bounce', 'elastic', 'overshoot')
- `delay`: 动画延迟（秒，默认值: 0）

#### 使用示例
```dart
final keyframes = {
  '0%': {'transform': 'translateY(0)'},
  '100%': {'transform': 'translateY(100px)'}
};

final animation = buildPhysicsBasedAnimation(
  'bounceIn',
  keyframes,
  ['.ball'],
  1.0,
  physicsType: 'bounce'
);
```

### 11. `buildCustomEasingAnimation`

构建具有自定义缓动函数的 CSS 动画。

#### 参数
- `name`: 动画名称
- `keyframes`: 关键帧百分比到 CSS 属性的映射
- `selectors`: 应用动画的 CSS 选择器列表
- `duration`: 动画持续时间（秒）
- `easing`: 自定义三次贝塞尔缓动函数（例如 'cubic-bezier(0.4, 0.0, 0.2, 1)'）
- `delay`: 动画延迟（秒，默认值: 0）
- `iterationCount`: 动画重复次数（默认值: '1'）
- `direction`: 动画方向（默认值: 'normal'）
- `fillMode`: 动画填充模式（默认值: 'forwards'）
- `playState`: 动画播放状态（默认值: 'running'）

#### 使用示例
```dart
final keyframes = {
  '0%': {'opacity': '0'},
  '100%': {'opacity': '1'}
};

final animation = buildCustomEasingAnimation(
  'customFade',
  keyframes,
  ['.element'],
  0.8,
  easing: 'cubic-bezier(0.65, 0, 0.35, 1)'
);
```

### 12. `buildScrollDrivenAnimation`

构建支持滚动驱动动画的 CSS 动画。

#### 参数
- `name`: 动画名称
- `keyframes`: 关键帧百分比到 CSS 属性的映射
- `selectors`: 应用动画的 CSS 选择器列表
- `timeline`: 动画时间线（例如 'scroll(root)', 'scroll(inline)'）
- `timeRange`: 动画时间范围（例如 '0 1000ms'）

#### 使用示例
```dart
final keyframes = {
  '0%': {'transform': 'translateX(0)'},
  '100%': {'transform': 'translateX(100px)'}
};

final animation = buildScrollDrivenAnimation(
  'scrollSlide',
  keyframes,
  ['.parallax-element'],
  timeline: 'scroll(root)',
  timeRange: '0 1000ms'
);
```