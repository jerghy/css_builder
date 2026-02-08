# Element Builder 功能详解

`element_builder.dart` 提供了一个方便的 API 来创建和操作 DOM 元素。它包含以下主要组件：

1. `ElemType` 类：定义了所有可用的 HTML 元素类型
2. `EventType` 类：定义了所有可用的事件类型
3. `Element` 类：包装了 `web.HTMLElement`，提供了便捷的方法来操作元素
4. `ElementBuilder` 类：使用构建器模式创建 DOM 元素的流畅 API
5. 全局函数：如 `elem()`, `text()`, `html()` 等，用于快速创建元素

## ElemType - HTML 元素类型

`ElemType` 定义了大量标准和现代 HTML 元素类型，可以直接使用：

```dart
// 基本元素
final divElement = ElementBuilder.create(ElemType.div).build();
final buttonElement = ElementBuilder.create(ElemType.button).build();
final inputElement = ElementBuilder.create(ElemType.input).build();

// 现代 HTML5 元素
final articleElement = ElementBuilder.create(ElemType.article).build();
final sectionElement = ElementBuilder.create(ElemType.section).build();
final navElement = ElementBuilder.create(ElemType.nav).build();
final headerElement = ElementBuilder.create(ElemType.header).build();
final footerElement = ElementBuilder.create(ElemType.footer).build();
final mainElement = ElementBuilder.create(ElemType.main).build();
final asideElement = ElementBuilder.create(ElemType.aside).build();
final detailsElement = ElementBuilder.create(ElemType.details).build();
final summaryElement = ElementBuilder.create(ElemType.summary).build();
final dialogElement = ElementBuilder.create(ElemType.dialog).build();
final figureElement = ElementBuilder.create(ElemType.figure).build();
final figcaptionElement = ElementBuilder.create(ElemType.figcaption).build();
final videoElement = ElementBuilder.create(ElemType.video).build();
final audioElement = ElementBuilder.create(ElemType.audio).build();
final canvasElement = ElementBuilder.create(ElemType.canvas).build();
final iframeElement = ElementBuilder.create(ElemType.iframe).build();
final svgElement = ElementBuilder.create(ElemType.svg).build();
final timeElement = ElementBuilder.create(ElemType.time).build();
final progressElement = ElementBuilder.create(ElemType.progress).build();
final meterElement = ElementBuilder.create(ElemType.meter).build();
final outputElement = ElementBuilder.create(ElemType.output).build();

// 更多现代元素
final searchElement = ElementBuilder.create(ElemType.search).build();
final dataElement = ElementBuilder.create(ElemType.data).build();
final codeElement = ElementBuilder.create(ElemType.code).build();
final preElement = ElementBuilder.create(ElemType.pre).build();
final blockquoteElement = ElementBuilder.create(ElemType.blockquote).build();
final strongElement = ElementBuilder.create(ElemType.strong).build();
final emElement = ElementBuilder.create(ElemType.em).build();
```

## EventType - 事件类型

`EventType` 类定义了常用的事件类型常量，可以直接使用：

```dart
// 鼠标事件
EventType.click
EventType.dblclick
EventType.mousedown
EventType.mouseup
EventType.mousemove
EventType.mouseover
EventType.mouseout
EventType.mouseenter
EventType.mouseleave

// 键盘事件
EventType.keydown
EventType.keyup
EventType.keypress

// 焦点事件
EventType.focus
EventType.blur
EventType.focusin
EventType.focusout

// 表单事件
EventType.input
EventType.change
EventType.submit
EventType.reset

// 其他事件
EventType.load
EventType.unload
EventType.resize
EventType.scroll

// 触摸事件
EventType.touchstart
EventType.touchmove
EventType.touchend
EventType.touchcancel

// 拖拽事件
EventType.drag
EventType.dragstart
EventType.dragend
EventType.dragenter
EventType.dragover
EventType.dragleave
EventType.drop

// 自定义事件
EventType.custom("my-custom-event")
```

## Element - 元素操作类

`Element` 类提供了丰富的 API 来操作 DOM 元素。

### 基本操作

