# Dart CSS 和元素构建器使用文档（现代化版本）

本文档提供了关于如何使用本项目中三个核心 Dart 文件的详细信息：`element_builder.dart`、`css_builder.dart` 和 `css_animation_builder.dart`。这个现代化版本包含了增强的功能和改进的性能。

## 目录

1. [元素构建器](#element-builder)
   - [概述](#overview)
   - [创建元素](#creating-elements)
   - [元素属性](#element-properties)
   - [处理子元素](#working-with-children)
   - [批量操作](#batch-operations)
   - [元素检索](#element-retrieval)
   - [现代化增强功能](#modern-enhancements)
   - [元素操作和导航](#element-manipulation-and-navigation)
   - [CSS变量操作](#css-variable-manipulation)
   - [元素尺寸和定位](#element-dimensions-and-positioning)
   - [滚动管理](#scroll-management)
   - [表单元素处理](#form-element-handling)
   - [条件类操作](#conditional-class-operations)
   - [元素关系](#element-relationships)

2. [CSS 构建器](#css-builder)
   - [概述](#css-overview)
   - [创建 CSS 规则](#creating-css-rules)
   - [CSS 属性](#css-properties)
   - [嵌套选择器](#nested-selectors)
   - [关键帧](#keyframes)
   - [导出 CSS](#exporting-css)
   - [现代化 CSS 属性](#modern-css-properties)

3. [CSS 动画构建器](#css-animation-builder)
   - [概述](#animation-overview)
   - [构建动画](#building-animations)
   - [动画参数](#animation-parameters)
   - [自定义关键帧动画](#custom-keyframe-animations)
   - [现代化动画功能](#modern-animation-features)

4. [完整示例](#complete-examples)

## 元素构建器

### 概述

`ElementBuilder` 类为在 Dart Web 应用程序中创建和操作 DOM 元素提供了流畅的 API。它提供了性能优化和构建复杂 UI 结构的便捷方式。这个现代化版本包含了额外的功能以增强功能性。

### 创建元素

有两种主要方式来创建元素：

1. 使用 `ElementBuilder` 类：
```dart
final element = ElementBuilder.create(ElemType.div)
  .uid("myDiv")
  .className("container")
  .text("Hello World")
  .build();
```

2. 使用 `elem` 函数：
```dart
final element = elem(
  type: ElemType.div,
  uid: "myDiv",
  className: "container",
  text: "Hello World"
);
```

### 元素属性

您可以在元素上设置各种属性：

```dart
final element = ElementBuilder.create(ElemType.div)
  .uid("uniqueId")
  .id("domId")
  .className("my-class another-class")
  .text("Content text")
  .attributes({
    'data-value': '123',
    'aria-label': 'Description'
  })
  .attr('custom-attr', 'value')
  .styles({
    'color': 'blue',
    'font-size': '16px'
  })
  .style('margin', '10px')
  .build();
```

### 处理子元素

使用构建器模式添加子元素：

```dart
final parent = ElementBuilder.create(ElemType.div)
  .addChild(
    ElementBuilder.create(ElemType.h1)
      .text("Title")
      .build()
  )
  .addChildren([
    ElementBuilder.create(ElemType.p)
      .text("Paragraph 1")
      .build(),
    ElementBuilder.create(ElemType.p)
      .text("Paragraph 2")
      .build()
  ])
  .build();
```

### 批量操作

为了获得更好的性能，您可以一次性设置多个属性：

```dart
final element = ElementBuilder.create(ElemType.div)
  .batchUpdate(
    text: "Content",
    className: "container",
    id: "main-container",
    attributes: {
      'data-role': 'container',
      'aria-hidden': 'false'
    }
  )
  .build();
```

### 元素检索和操作

通过 UID 访问元素并使用增强的方法操作它们：

```dart
final element = ElementBuilder.create(ElemType.div)
  .uid("container")
  .addChild(
    ElementBuilder.create(ElemType.button)
      .uid("submitBtn")
      .text("Submit")
      .build()
  )
  .build();

// 通过 UID 获取元素
final button = element.getElem("submitBtn");

// 操作元素属性
button?.addClass("active");
button?.removeClass("inactive");
button?.toggleClass("highlight");
button?.setAttribute("data-status", "active");
button?.setStyle("background-color", "green");
button?.setStyles({
  "padding": "10px",
  "border-radius": "5px"
});

// 添加事件监听器
button?.addEventListener('click', ((web.Event event) {
  print("Button clicked!");
}).toJS);

// 元素导航
final parent = button?.parent;
final children = element.children;
final firstChild = element.firstChild;
final lastChild = element.lastChild;
```

### 现代化增强功能

现代化的 ElementBuilder 包含了几个新功能：

```dart
final element = ElementBuilder.create(ElemType.div)
  .uid("modernElement")
  .dataset("id", "123")
  .datasets({
    "user": "john",
    "role": "admin"
  })
  .aria("label", "Description")
  .arias({
    "hidden": "false",
    "expanded": "true"
  })
  .role("button")
  .tabIndex(0)
  .title("Tooltip text")
  .classes(["class1", "class2"])
  .conditionalClass("active", true)
  .html("<strong>Bold text</strong>")
  .build();
```

额外的现代化增强功能包括：

```dart
// CSS 变量
element?.setCssVariable("primary-color", "#007bff");
element?.setCssVariables({
  "primary-color": "#007bff",
  "secondary-color": "#6c757d"
});

// 元素尺寸和定位
final dimensions = element?.dimensions;
final position = element?.position;
final offset = element?.offset;

// 滚动管理
element?.setScrollPosition(top: 100);
element?.scrollToTop();
element?.scrollToBottom();

// 表单元素处理
final input = ElementBuilder.create(ElemType.input)
  .type("text")
  .value("Initial value")
  .placeholder("Enter text")
  .build();

input?.setValue("New value");
final value = input?.value;
input?.setChecked(true);
final isChecked = input?.isChecked;

// 条件类操作
element?.addClassIf("highlight", someCondition);
element?.removeClassIf("inactive", someCondition);
element?.toggleClassIf("active", someCondition);

// 元素关系
final closestAncestor = element?.closest(".container");
final ancestors = element?.ancestors;
final descendants = element?.find(".child");
```

### 元素操作和导航

Element 类提供了丰富的元素操作和导航方法：

```dart
// 基本操作
element?.setText("New text");
element?.setHtml("<p>HTML content</p>");
element?.addClass("new-class");
element?.removeClass("old-class");
element?.toggleClass("toggle-class");
element?.hasClass("check-class");

// 属性操作
element?.setAttribute("data-id", "123");
element?.setAttributes({
  "data-user": "john",
  "data-role": "admin"
});
element?.removeAttribute("data-temp");
final value = element?.getAttribute("data-id");

// 样式操作
element?.setStyle("color", "red");
element?.setStyles({
  "font-size": "16px",
  "margin": "10px"
});
final styleValue = element?.getStyle("color");

// 元素导航
final parent = element?.parent;
final children = element?.children;
final firstChild = element?.firstChild;
final lastChild = element?.lastChild;
final firstElementChild = element?.firstElementChild;
final lastElementChild = element?.lastElementChild;
final childElements = element?.childElements;

// 元素查询
final specificElement = element?.querySelector(".specific-class");
final allMatchingElements = element?.querySelectorAll(".match-class");

// 元素关系
final previousSibling = element?.previousSibling;
final nextSibling = element?.nextSibling;
final parentElement = element?.parentElement;

// 元素状态
element?.focus();
element?.blur();
element?.scrollIntoView();
final rect = element?.getBoundingClientRect();
final isVisible = element?.isVisible;
element?.hide();
element?.show();
element?.toggleVisibility();

// 元素管理
element?.remove();
final clone = element?.clone(true);
element?.insertBefore(referenceElement);
element?.insertAfter(referenceElement);
element?.empty();
element?.replaceChildren([newChild1, newChild2]);

// 类操作
element?.addClasses(["class1", "class2"]);
element?.removeClasses(["class3", "class4"]);
element?.replaceClass("old-class", "new-class");
final classes = element?.classes;
final hasAnyClass = element?.hasAnyClass(["class1", "class2"]);
final hasAllClasses = element?.hasAllClasses(["class1", "class2"]);
```

### CSS变量操作

Element 类提供了专门的方法来操作 CSS 变量：

```dart
// 设置 CSS 变量
element?.setCssVariable("primary-color", "#007bff");
element?.setCssVariables({
  "primary-color": "#007bff",
  "secondary-color": "#6c757d",
  "font-size": "16px"
});

// 获取 CSS 变量
final primaryColor = element?.getCssVariable("primary-color");
final allVariables = element?.getCssVariables();
```

### 元素尺寸和定位

Element 类提供了获取元素尺寸和位置信息的方法：

```dart
// 获取元素尺寸
final dimensions = element?.dimensions; // 返回 DOMRect
final width = element?.width; // 返回 double
final height = element?.height; // 返回 double

// 获取元素位置
final position = element?.position; // 返回 {top, left, right, bottom}
final offset = element?.offset; // 返回 {top, left}

// 获取计算样式
final computedStyle = element?.computedStyle;
```

### 滚动管理

Element 类提供了管理元素滚动的方法：

```dart
// 获取滚动位置
final scrollPosition = element?.scrollPosition; // 返回 {top, left}

// 设置滚动位置
element?.setScrollPosition(top: 100, left: 50);

// 滚动到特定位置
element?.scrollToTop();
element?.scrollToBottom();

// 滚动到视图
element?.scrollIntoView(true);
```

### 表单元素处理

Element 类为表单元素提供了专门的处理方法：

```dart
// 获取和设置值
final value = element?.value;
element?.setValue("new value");

// 复选框和单选按钮
final isChecked = element?.isChecked;
element?.setChecked(true);
element?.toggleChecked();

// 禁用状态
final isDisabled = element?.isDisabled;
element?.setDisabled(true);

// 焦点状态
final isFocused = element?.isFocused;
element?.setTabIndex(0);
final tabIndex = element?.tabIndex;
```

### 条件类操作

Element 类提供了基于条件操作 CSS 类的方法：

```dart
// 条件性添加/移除类
element?.addClassIf("active", someCondition);
element?.removeClassIf("inactive", someCondition);
element?.toggleClassIf("highlight", someCondition);
element?.replaceClassIf("old-class", "new-class", someCondition);

// 条件性批量操作
element?.addClassesIf(["class1", "class2"], someCondition);
element?.removeClassesIf(["class3", "class4"], someCondition);
```

### 元素关系

Element 类提供了处理元素间关系的方法：

```dart
// 最近的祖先元素
final closestAncestor = element?.closest(".container");

// 所有祖先元素
final allAncestors = element?.ancestors;

// 所有后代元素
final descendants = element?.find(".child");

// 检查是否匹配选择器
final matches = element?.matches(".specific-class");
```

## CSS 构建器

### 概述

`css_builder.dart` 文件提供了一个基于 Dart 的 CSS 创建系统，灵感来自 Jaspr。它允许您以类型安全和嵌套选择器的方式程序化地定义 CSS 规则。

### 创建 CSS 规则

基本的 CSS 规则创建：

```dart
final styles = [
  css('.container', [
    css('&').styles(
      display: Display.flex,
      flexDirection: FlexDirection.column,
      padding: Padding.all("20px")
    ),
    css('button').styles(
      backgroundColor: "#007bff",
      color: "white",
      border: Border.none(),
      padding: Padding.symmetric(vertical: "10px", horizontal: "20px")
    )
  ])
];
```

### CSS 属性

CSS 构建器为常见的 CSS 属性提供了类型化类：

#### 布局属性
```dart
css('&').styles(
  display: Display.flex,
  position: Position.relative,
  width: "100%",
  height: "auto",
  top: "10px",
  left: "20px"
)
```

#### 网格属性
```dart
css('&').styles(
  display: Display.grid,
  gridTemplateColumns: GridTemplateColumns.repeat(3, "1fr"),
  gridTemplateRows: GridTemplateRows.custom("auto 1fr auto"),
  gap: Gap.all("10px"),
  gridColumn: "span 2",
  gridRow: "span 1"
)
```

#### 变换属性
```dart
css('&').styles(
  transform: Transform.translate("10px", "20px"),
  transform: Transform.scale("1.2"),
  transform: Transform.rotate("45deg"),
  transform: Transform.multiple([
    Transform.translate("10px", "20px"),
    Transform.rotate("45deg")
  ])
)
```

#### 过渡属性
```dart
css('&').styles(
  transition: Transition.single("all", "0.3s", "ease"),
  transition: Transition.multiple([
    Transition.single("opacity", "0.3s", "ease"),
    Transition.single("transform", "0.5s", "ease-in-out")
  ])
)
```

#### 动画属性
```dart
css('&').styles(
  animation: Animation.single(
    "fadeIn", 
    "0.3s", 
    timingFunction: "ease-in",
    delay: "0.1s",
    iterationCount: "infinite"
  )
)
```

#### CSS 变量
```dart
css('&').styles(
  variables: {
    "primary-color": "#007bff",
    "secondary-color": "#6c757d"
  }
)
// 在其他规则中使用：
css('&').styles(
  backgroundColor: "var(--primary-color)",
  color: "var(--secondary-color)"
)
```

#### 间距属性
```dart
css('&').styles(
  padding: Padding.symmetric(vertical: "10px", horizontal: "20px"),
  margin: Margin.all("5px")
)
```

#### 排版属性
```dart
css('&').styles(
  fontSize: "16px",
  fontWeight: FontWeight.bold,
  color: "#333",
  textAlign: TextAlign.center,
  fontStyle: FontStyle.italic,
  textDecoration: TextDecoration.underline
)
```

#### 边框和背景属性
```dart
css('&').styles(
  border: Border.solid(color: "#ddd", width: "1px"),
  borderRadius: BorderRadius.all(Radius.circular("4px")),
  backgroundColor: "#f5f5f5",
  backgroundImage: "url('image.jpg')",
  backgroundSize: BackgroundSize.cover,
  backgroundPosition: BackgroundPosition.centerCenter
)
```

#### 弹性盒属性
```dart
css('&').styles(
  display: Display.flex,
  flexDirection: FlexDirection.row,
  justifyContent: JustifyContent.spaceBetween,
  alignItems: AlignItems.center,
  flexWrap: FlexWrap.wrap
)
```

### 嵌套选择器

使用 `&` 符号进行嵌套选择器：

```dart
final styles = [
  css('.card', [
    css('&').styles(
      padding: Padding.all("20px"),
      border: Border.solid(color: "#ddd", width: "1px")
    ),
    css('&:hover').styles(
      boxShadow: BoxShadow.simple(offsetX: "0", offsetY: "2px", blurRadius: "4px")
    ),
    css('button').styles(
      backgroundColor: "#007bff"
    ),
    css('button:hover').styles(
      backgroundColor: "#0056b3"
    )
  ])
];
```

### 关键帧

使用关键帧创建 CSS 动画：

```dart
final keyframeAnimation = keyframes('fadeIn', {
  '0%': {'opacity': '0', 'transform': 'translateY(-10px)'},
  '100%': {'opacity': '1', 'transform': 'translateY(0)'}
});

final styles = [
  keyframeAnimation,
  css('.fade-in-element').styles(
    animation: 'fadeIn 0.3s ease-in forwards'
  )
];
```

### 导出 CSS

将 CSS 规则转换为字符串以在应用程序中使用：

```dart
final styles = [
  css('.container', [
    css('&').styles(
      display: Display.flex,
      padding: Padding.all("20px")
    )
  ])
];

final cssString = exportToCss(styles);
// 在样式元素中使用 CSS 字符串
final styleElement = web.document.createElement('style') as web.HTMLStyleElement;
styleElement.text = cssString;
document.head?.append(styleElement);
```

### 现代化 CSS 属性

现代化的 CSS 构建器支持高级 CSS 属性：

#### 滤镜效果
```dart
css('&').styles(
  filter: Filter.blur("5px"),
  filter: Filter.multiple([
    Filter.grayscale("50%"),
    Filter.brightness("1.2")
  ])
)
```

#### 背景滤镜
```dart
css('&').styles(
  backdropFilter: BackdropFilter.blur("10px"),
  backdropFilter: BackdropFilter.multiple([
    BackdropFilter.brightness("1.2"),
    BackdropFilter.contrast("0.8")
  ])
)
```

#### 裁剪路径
```dart
css('&').styles(
  clipPath: ClipPath.circle("50%", "center", "center"),
  clipPath: ClipPath.polygon("50% 0%, 100% 50%, 50% 100%, 0% 50%")
)
```

#### 容器查询
```dart
css('&').styles(
  containerType: ContainerType.inlineSize,
  containerName: ContainerName.named("sidebar")
)
```

#### 宽高比
```dart
css('&').styles(
  aspectRatio: AspectRatio.video,
  aspectRatio: AspectRatio.custom("16 / 9")
)
```

#### 滚动属性
```dart
css('&').styles(
  scrollBehavior: ScrollBehavior.smooth,
  scrollSnapType: ScrollSnapType.mandatory("x"),
  scrollSnapAlign: ScrollSnapAlign.center
)
```

#### 文本属性
```dart
css('&').styles(
  textTransform: TextTransform.capitalize,
  wordBreak: WordBreak.breakAll,
  overflowWrap: OverflowWrap.breakWord,
  hyphens: Hyphens.auto,
  lineHeight: "1.5",
  letterSpacing: "0.5px",
  wordSpacing: "2px"
)
```

## CSS 动画构建器

### 概述

`css_animation_builder.dart` 文件提供了通过在两组 CSS 规则之间过渡来生成 CSS 动画的功能。

### 构建动画

通过定义开始和结束状态来创建动画：

```dart
// 定义开始样式
final beginStyles = [
  css(".element", [
    css("&").styles(
      backgroundColor: "#ffffff",
      padding: Padding.all("20px")
    )
  ])
];

// 定义结束样式
final endStyles = [
  css(".element", [
    css("&").styles(
      backgroundColor: "#f0f8ff",
      padding: Padding.all("30px")
    )
  ])
];

// 使用默认选项生成动画 CSS
final animation = buildCssAnimation(beginStyles, endStyles, 'ease', 1);

// 使用自定义选项生成动画 CSS
final customAnimation = buildCssAnimation(
  beginStyles, 
  endStyles, 
  'cubic-bezier(0.4, 0.0, 0.2, 1)', 
  1.5,
  delay: 0.5,
  iterationCount: 'infinite',
  direction: 'alternate',
  fillMode: 'both',
  playState: 'running'
);
```

### 自定义关键帧动画

创建自定义关键帧动画：

```dart
// 定义关键帧样式
final keyframeStyles = {
  '0%': {'opacity': '0', 'transform': 'translateY(-10px)'},
  '50%': {'opacity': '0.5', 'transform': 'translateY(0)'},
  '100%': {'opacity': '1', 'transform': 'translateY(0)'}
};

// 将动画应用到选择器
final customAnimation = buildCustomKeyframeAnimation(
  'slideIn',
  keyframeStyles,
  ['.element1', '.element2'],
  0.5,
  timingFunction: 'ease-out'
);

// 或者使用新的 buildKeyframeAnimation 函数
final keyframeAnimation = buildKeyframeAnimation(
  'pulse',
  {
    '0%': {'transform': 'scale(1)', 'box-shadow': '0 0 0 0 rgba(40, 167, 69, 0.7)'},
    '70%': {'transform': 'scale(1.1)', 'box-shadow': '0 0 0 15px rgba(40, 167, 69, 0)'},
    '100%': {'transform': 'scale(1)', 'box-shadow': '0 0 0 0 rgba(40, 167, 69, 0)'}
  },
  ['.animated-element'],
  1.0,
  timingFunction: 'ease-in-out',
  iterationCount: 'infinite'
);
```

### 动画参数

`buildCssAnimation` 函数接受以下参数：

1. `beginStyles`：表示初始状态的 CSS 规则列表
2. `endStyles`：表示目标状态的 CSS 规则列表
3. `timingFunction`：CSS 时间函数（例如，'ease'、'linear'、'cubic-bezier(0.4, 0.0, 0.2, 1)'）
4. `duration`：动画持续时间（秒）

### 现代化动画功能

现代化的 CSS 动画构建器包含了额外的动画功能：

#### 错落动画
```dart
final staggeredAnimation = buildStaggeredAnimation(
  'fadeInUp',
  {
    '0%': {'opacity': '0', 'transform': 'translateY(20px)'},
    '100%': {'opacity': '1', 'transform': 'translateY(0)'}
  },
  ['.item1', '.item2', '.item3', '.item4'],
  0.5,  // 持续时间
  0.1   // 错落延迟
);
```

#### 弹簧动画
```dart
final springAnimation = buildSpringAnimation(
  'bounceIn',
  {
    '0%': {'transform': 'scale(0.3)', 'opacity': '0'},
    '50%': {'transform': 'scale(1.05)', 'opacity': '1'},
    '70%': {'transform': 'scale(0.9)', 'opacity': '1'},
    '100%': {'transform': 'scale(1)', 'opacity': '1'}
  },
  ['.bounce-element'],
  0.8   // 持续时间
);
```

#### 现代化关键帧动画
```dart
final modernAnimation = buildModernKeyframeAnimation(
  'slideInFromLeft',
  {
    '0%': {
      'transform': 'translateX(-100%)',
      'opacity': '0'
    },
    '100%': {
      'transform': 'translateX(0)',
      'opacity': '1'
    }
  },
  ['.slide-element'],
  0.6,
  timingFunction: 'cubic-bezier(0.25, 0.46, 0.45, 0.94)',
  iterationCount: '1',
  fillMode: 'both'
);
```

## 完整示例

### 示例 1：具有增强功能的现代化卡片组件

```dart
import 'element_builder.dart';
import 'css_builder.dart';
import 'package:web/web.dart' as web;

// 创建具有增强功能的现代化卡片元素
Element createModernCard(String title, String content) {
  return ElementBuilder.create(ElemType.div)
    .uid("card")
    .className("card")
    .dataset("id", "123")
    .aria("label", "Card component")
    .addChild(
      ElementBuilder.create(ElemType.h2)
        .text(title)
        .build()
    )
    .addChild(
      ElementBuilder.create(ElemType.p)
        .text(content)
        .build()
    )
    .addChild(
      ElementBuilder.create(ElemType.button)
        .uid("cardBtn")
        .text("Click Me")
        .role("button")
        .tabIndex(0)
        .build()
    )
    .build();
}

// 添加具有高级 CSS 功能的现代化样式
void addModernCardStyles() {
  final styles = [
    css(":root").styles(
      variables: {
        "primary-color": "#007bff",
        "secondary-color": "#6c757d",
        "success-color": "#28a745",
        "danger-color": "#dc3545",
        "warning-color": "#ffc107",
        "info-color": "#17a2b8",
        "light-color": "#f8f9fa",
        "dark-color": "#343a40",
        "font-family": "'Segoe UI', Tahoma, Geneva, Verdana, sans-serif",
        "border-radius": "0.375rem",
        "box-shadow": "0 0.5rem 1rem rgba(0, 0, 0, 0.15)",
        "transition": "all 0.3s ease-in-out"
      }
    ),
    css(".card", [
      css("&").styles(
        backgroundColor: "#f9f9f9",
        border: Border.solid(color: "#ddd", width: "1px"),
        borderRadius: BorderRadius.all(Radius.circular("8px")),
        padding: Padding.all("20px"),
        margin: Margin.all("10px"),
        boxShadow: BoxShadow.simple(offsetX: "0", offsetY: "2px", blurRadius: "4px"),
        backdropFilter: BackdropFilter.blur("10px"),
        clipPath: ClipPath.inset("0", "0", "0", "0"),
        transition: Transition.single("all", "0.3s", "ease"),
        containerType: ContainerType.inlineSize,
        aspectRatio: AspectRatio.square,
        variables: {
          "primary-color": "#007bff",
          "shadow-color": "#0000001a"
        }
      ),
      css("&:hover").styles(
        transform: Transform.translate("0", "-5px"),
        boxShadow: BoxShadow.simple(offsetX: "0", offsetY: "8px", blurRadius: "12px", color: "var(--shadow-color)")
      ),
      css("h2").styles(
        color: "var(--primary-color)",
        marginBottom: "10px",
        textTransform: TextTransform.capitalize
      ),
      css("p").styles(
        color: "#666",
        lineHeight: "1.5",
        wordBreak: WordBreak.breakWord
      ),
      css("button").styles(
        backgroundColor: "var(--primary-color)",
        color: "white",
        border: Border.none(),
        borderRadius: BorderRadius.all(Radius.circular("4px")),
        padding: Padding.symmetric(vertical: "8px", horizontal: "16px"),
        cursor: Cursor.pointer,
        transition: Transition.single("background-color", "0.3s", "ease"),
        scrollSnapAlign: ScrollSnapAlign.center
      )
    ])
  ];
  
  final cssString = exportToCss(styles);
  final styleElement = web.document.createElement('style') as web.HTMLStyleElement;
  styleElement.text = cssString;
  web.document.head?.append(styleElement);
}
```

### 示例 2：具有现代化功能的动画界面过渡

```dart
import 'element_builder.dart';
import 'css_builder.dart';
import 'css_animation_builder.dart';

// 创建具有现代化功能的界面 1
Element createModernInterface1() {
  return ElementBuilder.create(ElemType.div)
    .uid("interface1")
    .className("interface1")
    .dataset("version", "1.0")
    .aria("label", "Interface 1")
    .addChild(
      ElementBuilder.create(ElemType.h1)
        .uid("title1")
        .className("title1")
        .text("Modern Interface 1")
        .build()
    )
    .build();
}

// 创建具有现代化功能的界面 2
Element createModernInterface2() {
  return ElementBuilder.create(ElemType.div)
    .uid("interface2")
    .className("interface2")
    .dataset("version", "2.0")
    .aria("label", "Interface 2")
    .addChild(
      ElementBuilder.create(ElemType.h1)
        .uid("title2")
        .className("title2")
        .text("Modern Interface 2")
        .build()
    )
    .build();
}

// 生成具有现代化功能的界面间动画
String generateModernInterfaceTransition() {
  final beginStyles = [
    css(".interface1", [
      css("&").styles(
        backgroundColor: "#ffffff",
        padding: Padding.all("20px"),
        filter: Filter.grayscale("0%")
      ),
      css(".title1").styles(
        color: "#333333",
        fontSize: "2em",
        transform: Transform.scale("1")
      )
    ])
  ];
  
  final endStyles = [
    css(".interface2", [
      css("&").styles(
        backgroundColor: "#f0f8ff",
        padding: Padding.all("30px"),
        filter: Filter.grayscale("20%")
      ),
      css(".title2").styles(
        color: "#000080",
        fontSize: "2.5em",
        transform: Transform.scale("1.1")
      )
    ])
  ];
  
  return buildCssAnimation(
    beginStyles, 
    endStyles, 
    'cubic-bezier(0.4, 0.0, 0.2, 1)', 
    1.0,
    delay: 0.2,
    iterationCount: '1',
    direction: 'normal',
    fillMode: 'forwards',
    playState: 'running'
  );
}
```

### 示例 3：具有现代化样式的复杂表单

```dart
Element createModernForm() {
  return ElementBuilder.create(ElemType.form)
    .uid("modernForm")
    .addClasses(["form", "modern-form"])
    .dataset("form-id", "contact-form")
    .role("form")
    .arias({
      "labelledby": "form-title",
      "describedby": "form-description"
    })
    .addChildren([
      ElementBuilder.create(ElemType.h2)
        .id("form-title")
        .text("Contact Us")
        .build(),
      ElementBuilder.create(ElemType.p)
        .id("form-description")
        .text("Please fill out the form below to get in touch with us.")
        .build(),
      ElementBuilder.create(ElemType.div)
        .className("form-group")
        .addChild(
          ElementBuilder.create(ElemType.label)
            .attr("for", "name")
            .text("Name:")
            .build()
        )
        .addChild(
          ElementBuilder.create(ElemType.input)
            .attr("type", "text")
            .attr("id", "name")
            .attr("name", "name")
            .className("form-input")
            .aria("required", "true")
            .placeholder("Enter your name")
            .build()
        )
        .build(),
      ElementBuilder.create(ElemType.div)
        .className("form-group")
        .addChild(
          ElementBuilder.create(ElemType.label)
            .attr("for", "email")
            .text("Email:")
            .build()
        )
        .addChild(
          ElementBuilder.create(ElemType.input)
            .attr("type", "email")
            .attr("id", "email")
            .attr("name", "email")
            .className("form-input")
            .aria("required", "true")
            .placeholder("Enter your email")
            .build()
        )
        .build(),
      ElementBuilder.create(ElemType.button)
        .attr("type", "submit")
        .className("submit-button")
        .text("Submit")
        .role("button")
        .tabIndex(0)
        .build()
    ])
    .build();
}

void addModernFormStyles() {
  final styles = [
    css("form", [
      css("&").styles(
        width: "100%",
        maxWidth: "500px",
        backgroundColor: "#f0f0f0",
        padding: Padding.all("20px"),
        borderRadius: BorderRadius.all(Radius.circular("8px")),
        boxShadow: BoxShadow.simple(offsetX: "0", offsetY: "4px", blurRadius: "6px"),
        backdropFilter: BackdropFilter.blur("5px"),
        containerType: ContainerType.inlineSize
      ),
      css(".form-group").styles(
        marginBottom: "15px"
      ),
      css("label").styles(
        display: Display.block,
        fontWeight: FontWeight.bold,
        marginBottom: "5px",
        textTransform: TextTransform.capitalize
      ),
      css(".form-input").styles(
        width: "100%",
        padding: Padding.all("8px"),
        border: Border.solid(color: "#ddd", width: "1px"),
        borderRadius: BorderRadius.all(Radius.circular("4px")),
        boxSizing: BoxSizing.borderBox,
        transition: Transition.single("border-color", "0.3s", "ease"),
        scrollBehavior: ScrollBehavior.smooth
      ),
      css(".form-input:focus").styles(
        borderColor: "#007bff",
        outline: "none",
        boxShadow: BoxShadow.simple(offsetX: "0", offsetY: "0", blurRadius: "4px", color: "#007bff40")
      ),
      css(".submit-button").styles(
        backgroundColor: "#28a745",
        color: "white",
        border: Border.none(),
        borderRadius: BorderRadius.all(Radius.circular("4px")),
        padding: Padding.symmetric(vertical: "10px", horizontal: "20px"),
        cursor: Cursor.pointer,
        fontSize: "16px",
        fontWeight: FontWeight.bold,
        transition: Transition.single("background-color", "0.3s", "ease"),
        animation: Animation.single("pulse", "2s", iterationCount: "infinite")
      )
    ]),
    keyframes("pulse", {
      '0%': {'transform': 'scale(1)'},
      '50%': {'transform': 'scale(1.05)'},
      '100%': {'transform': 'scale(1)'}
    })
  ];
  
  final cssString = exportToCss(styles);
  final styleElement = web.document.createElement('style') as web.HTMLStyleElement;
  styleElement.text = cssString;
  web.document.head?.append(styleElement);
}
```

## 性能考虑

1. **批量操作**：设置多个属性时使用批量操作以最小化 DOM 更新。

2. **延迟初始化**：元素构建器对内部数据结构使用延迟初始化以减少内存使用。

3. **文档片段**：添加多个子元素时，构建器使用 DocumentFragment 以获得更好的性能。

4. **高效的属性设置**：属性使用优化的 forEach 循环进行设置。

5. **预检查**：构建器预检查子元素以避免不必要的工作。

## 最佳实践

1. **UID 管理**：为需要稍后访问的元素使用唯一标识符。

2. **CSS 组织**：将相关的 CSS 规则分组在一起，并使用嵌套选择器以获得更好的组织。

3. **动画性能**：保持动画简单，并在可能时使用硬件加速属性。

4. **内存管理**：注意元素引用，并在元素不再需要时进行清理。

5. **类型安全**：使用提供的 CSS 属性类以获得类型安全和更好的代码补全。

6. **可访问性**：使用 aria 属性和角色使您的 UI 更易于访问。

7. **响应式设计**：使用 CSS 变量和灵活单位进行响应式布局。

8. **现代化 CSS 功能**：利用容器查询、宽高比和滚动属性以获得更灵活的布局。

9. **高性能动画**：使用 CSS 变量和变换以获得更好的动画性能。