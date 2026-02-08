import 'package:web/web.dart' as web;
import 'dart:js_interop';

class Element {
  Map<String, web.HTMLElement>? _elements;
  late web.HTMLElement root;

  Element._(this.root);

  Element.fromWebElement(web.HTMLElement element) : root = element;
  
  Element.fromHtmlElement(web.HTMLElement element, {String? uid}) {
    root = element;
    if (uid != null) {
      _elements ??= <String, web.HTMLElement>{};
      _elements![uid] = element;
    }
  }

  Map<String, web.HTMLElement> get elements => _elements ?? const {};
  
  void setElementUid(String uid, web.HTMLElement element) {
    _elements ??= <String, web.HTMLElement>{};
    _elements![uid] = element;
  }
  
  void addElements(Map<String, web.HTMLElement> newElements) {
    _elements ??= <String, web.HTMLElement>{};
    _elements!.addAll(newElements);
  }
  
  web.HTMLElement? getElem(String uid) {
    return _elements?[uid];
  }
  
  Element? getUiElem(String uid) {
    final element = _elements?[uid];
    return element != null ? Element.fromWebElement(element) : null;
  }
  
  void append(Element child) {
    root.appendChild(child.root);
    
    if (child._elements != null && child._elements!.isNotEmpty) {
      _elements ??= <String, web.HTMLElement>{};
      _elements!.addAll(child._elements!);
    }
  }
  
  void appendAll(List<Element> children) {
    if (children.isEmpty) return;
    
    bool hasChildElements = false;
    for (int i = 0; i < children.length; i++) {
      if (children[i]._elements != null && children[i]._elements!.isNotEmpty) {
        hasChildElements = true;
        break;
      }
    }
    
    if (hasChildElements) {
      _elements ??= <String, web.HTMLElement>{};
    }
    
    final fragment = web.document.createDocumentFragment();
    
    for (int i = 0; i < children.length; i++) {
      final child = children[i];
      fragment.appendChild(child.root);
      
      if (hasChildElements && child._elements != null && child._elements!.isNotEmpty) {
        _elements!.addAll(child._elements!);
      }
    }
    
    root.appendChild(fragment);
  }
  
  void appendWebElem(web.HTMLElement child) {
    root.append(child);
  }
  
  void setText(String text) {
    root.textContent = text;
  }
  
  void setHtml(String html) {
    root.innerHTML = html.toJS;
  }
  
  void addClass(String className) {
    root.classList.add(className);
  }
  
  void removeClass(String className) {
    root.classList.remove(className);
  }
  
  void toggleClass(String className) {
    root.classList.toggle(className);
  }
  
  bool hasClass(String className) {
    return root.classList.contains(className);
  }
  
  void setAttribute(String name, String value) {
    root.setAttribute(name, value);
  }
  
  void setAttributes(Map<String, String> attributes) {
    attributes.forEach((key, value) {
      root.setAttribute(key, value);
    });
  }
  
  void removeAttribute(String name) {
    root.removeAttribute(name);
  }
  
  String? getAttribute(String name) {
    return root.getAttribute(name);
  }
  
  void setStyle(String property, String value) {
    root.style.setProperty(property, value);
  }
  
  void setStyles(Map<String, String> styles) {
    styles.forEach((property, value) {
      root.style.setProperty(property, value);
    });
  }
  
  String? getStyle(String property) {
    return root.style.getPropertyValue(property);
  }
  
  void addEventListener(String type, JSFunction listener, [bool useCapture = false]) {
    root.addEventListener(type, listener, useCapture.toJS);
  }
  
  void removeEventListener(String type, JSFunction listener, [bool useCapture = false]) {
    root.removeEventListener(type, listener, useCapture.toJS);
  }
  
  void focus() {
    root.focus();
  }
  
  void blur() {
    root.blur();
  }
  
  void scrollIntoView([bool alignToTop = true]) {
    root.scrollIntoView(alignToTop.toJS);
  }
  
  web.DOMRect getBoundingClientRect() {
    return root.getBoundingClientRect();
  }
  