```dart
// 创建一个元素
final element = ElementBuilder.create(ElemType.div)
  .id("myElement")
  .className("my-class")
  .text("Hello World")
  .build();

// 设置文本内容
element.setText("New text");

// 设置 HTML 内容
element.setHtml("<strong>Bold text</strong>");

// 添加 CSS 类
element.addClass("new-class");

// 移除 CSS 类
element.removeClass("old-class");

// 切换 CSS 类
element.toggleClass("active");

// 检查是否包含 CSS 类
bool hasClass = element.hasClass("my-class");

// 设置属性
element.setAttribute("data-id", "123");

// 批量设置属性
element.setAttributes({
  "data-name": "example",
  "data-value": "test"
});

// 获取属性
String? dataId = element.getAttribute("data-id");

// 移除属性
element.removeAttribute("data-id");

// 设置样式
element.setStyle("color", "red");

// 批量设置样式
element.setStyles({
  "background-color": "blue",
  "font-size": "16px"
});

// 获取样式
String? color = element.getStyle("color");

// 聚焦元素
element.focus();

// 取消聚焦
element.blur();

// 滚动到视图中
element.scrollIntoView();

// 获取元素边界矩形
final rect = element.getBoundingClientRect();

// 批量更新多个属性
element.batchUpdate(
  text: "Updated text",
  className: "updated-class",
  attributes: {"data-updated": "true"},
  styles: {"border": "1px solid black"}
);

// 移除元素
element.remove();

// 获取父元素
Element? parent = element.parent;

// 获取子元素列表
List<Element> children = element.children;

// 获取第一个子元素
Element? firstChild = element.firstChild;

// 获取最后一个子元素
Element? lastChild = element.lastChild;

// 查询子元素
Element? child = element.querySelector(".child-class");

// 查询所有匹配的子元素
List<Element> allChildren = element.querySelectorAll(".child-class");
```

### 事件管理

```dart
// 添加事件监听器
element.addEventListener("click", ((web.Event event) {
  print("Element clicked");
}).toJS);

// 移除事件监听器
element.removeEventListener("click", handlerFunction);

// 添加一次性事件监听器（执行一次后自动移除）
element.addOneTimeEventListener("click", ((web.Event event) {
  print("This will only run once");
}).toJS);

// 使用新的便捷事件 API
element.addevent(EventType.click, (web.Event e) {
  print("Element clicked");
  // e 是事件对象
});

// 移除事件监听器
element.removeevent(EventType.click, handlerFunction);

// 添加一次性事件监听器
element.addoneevent(EventType.click, (web.Event e) {
  print("This will only run once");
  // e 是事件对象
});
```

### 现代增强功能