  void batchUpdate({
    String? text,
    String? html,
    String? className,
    String? id,
    Map<String, String>? attributes,
    Map<String, String>? styles,
  }) {
    if (text != null) {
      root.text = text;
    }
    
    if (html != null) {
      root.innerHTML = html.toJS;
    }
    
    if (className != null) {
      root.className = className;
    }
    
    if (id != null) {
      root.id = id;
    }
    
    if (attributes != null && attributes.isNotEmpty) {
      attributes.forEach((key, value) {
        root.setAttribute(key, value);
      });
    }
    
    if (styles != null && styles.isNotEmpty) {
      styles.forEach((property, value) {
        root.style.setProperty(property, value);
      });
    }
  }
  
  void remove() {
    root.remove();
  }
  
  Element? get parent {
    final parentElement = root.parentElement;
    return parentElement != null ? Element.fromWebElement(parentElement as web.HTMLElement) : null;
  }
  
  List<Element> get children {
    final result = <Element>[];
    final childrenCollection = root.children;
    for (int i = 0; i < childrenCollection.length; i++) {
      result.add(Element.fromWebElement(childrenCollection.item(i) as web.HTMLElement));
    }
    return result;
  }
  
  Element? get firstChild {
    final first = root.firstElementChild;
    return first != null ? Element.fromWebElement(first as web.HTMLElement) : null;
  }
  
  Element? get lastChild {
    final last = root.lastElementChild;
    return last != null ? Element.fromWebElement(last as web.HTMLElement) : null;
  }
  
  Element? querySelector(String selectors) {
    final element = root.querySelector(selectors);
    return element != null ? Element.fromWebElement(element as web.HTMLElement) : null;
  }
  
  List<Element> querySelectorAll(String selectors) {
    final nodeList = root.querySelectorAll(selectors);
    final result = <Element>[];
    for (int i = 0; i < nodeList.length; i++) {
      result.add(Element.fromWebElement(nodeList.item(i) as web.HTMLElement));
    }
    return result;
  }
  
  void setDataset(String key, String value) {
    root.setAttribute('data-$key', value);
  }
  
  String? getDataset(String key) {
    return root.getAttribute('data-$key');
  }
  
  void setDatasets(Map<String, String> datasets) {
    datasets.forEach((key, value) {
      root.setAttribute('data-$key', value);
    });
  }
  
  void setInnerText(String text) {
    root.textContent = text;
  }
  
  String get innerText => root.textContent ?? '';
  
  void setInnerHTML(String html) {
    root.innerHTML = html.toJS;
  }
  
  String get innerHTML => (root.innerHTML as JSString).toDart;
  
  bool get isVisible {
    return root.offsetParent != null;
  }
  
  void hide() {
    setStyle('display', 'none');
  }
  
  void show([String display = 'block']) {
    setStyle('display', display);
  }
  
  void toggleVisibility([String display = 'block']) {
    if (isVisible) {
      hide();
    } else {
      show(display);
    }
  }
  
  void addClasses(List<String> classNames) {
    for (final className in classNames) {
      root.classList.add(className);
    }
  }
  
  void removeClasses(List<String> classNames) {
    for (final className in classNames) {
      root.classList.remove(className);
    }
  }
  
  void replaceClass(String oldClass, String newClass) {
    root.classList.remove(oldClass);
    root.classList.add(newClass);
  }
  
  Element clone([bool deep = true]) {
    final clonedElement = root.clone(deep) as web.HTMLElement;
    return Element.fromWebElement(clonedElement);
  }
  
  void insertBefore(Element referenceElement) {
    referenceElement.root.parentNode?.insertBefore(root, referenceElement.root);
  }
  
  void insertAfter(Element referenceElement) {
    final parent = referenceElement.root.parentNode;
    final nextSibling = referenceElement.root.nextSibling;
    
    if (nextSibling != null) {
      parent?.insertBefore(root, nextSibling);
    } else {
      parent?.append(root);
    }
  }
  
  web.CSSStyleDeclaration get computedStyle {
    return web.window.getComputedStyle(root);
  }
  
  bool matches(String selector) {
    return root.matches(selector);
  }
  