```dart
// 设置数据集属性
element.setDataset("userId", "123");

// 获取数据集属性
String? userId = element.getDataset("userId");

// 批量设置数据集属性
element.setDatasets({
  "userName": "John",
  "userRole": "admin"
});

// 检查元素是否可见
bool visible = element.isVisible;

// 隐藏元素
element.hide();

// 显示元素
element.show();

// 切换元素可见性
element.toggleVisibility();

// 克隆元素
Element cloned = element.clone();

// 插入元素到另一个元素之前
element.insertBefore(referenceElement);

// 插入元素到另一个元素之后
element.insertAfter(referenceElement);

// 检查元素是否匹配选择器
bool matches = element.matches(".my-class");

// 获取前一个兄弟元素
Element? prevSibling = element.previousSibling;

// 获取后一个兄弟元素
Element? nextSibling = element.nextSibling;

// 设置 CSS 变量
element.setCssVariable("main-color", "#007bff");

// 获取 CSS 变量
String? mainColor = element.getCssVariable("main-color");

// 批量设置 CSS 变量
element.setCssVariables({
  "primary-color": "#007bff",
  "secondary-color": "#6c757d"
});

// 获取所有 CSS 变量
Map<String, String> cssVars = element.getCssVariables();

// 设置 part 属性 (用于 Web Components)
element.setPart("input-field");

// 获取 part 属性
String? part = element.getPart();

// 设置 exportparts 属性
element.setExportParts("button, icon");

// 获取 exportparts 属性
String? exportParts = element.getExportParts();

// 设置 inputmode 属性
element.setInputMode("numeric");

// 获取 inputmode 属性
String? inputMode = element.getInputMode();

// 设置 enterkeyhint 属性
element.setEnterKeyHint("search");

// 获取 enterkeyhint 属性
String? enterKeyHint = element.getEnterKeyHint();

// 设置 popover 属性
element.setPopover("auto");

// 获取 popover 属性
String? popover = element.getPopover();

// 显示 popover
element.showPopover();

// 隐藏 popover
element.hidePopover();

// 切换 popover
element.togglePopover();

// 设置 popovertarget 属性
element.setPopoverTarget("my-popover");

// 获取 popovertarget 属性
String? popoverTarget = element.getPopoverTarget();

// 设置 popovertargetaction 属性
element.setPopoverTargetAction("toggle");

// 获取 popovertargetaction 属性
String? popoverTargetAction = element.getPopoverTargetAction();

// 设置 anchor 属性 (CSS Anchor Positioning)
element.setAnchor("my-anchor");

// 获取 anchor 属性
String? anchor = element.getAnchor();

// 设置 anchor-name 属性
element.setAnchorName("my-anchor");

// 获取 anchor-name 属性
String? anchorName = element.getAnchorName();

// 设置 position-anchor 属性
element.setPositionAnchor("my-anchor");

// 获取 position-anchor 属性
String? positionAnchor = element.getPositionAnchor();

// 设置 position-area 属性
element.setPositionArea("left");

// 获取 position-area 属性
String? positionArea = element.getPositionArea();

// 设置 position-visibility 属性
element.setPositionVisibility("always");

// 获取 position-visibility 属性
String? positionVisibility = element.getPositionVisibility();

// 设置 view-transition-name 属性
element.setViewTransitionName("my-transition");

// 获取 view-transition-name 属性
String? viewTransitionName = element.getViewTransitionName();

// 设置 container 属性
element.setContainer("my-container");

// 获取 container 属性
String? container = element.getContainer();

// 设置 container-name 属性
element.setContainerName("my-container");

// 获取 container-name 属性
String? containerName = element.getContainerName();

// 设置 container-type 属性
element.setContainerType("inline-size");

// 获取 container-type 属性
String? containerType = element.getContainerType();

// 设置 field-sizing 属性
element.setFieldSizing("content");

// 获取 field-sizing 属性
String? fieldSizing = element.getFieldSizing();

// 设置 white-space 属性
element.setWhiteSpace("normal");

// 获取 white-space 属性
String? whiteSpace = element.getWhiteSpace();

// 获取 inert 状态
bool isInert = element.isInert;

// 设置 inert 状态
element.setInert(true);

// 获取虚拟键盘策略
String? virtualKeyboardPolicy = element.getVirtualKeyboardPolicy();

// 设置虚拟键盘策略
element.setVirtualKeyboardPolicy("manual");
```

### 元素尺寸和位置

```dart
// 获取元素尺寸
final dimensions = element.dimensions;

// 获取元素宽度
double width = element.width;

// 获取元素高度
double height = element.height;

// 获取元素相对于视口的位置
final position = element.position; // {top, left, right, bottom}

// 获取元素相对于父元素的偏移
final offset = element.offset; // {top, left}

// 获取元素滚动位置
final scrollPos = element.scrollPosition; // {top, left}

// 设置元素滚动位置
element.setScrollPosition(top: 100, left: 50);

// 滚动到元素顶部
element.scrollToTop();

// 滚动到元素底部
element.scrollToBottom();

// 检查元素是否获得焦点
bool isFocused = element.isFocused;

// 设置 tab index
element.setTabIndex(0);

// 获取 tab index
int? tabIndex = element.tabIndex;

// 检查元素是否被禁用
bool isDisabled = element.isDisabled;

// 设置元素禁用状态
element.setDisabled(true);

// 获取表单元素的值
String? value = element.value;

// 设置表单元素的值
element.setValue("New value");

// 获取复选框/单选按钮的选中状态
bool isChecked = element.isChecked;

// 设置复选框/单选按钮的选中状态
element.setChecked(true);

// 切换复选框/单选按钮的选中状态
element.toggleChecked();
```