  Element? get previousSibling {
    final prev = root.previousElementSibling;
    return prev != null ? Element.fromWebElement(prev as web.HTMLElement) : null;
  }
  
  Element? get nextSibling {
    final next = root.nextElementSibling;
    return next != null ? Element.fromWebElement(next as web.HTMLElement) : null;
  }
  
  void setCssVariable(String name, String value) {
    root.style.setProperty('--$name', value);
  }
  
  String? getCssVariable(String name) {
    return computedStyle.getPropertyValue('--$name').trim();
  }
  
  void setCssVariables(Map<String, String> variables) {
    variables.forEach((name, value) {
      root.style.setProperty('--$name', value);
    });
  }
  
  Map<String, String> getCssVariables() {
    final computed = computedStyle;
    final variables = <String, String>{};
    for (int i = 0; i < computed.length; i++) {
      final property = computed.item(i);
      if (property.startsWith('--')) {
        variables[property.substring(2)] = computed.getPropertyValue(property);
      }
    }
    return variables;
  }
  
  void setPart(String part) {
    root.setAttribute('part', part);
  }
  
  String? getPart() {
    return root.getAttribute('part');
  }
  
  void setExportParts(String exportParts) {
    root.setAttribute('exportparts', exportParts);
  }
  
  String? getExportParts() {
    return root.getAttribute('exportparts');
  }
  
  void setInputMode(String inputMode) {
    root.setAttribute('inputmode', inputMode);
  }
  
  String? getInputMode() {
    return root.getAttribute('inputmode');
  }
  
  void setEnterKeyHint(String enterKeyHint) {
    root.setAttribute('enterkeyhint', enterKeyHint);
  }
  
  String? getEnterKeyHint() {
    return root.getAttribute('enterkeyhint');
  }
  
  void setPopover(String popover) {
    root.setAttribute('popover', popover);
  }
  
  String? getPopover() {
    return root.getAttribute('popover');
  }
  
  void showPopover() {
    root.showPopover();
  }
  
  void hidePopover() {
    root.hidePopover();
  }
  
  void togglePopover() {
    root.togglePopover();
  }
  
  void setPopoverTarget(String target) {
    root.setAttribute('popovertarget', target);
  }
  
  String? getPopoverTarget() {
    return root.getAttribute('popovertarget');
  }
  
  void setPopoverTargetAction(String action) {
    root.setAttribute('popovertargetaction', action);
  }
  
  String? getPopoverTargetAction() {
    return root.getAttribute('popovertargetaction');
  }
  
  void setAnchor(String anchor) {
    root.setAttribute('anchor', anchor);
  }
  
  String? getAnchor() {
    return root.getAttribute('anchor');
  }
  
  void setAnchorName(String anchorName) {
    root.setAttribute('anchor-name', anchorName);
  }
  
  String? getAnchorName() {
    return root.getAttribute('anchor-name');
  }
  
  void setPositionAnchor(String anchor) {
    root.setAttribute('position-anchor', anchor);
  }
  
  String? getPositionAnchor() {
    return root.getAttribute('position-anchor');
  }
  
  void setPositionArea(String area) {
    root.setAttribute('position-area', area);
  }
  
  String? getPositionArea() {
    return root.getAttribute('position-area');
  }
  
  void setPositionVisibility(String visibility) {
    root.setAttribute('position-visibility', visibility);
  }
  
  String? getPositionVisibility() {
    return root.getAttribute('position-visibility');
  }
  
  void setViewTransitionName(String name) {
    root.setAttribute('view-transition-name', name);
  }
  
  String? getViewTransitionName() {
    return root.getAttribute('view-transition-name');
  }
  
  void setContainer(String container) {
    root.setAttribute('container', container);
  }
  
  String? getContainer() {
    return root.getAttribute('container');
  }
  
  void setContainerName(String name) {
    root.setAttribute('container-name', name);
  }
  
  String? getContainerName() {
    return root.getAttribute('container-name');
  }
  
  void setContainerType(String type) {
    root.setAttribute('container-type', type);
  }
  
  String? getContainerType() {
    return root.getAttribute('container-type');
  }
  
  void setFieldSizing(String sizing) {
    root.setAttribute('field-sizing', sizing);
  }
  
  String? getFieldSizing() {
    return root.getAttribute('field-sizing');
  }
  
  void setWhiteSpace(String whiteSpace) {
    root.setAttribute('white-space', whiteSpace);
  }
  
  String? getWhiteSpace() {
    return root.getAttribute('white-space');
  }
  
  bool get isInert {
    return root.hasAttribute('inert');
  }
  
  void setInert(bool inert) {
    if (inert) {
      root.setAttribute('inert', '');
    } else {
      root.removeAttribute('inert');
    }
  }
  
  String? getVirtualKeyboardPolicy() {
    return root.getAttribute('virtualkeyboardpolicy');
  }
  
  void setVirtualKeyboardPolicy(String policy) {
    root.setAttribute('virtualkeyboardpolicy', policy);
  }
  
  web.DOMRect get dimensions => root.getBoundingClientRect();
  
  double get width => dimensions.width.toDouble();
  
  double get height => dimensions.height.toDouble();
  
  ({double top, double left, double right, double bottom}) get position {
    final rect = dimensions;
    return (
      top: rect.top.toDouble(), 
      left: rect.left.toDouble(), 
      right: rect.right.toDouble(), 
      bottom: rect.bottom.toDouble()
    );
  }
  
  ({double top, double left}) get offset {
    return (top: root.offsetTop.toDouble(), left: root.offsetLeft.toDouble());
  }
  
  ({double top, double left}) get scrollPosition {
    return (top: root.scrollTop.toDouble(), left: root.scrollLeft.toDouble());
  }
  
  void setScrollPosition({double? top, double? left}) {
    if (top != null) root.scrollTop = top;
    if (left != null) root.scrollLeft = left;
  }
  
  void scrollToTop() {
    root.scrollTop = 0;
  }
  
  void scrollToBottom() {
    root.scrollTop = root.scrollHeight.toDouble();
  }
  
  bool get isFocused => root == web.document.activeElement;
  
  void setTabIndex(int index) {
    root.setAttribute('tabindex', index.toString());
  }
  
  int? get tabIndex {
    final attr = root.getAttribute('tabindex');
    return attr != null ? int.tryParse(attr) : null;
  }
  
  bool get isDisabled => root.getAttribute('disabled') != null;
  
  void setDisabled(bool disabled) {
    if (disabled) {
      root.setAttribute('disabled', '');
    } else {
      root.removeAttribute('disabled');
    }
  }
  
  String? get value {
    if (root is web.HTMLInputElement) {
      return (root as web.HTMLInputElement).value;
    } else if (root is web.HTMLTextAreaElement) {
      return (root as web.HTMLTextAreaElement).value;
    } else if (root is web.HTMLSelectElement) {
      return (root as web.HTMLSelectElement).value;
    }
    return null;
  }
  
  void setValue(String value) {
    if (root is web.HTMLInputElement) {
      (root as web.HTMLInputElement).value = value;
    } else if (root is web.HTMLTextAreaElement) {
      (root as web.HTMLTextAreaElement).value = value;
    } else if (root is web.HTMLSelectElement) {
      (root as web.HTMLSelectElement).value = value;
    }
  }
  
  bool get isChecked {
    if (root is web.HTMLInputElement) {
      final input = root as web.HTMLInputElement;
      final type = input.getAttribute('type');
      return (type == 'checkbox' || type == 'radio') && input.checked;
    }
    return false;
  }
  
  void setChecked(bool checked) {
    if (root is web.HTMLInputElement) {
      final input = root as web.HTMLInputElement;
      final type = input.getAttribute('type');
      if (type == 'checkbox' || type == 'radio') {
        input.checked = checked;
      }
    }
  }
  
  void toggleChecked() {
    if (root is web.HTMLInputElement) {
      final input = root as web.HTMLInputElement;
      final type = input.getAttribute('type');
      if (type == 'checkbox' || type == 'radio') {
        input.checked = !input.checked;
      }
    }
  }
  
  void addClassIf(String className, bool condition) {
    if (condition) {
      root.classList.add(className);
    }
  }
  