### CSS 类操作增强

```dart
// 条件性添加 CSS 类
element.addClassIf("active", true);

// 条件性移除 CSS 类
element.removeClassIf("hidden", false);

// 条件性切换 CSS 类
element.toggleClassIf("expanded", true);

// 条件性替换 CSS 类
element.replaceClassIf("old-class", "new-class", true);

// 添加多个 CSS 类
element.addClasses(["class1", "class2", "class3"]);

// 移除多个 CSS 类
element.removeClasses(["class1", "class2"]);

// 条件性添加多个 CSS 类
element.addClassesIf(["class1", "class2"], true);

// 条件性移除多个 CSS 类
element.removeClassesIf(["class3", "class4"], false);

// 获取所有 CSS 类
List<String> classes = element.classes;

// 检查是否包含任意指定的类
bool hasAny = element.hasAnyClass(["class1", "class2"]);

// 检查是否包含所有指定的类
bool hasAll = element.hasAllClasses(["class1", "class2"]);
```

### 元素遍历

```dart
// 获取父元素
Element? parent = element.parentElement;

// 获取最近的匹配祖先元素
Element? closest = element.closest(".container");

// 获取所有祖先元素
List<Element> ancestors = element.ancestors;

// 查找所有匹配的后代元素
List<Element> descendants = element.find(".child");

// 获取第一个子元素
Element? firstChild = element.firstElementChild;

// 获取最后一个子元素
Element? lastChild = element.lastElementChild;

// 获取所有子元素
List<Element> childElements = element.childElements;

// 清空元素内容
element.empty();

// 替换所有子元素
element.replaceChildren([newChild1, newChild2]);

// 获取元素标签名
String tagName = element.tagName;

// 检查元素是否为特定类型
bool isDiv = element.isTag("div");

// 获取元素唯一标识符
String? uid = element.uid;

// 设置元素唯一标识符
element.setUid("unique-id");

// 获取所有注册的子元素
List<web.HTMLElement> elementList = element.elementList;

// 检查是否有注册的子元素
bool hasRegistered = element.hasRegisteredElements;

// 通过选择器获取子元素
Element? child = element.getBySelector(".child-class");

// 通过选择器获取所有匹配的子元素
List<Element> children = element.getAllBySelector(".child-class");
```

### 事件监听器

```dart
// 添加事件监听器
element.addEventListener("click", ((web.Event event) {
  print("Element clicked");
}).toJS);

// 移除事件监听器
element.removeEventListener("click", handlerFunction);

// 添加一次性事件监听器（执行一次后自动移除）
element.addOneTimeEventListener("click", ((web.Event event) {
  print("This will only run once");
}).toJS);

// 使用新的便捷事件 API
element.addevent(EventType.click, (web.Event e) {
  print("Element clicked");
  // e 是事件对象
});

// 移除事件监听器
element.removeevent(EventType.click, handlerFunction);

// 添加一次性事件监听器
element.addoneevent(EventType.click, (web.Event e) {
  print("This will only run once");
  // e 是事件对象
});
```

### EventType - 事件类型

`EventType` 类定义了常用的事件类型常量，可以直接使用：

```dart
// 鼠标事件
EventType.click
EventType.dblclick
EventType.mousedown
EventType.mouseup
EventType.mousemove
EventType.mouseover
EventType.mouseout
EventType.mouseenter
EventType.mouseleave

// 键盘事件
EventType.keydown
EventType.keyup
EventType.keypress

// 焦点事件
EventType.focus
EventType.blur
EventType.focusin
EventType.focusout

// 表单事件
EventType.input
EventType.change
EventType.submit
EventType.reset

// 其他事件
EventType.load
EventType.unload
EventType.resize
EventType.scroll

// 触摸事件
EventType.touchstart
EventType.touchmove
EventType.touchend
EventType.touchcancel

// 拖拽事件
EventType.drag
EventType.dragstart
EventType.dragend
EventType.dragenter
EventType.dragover
EventType.dragleave
EventType.drop

// 自定义事件
EventType.custom("my-custom-event")
```