  void removeClassIf(String className, bool condition) {
    if (condition) {
      root.classList.remove(className);
    }
  }
  
  void toggleClassIf(String className, bool condition) {
    if (condition) {
      root.classList.add(className);
    } else {
      root.classList.remove(className);
    }
  }
  
  void replaceClassIf(String oldClass, String newClass, bool condition) {
    if (condition) {
      root.classList.remove(oldClass);
      root.classList.add(newClass);
    }
  }
  
  void addClassesIf(List<String> classNames, bool condition) {
    if (condition) {
      for (final className in classNames) {
        root.classList.add(className);
      }
    }
  }
  
  void removeClassesIf(List<String> classNames, bool condition) {
    if (condition) {
      for (final className in classNames) {
        root.classList.remove(className);
      }
    }
  }
  
  List<String> get classes {
    final list = <String>[];
    final classList = root.classList;
    for (int i = 0; i < classList.length; i++) {
      list.add(classList.item(i)!);
    }
    return list;
  }
  
  bool hasAnyClass(List<String> classNames) {
    for (final className in classNames) {
      if (root.classList.contains(className)) {
        return true;
      }
    }
    return false;
  }
  
  bool hasAllClasses(List<String> classNames) {
    for (final className in classNames) {
      if (!root.classList.contains(className)) {
        return false;
      }
    }
    return true;
  }
  
  Element? get parentElement {
    final parent = root.parentElement;
    return parent != null ? Element.fromWebElement(parent as web.HTMLElement) : null;
  }
  
  Element? closest(String selector) {
    final element = root.closest(selector);
    return element != null ? Element.fromWebElement(element as web.HTMLElement) : null;
  }
  
  List<Element> get ancestors {
    final result = <Element>[];
    Element? current = parentElement;
    while (current != null) {
      result.add(current);
      current = current.parentElement;
    }
    return result;
  }
  
  List<Element> find(String selector) {
    final nodeList = root.querySelectorAll(selector);
    final result = <Element>[];
    for (int i = 0; i < nodeList.length; i++) {
      result.add(Element.fromWebElement(nodeList.item(i) as web.HTMLElement));
    }
    return result;
  }
  
  Element? get firstElementChild {
    final child = root.firstElementChild;
    return child != null ? Element.fromWebElement(child as web.HTMLElement) : null;
  }
  
  Element? get lastElementChild {
    final child = root.lastElementChild;
    return child != null ? Element.fromWebElement(child as web.HTMLElement) : null;
  }
  
  List<Element> get childElements {
    final result = <Element>[];
    final children = root.children;
    for (int i = 0; i < children.length; i++) {
      result.add(Element.fromWebElement(children.item(i) as web.HTMLElement));
    }
    return result;
  }
  
  void empty() {
    while (root.firstChild != null) {
      root.removeChild(root.firstChild!);
    }
  }
  
  void replaceChildren(List<Element> newChildren) {
    empty();
    appendAll(newChildren);
  }
  
  String get tagName => root.tagName.toLowerCase();
  
  bool isTag(String tag) => tagName == tag.toLowerCase();
  
  String? get uid => root.getAttribute('__element_uid__');
  
  void setUid(String uid) {
    root.setAttribute('__element_uid__', uid);
  }
  
  List<web.HTMLElement> get elementList {
    if (_elements == null) return const [];
    return _elements!.values.toList();
  }
  
  bool get hasRegisteredElements => _elements != null && _elements!.isNotEmpty;
  
  Element? getBySelector(String selector) {
    final element = root.querySelector(selector);
    return element != null ? Element.fromWebElement(element as web.HTMLElement) : null;
  }
  
  List<Element> getAllBySelector(String selector) {
    final nodeList = root.querySelectorAll(selector);
    final result = <Element>[];
    for (int i = 0; i < nodeList.length; i++) {
      result.add(Element.fromWebElement(nodeList.item(i) as web.HTMLElement));
    }
    return result;
  }
  
  void addOneTimeEventListener(String type, JSFunction listener, [bool useCapture = false]) {
    late JSFunction wrappedListener;
    
    wrappedListener = ((web.Event event) {
      listener.callAsFunction(event.jsify());
      removeEventListener(type, wrappedListener, useCapture);
    }).toJS;
    
    addEventListener(type, wrappedListener, useCapture);
  }
  
  void addevent(String eventType, Function(web.Event) handler) {
    final jsHandler = ((web.Event e) {
      handler(e);
    }).toJS;
    addEventListener(eventType, jsHandler);
  }
  
  void removeevent(String eventType, Function(web.Event) handler) {
    final jsHandler = ((web.Event e) {
      handler(e);
    }).toJS;
    removeEventListener(eventType, jsHandler);
  }
  
  void addoneevent(String eventType, Function(web.Event) handler) {
    final jsHandler = ((web.Event e) {
      handler(e);
    }).toJS;
    addOneTimeEventListener(eventType, jsHandler);
  }
  
  Map<String, String> get dataset {
    final data = <String, String>{};
    final attributes = root.attributes;
    for (int i = 0; i < attributes.length; i++) {
      final attr = attributes.item(i);
      if (attr != null && attr.name.startsWith('data-')) {
        data[attr.name.substring(5)] = attr.value;
      }
    }
    return data;
  }
  
  Map<String, String> get attributes {
    final attrs = <String, String>{};
    final attributes = root.attributes;
    for (int i = 0; i < attributes.length; i++) {
      final attr = attributes.item(i);
      if (attr != null) {
        attrs[attr.name] = attr.value;
      }
    }
    return attrs;
  }
  
  Map<String, String> get styleProperties {
    final styles = <String, String>{};
    final style = root.style;
    for (int i = 0; i < style.length; i++) {
      final property = style.item(i);
      styles[property] = style.getPropertyValue(property);
    }
    return styles;
  }
  
  ({double x, double y, double width, double height, double top, double right, double bottom, double left}) getBoundingClientRectDetailed() {
    final rect = root.getBoundingClientRect();
    return (
      x: rect.x.toDouble(),
      y: rect.y.toDouble(),
      width: rect.width.toDouble(),
      height: rect.height.toDouble(),
      top: rect.top.toDouble(),
      right: rect.right.toDouble(),
      bottom: rect.bottom.toDouble(),
      left: rect.left.toDouble()
    );
  }
  
  bool get isInViewport {
    final rect = getBoundingClientRect();
    return (
      rect.top >= 0 &&
      rect.left >= 0 &&
      rect.bottom <= (web.window.innerHeight ?? web.document.documentElement?.clientHeight ?? 0).toDouble() &&
      rect.right <= (web.window.innerWidth ?? web.document.documentElement?.clientWidth ?? 0).toDouble()
    );
  }
  
  Element? get scrollParent {
    Element? parent = parentElement;
    while (parent != null) {
      final overflowY = parent.computedStyle.getPropertyValue('overflow-y');
      final overflowX = parent.computedStyle.getPropertyValue('overflow-x');
      
      if ((overflowY == 'auto' || overflowY == 'scroll') || 
          (overflowX == 'auto' || overflowX == 'scroll')) {
        return parent;
      }
      
      parent = parent.parentElement;
    }
    
    return Element.fromWebElement(web.document.documentElement as web.HTMLElement);
  }
  
  List<Element> get siblings {
    final result = <Element>[];
    final parent = root.parentElement;
    if (parent != null) {
      final children = parent.children;
      for (int i = 0; i < children.length; i++) {
        final child = children.item(i) as web.HTMLElement;
        if (child != root) {
          result.add(Element.fromWebElement(child));
        }
      }
    }
    return result;
  }
  
  List<Element> get previousSiblings {
    final result = <Element>[];
    Element? sibling = previousSibling;
    while (sibling != null) {
      result.add(sibling);
      sibling = sibling.previousSibling;
    }
    return result.reversed.toList();
  }
  
  List<Element> get nextSiblings {
    final result = <Element>[];
    Element? sibling = nextSibling;
    while (sibling != null) {
      result.add(sibling);
      sibling = sibling.nextSibling;
    }
    return result;
  }
}