### 元素信息获取

```dart
// 获取元素数据集
Map<String, String> dataset = element.dataset;

// 获取所有属性
Map<String, String> attributes = element.attributes;

// 获取所有样式属性
Map<String, String> styles = element.styleProperties;

// 获取详细边界矩形信息
final detailedRect = element.getBoundingClientRectDetailed(); 
// {x, y, width, height, top, right, bottom, left}

// 检查元素是否在视口中
bool inViewport = element.isInViewport;

// 获取滚动父元素
Element? scrollParent = element.scrollParent;

// 获取兄弟元素
List<Element> siblings = element.siblings;

// 获取前面的兄弟元素
List<Element> prevSiblings = element.previousSiblings;

// 获取后面的兄弟元素
List<Element> nextSiblings = element.nextSiblings;
```

### ElementBuilder - 元素构建器

`ElementBuilder` 使用构建器模式创建 DOM 元素，提供了流畅的 API。

### 基本用法

```dart
// 创建一个简单的 div 元素
final element = ElementBuilder.create(ElemType.div)
  .id("myDiv")
  .className("container")
  .text("Hello World")
  .build();

// 创建带有子元素的复杂结构
final complexElement = ElementBuilder.create(ElemType.section)
  .id("mainSection")
  .className("main-section")
  .addChild(
    ElementBuilder.create(ElemType.h1)
      .text("Title")
      .build()
  )
  .addChild(
    ElementBuilder.create(ElemType.p)
      .text("This is a paragraph.")
      .build()
  )
  .addChild(
    ElementBuilder.create(ElemType.button)
      .text("Click me")
      .build()
  )
  .build();
```

### 属性设置

```dart
final element = ElementBuilder.create(ElemType.div)
  .uid("unique-id") // 设置唯一标识符
  .className("my-class") // 设置 CSS 类
  .id("myId") // 设置 ID
  .attributes({"data-id": "123", "data-name": "example"}) // 批量设置属性
  .attr("data-value", "test") // 单独设置属性
  .styles({"color": "red", "font-size": "16px"}) // 批量设置样式
  .style("background-color", "blue") // 单独设置样式
  .text("Hello World") // 设置文本内容
  .html("<strong>Bold text</strong>") // 设置 HTML 内容
  .build();
```

### 现代属性设置

```dart
final element = ElementBuilder.create(ElemType.button)
  .dataset("userId", "123") // 设置数据集属性
  .datasets({"userName": "John", "userRole": "admin"}) // 批量设置数据集属性
  .aria("label", "Close") // 设置 ARIA 属性
  .arias({"expanded": "false", "controls": "menu"}) // 批量设置 ARIA 属性
  .role("button") // 设置角色属性
  .tabIndex(0) // 设置 tab index
  .title("Close dialog") // 设置标题
  .classes(["btn", "btn-primary"]) // 添加多个 CSS 类
  .addClass("active") // 添加单个 CSS 类
  .addClasses(["large", "rounded"]) // 添加多个 CSS 类
  .conditionalClass("disabled", true) // 条件性添加 CSS 类
  .cssVariable("main-color", "#007bff") // 设置 CSS 变量
  .cssVariables({"primary-color": "#007bff", "secondary-color": "#6c757d"}) // 批量设置 CSS 变量
  .elementUid("button-1") // 设置元素唯一标识符
  .disabled(true) // 设置禁用状态
  .value("Submit") // 设置值
  .checked(true) // 设置选中状态
  .placeholder("Enter text") // 设置占位符
  .name("username") // 设置名称
  .type("text") // 设置类型
  .src("image.jpg") // 设置源地址
  .href("https://example.com") // 设置链接地址
  .target("_blank") // 设置目标
  .rel("noopener") // 设置关系
  .alt("Description") // 设置替代文本
  .htmlFor("inputField") // 设置 for 属性
  .autocomplete("off") // 设置自动完成
  .autocapitalize("none") // 设置自动大写
  .autocorrect("off") // 设置自动纠正
  .spellcheck(false) // 设置拼写检查
  .contenteditable(true) // 设置可编辑
  .draggable(true) // 设置可拖拽
  .hidden(false) // 设置隐藏
  .translate("yes") // 设置翻译
  .accesskey("s") // 设置访问键
  .lang("en") // 设置语言
  .dir("ltr") // 设置方向
  .nonce("random-nonce") // 设置 nonce
  .slot("header") // 设置 slot
  .part("input-field") // 设置 part 属性
  .exportparts("button, icon") // 设置 exportparts 属性
  .inputmode("numeric") // 设置 inputmode 属性
  .enterkeyhint("search") // 设置 enterkeyhint 属性
  .popover("auto") // 设置 popover 属性
  .popovertarget("my-popover") // 设置 popovertarget 属性
  .popovertargetaction("toggle") // 设置 popovertargetaction 属性
  .anchor("my-anchor") // 设置 anchor 属性 (CSS Anchor Positioning)
  .anchorName("my-anchor") // 设置 anchor-name 属性
  .positionAnchor("my-anchor") // 设置 position-anchor 属性
  .positionArea("left") // 设置 position-area 属性
  .positionVisibility("always") // 设置 position-visibility 属性
  .viewTransitionName("my-transition") // 设置 view-transition-name 属性
  .container("my-container") // 设置 container 属性
  .containerName("my-container") // 设置 container-name 属性
  .containerType("inline-size") // 设置 container-type 属性
  .fieldSizing("content") // 设置 field-sizing 属性
  .whiteSpace("normal") // 设置 white-space 属性
  .inert(false) // 设置 inert 属性
  .virtualKeyboardPolicy("manual") // 设置虚拟键盘策略
  .build();
```

### 子元素操作

```dart
// 添加单个子元素
final element = ElementBuilder.create(ElemType.div)
  .addChild(
    ElementBuilder.create(ElemType.span)
      .text("Child 1")
      .build()
  )
  .build();

// 添加多个子元素
final elementWithMultipleChildren = ElementBuilder.create(ElemType.div)
  .addChildren([
    ElementBuilder.create(ElemType.span)
      .text("Child 1")
      .build(),
    ElementBuilder.create(ElemType.span)
      .text("Child 2")
      .build(),
    ElementBuilder.create(ElemType.span)
      .text("Child 3")
      .build()
  ])
  .build();

// 设置子元素列表（替换现有子元素）
final elementWithChildrenList = ElementBuilder.create(ElemType.ul)
  .children([
    ElementBuilder.create(ElemType.li)
      .text("Item 1")
      .build(),
    ElementBuilder.create(ElemType.li)
      .text("Item 2")
      .build()
  ])
  .build();
```

### 批量创建元素

```dart
// 创建多个相同类型的元素
final elements = ElementBuilder.createMultiple([
  ElemType.div,
  ElemType.span,
  ElemType.button
]);
```

## 全局函数

框架还提供了一些便捷的全局函数来快速创建元素。

### elem() 函数

```dart
// 创建一个简单的元素
final element = elem(
  type: ElemType.div,
  id: "myDiv",
  className: "container",
  text: "Hello World",
  attributes: {"data-id": "123"}
);

// 创建带有子元素的元素
final parentElement = elem(
  type: ElemType.section,
  children: [
    elem(type: ElemType.h1, text: "Title"),
    elem(type: ElemType.p, text: "Content")
  ]
);

// 创建带有事件监听器的元素（需要使用ElementBuilder）
final button = ElementBuilder.create(ElemType.button)
  .text("Click me")
  .addevent(EventType.click, (web.Event e) {
    print("Button clicked!");
  })
  .build();
```

### text() 函数

```dart
// 创建一个包含文本的 span 元素
final textElement = text("This is a text node");
```

### html() 函数

```dart
// 创建一个包含 HTML 内容的 div 元素
final htmlElement = html("<p>This is <strong>HTML</strong> content</p>");
```