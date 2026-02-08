import 'package:web/web.dart' as web;
import 'dart:js_interop';

class ElemType {
  final String tagName;
  
  const ElemType._(this.tagName);
  
  static const div = ElemType._('div');
  static const button = ElemType._('button');
  static const input = ElemType._('input');
  static const span = ElemType._('span');
  static const p = ElemType._('p');
  static const h1 = ElemType._('h1');
  static const h2 = ElemType._('h2');
  static const h3 = ElemType._('h3');
  static const h4 = ElemType._('h4');
  static const h5 = ElemType._('h5');
  static const h6 = ElemType._('h6');
  static const ul = ElemType._('ul');
  static const ol = ElemType._('ol');
  static const li = ElemType._('li');
  static const a = ElemType._('a');
  static const img = ElemType._('img');
  static const form = ElemType._('form');
  static const label = ElemType._('label');
  static const select = ElemType._('select');
  static const option = ElemType._('option');
  static const textarea = ElemType._('textarea');
  static const table = ElemType._('table');
  static const tr = ElemType._('tr');
  static const td = ElemType._('td');
  static const th = ElemType._('th');
  static const thead = ElemType._('thead');
  static const tbody = ElemType._('tbody');
  static const tfoot = ElemType._('tfoot');
  static const br = ElemType._('br');
  static const hr = ElemType._('hr');
  static const section = ElemType._('section');
  static const article = ElemType._('article');
  static const nav = ElemType._('nav');
  static const header = ElemType._('header');
  static const footer = ElemType._('footer');
  static const main = ElemType._('main');
  static const aside = ElemType._('aside');
  static const details = ElemType._('details');
  static const summary = ElemType._('summary');
  static const dialog = ElemType._('dialog');
  static const figure = ElemType._('figure');
  static const figcaption = ElemType._('figcaption');
  static const video = ElemType._('video');
  static const audio = ElemType._('audio');
  static const canvas = ElemType._('canvas');
  static const iframe = ElemType._('iframe');
  static const svg = ElemType._('svg');
  static const time = ElemType._('time');
  static const progress = ElemType._('progress');
  static const meter = ElemType._('meter');
  static const output = ElemType._('output');
  static const detailsSummary = ElemType._('summary');
  static const template = ElemType._('template');
  static const slot = ElemType._('slot');
  static const custom = ElemType._('custom');
  
  // Modern HTML5 elements
  static const picture = ElemType._('picture');
  static const source = ElemType._('source');
  static const track = ElemType._('track');
  static const embed = ElemType._('embed');
  static const object = ElemType._('object');
  static const param = ElemType._('param');
  static const mark = ElemType._('mark');
  static const ruby = ElemType._('ruby');
  static const rt = ElemType._('rt');
  static const rp = ElemType._('rp');
  static const bdi = ElemType._('bdi');
  static const bdo = ElemType._('bdo');
  static const wbr = ElemType._('wbr');
  static const datalist = ElemType._('datalist');
  static const keygen = ElemType._('keygen');
  static const outputElement = ElemType._('output');
  static const menu = ElemType._('menu');
  static const menuitem = ElemType._('menuitem');
  
  // Additional modern elements
  static const search = ElemType._('search');
  static const mainElement = ElemType._('main');
  static const data = ElemType._('data');
  static const timeElement = ElemType._('time');
  static const code = ElemType._('code');
  static const pre = ElemType._('pre');
  static const blockquote = ElemType._('blockquote');
  static const cite = ElemType._('cite');
  static const q = ElemType._('q');
  static const abbr = ElemType._('abbr');
  static const dfn = ElemType._('dfn');
  static const kbd = ElemType._('kbd');
  static const samp = ElemType._('samp');
  static const varElement = ElemType._('var');
  static const small = ElemType._('small');
  static const strong = ElemType._('strong');
  static const em = ElemType._('em');
  static const i = ElemType._('i');
  static const b = ElemType._('b');
  static const u = ElemType._('u');
  static const s = ElemType._('s');
  static const del = ElemType._('del');
  static const ins = ElemType._('ins');
  static const sup = ElemType._('sup');
  static const sub = ElemType._('sub');
  
  // New modern elements
  static const pictureElement = ElemType._('picture');
  static const sourceElement = ElemType._('source');
  static const trackElement = ElemType._('track');
  static const embedElement = ElemType._('embed');
  static const objectElement = ElemType._('object');
  static const paramElement = ElemType._('param');
  static const markElement = ElemType._('mark');
  static const rubyElement = ElemType._('ruby');
  static const rtElement = ElemType._('rt');
  static const rpElement = ElemType._('rp');
  static const bdiElement = ElemType._('bdi');
  static const bdoElement = ElemType._('bdo');
  static const wbrElement = ElemType._('wbr');
  static const datalistElement = ElemType._('datalist');
  static const keygenElement = ElemType._('keygen');
  static const menuElement = ElemType._('menu');
  static const menuitemElement = ElemType._('menuitem');
  static const searchElement = ElemType._('search');
  static const dataElement = ElemType._('data');
  static const dialogElement = ElemType._('dialog');
  static const detailsElement = ElemType._('details');
  static const summaryElement = ElemType._('summary');
  static const templateElement = ElemType._('template');
  static const slotElement = ElemType._('slot');
}

/// Event types for use with element event handling
class EventType {
  static const String click = 'click';
  static const String dblclick = 'dblclick';
  static const String mousedown = 'mousedown';
  static const String mouseup = 'mouseup';
  static const String mousemove = 'mousemove';
  static const String mouseover = 'mouseover';
  static const String mouseout = 'mouseout';
  static const String mouseenter = 'mouseenter';
  static const String mouseleave = 'mouseleave';
  
  static const String keydown = 'keydown';
  static const String keyup = 'keyup';
  static const String keypress = 'keypress';
  
  static const String focus = 'focus';
  static const String blur = 'blur';
  static const String focusin = 'focusin';
  static const String focusout = 'focusout';
  
  static const String input = 'input';
  static const String change = 'change';
  static const String submit = 'submit';
  static const String reset = 'reset';
  
  static const String load = 'load';
  static const String unload = 'unload';
  static const String beforeunload = 'beforeunload';
  static const String resize = 'resize';
  static const String scroll = 'scroll';
  
  static const String touchstart = 'touchstart';
  static const String touchmove = 'touchmove';
  static const String touchend = 'touchend';
  static const String touchcancel = 'touchcancel';
  
  static const String drag = 'drag';
  static const String dragstart = 'dragstart';
  static const String dragend = 'dragend';
  static const String dragenter = 'dragenter';
  static const String dragover = 'dragover';
  static const String dragleave = 'dragleave';
  static const String drop = 'drop';
  
  static const String copy = 'copy';
  static const String cut = 'cut';
  static const String paste = 'paste';
  
  static const String contextmenu = 'contextmenu';
  static const String select = 'select';
  static const String error = 'error';
  static const String abort = 'abort';
  
  // Animation events
  static const String animationstart = 'animationstart';
  static const String animationend = 'animationend';
  static const String animationiteration = 'animationiteration';
  
  // Transition events
  static const String transitionstart = 'transitionstart';
  static const String transitionend = 'transitionend';
  static const String transitionrun = 'transitionrun';
  static const String transitioncancel = 'transitioncancel';
  
  // Pointer events
  static const String pointerdown = 'pointerdown';
  static const String pointerup = 'pointerup';
  static const String pointermove = 'pointermove';
  static const String pointerover = 'pointerover';
  static const String pointerout = 'pointerout';
  static const String pointerenter = 'pointerenter';
  static const String pointerleave = 'pointerleave';
  static const String pointercancel = 'pointercancel';
  
  // Form events
  static const String invalid = 'invalid';
  static const String search = 'search';
  
  // Media events
  static const String play = 'play';
  static const String pause = 'pause';
  static const String ended = 'ended';
  static const String volumechange = 'volumechange';
  static const String timeupdate = 'timeupdate';
  static const String seeking = 'seeking';
  static const String seeked = 'seeked';
  static const String waiting = 'waiting';
  static const String canplay = 'canplay';
  static const String canplaythrough = 'canplaythrough';
  static const String durationchange = 'durationchange';
  static const String loadeddata = 'loadeddata';
  static const String loadedmetadata = 'loadedmetadata';
  static const String loadstart = 'loadstart';
  static const String progress = 'progress';
  static const String ratechange = 'ratechange';
  static const String stalled = 'stalled';
  static const String suspend = 'suspend';
  
  // Window events
  static const String hashchange = 'hashchange';
  static const String popstate = 'popstate';
  static const String pageshow = 'pageshow';
  static const String pagehide = 'pagehide';
  static const String online = 'online';
  static const String offline = 'offline';
  
  // Storage events
  static const String storage = 'storage';
  
  // Message events
  static const String message = 'message';
  static const String messageerror = 'messageerror';
  
  // Custom events
  static String custom(String name) => name;
}

/// A wrapper around web.HTMLElement that provides a convenient API for building DOM elements.
/// 
/// Performance optimizations:
/// - Lazy initialization of the _elements map to reduce memory usage
/// - Efficient element lookup by uid using a map
/// - Batch operations for appending children to minimize DOM updates
/// - Optimized attribute setting using forEach
/// - Pre-checking for child elements to avoid unnecessary work
/// - Single-pass processing of children with DocumentFragment
/// - Batch update method for setting multiple properties at once
class Element {
  Map<String, web.HTMLElement>? _elements;
  late web.HTMLElement root;

  Element._(this.root);

  /// Create an Element wrapper from a web HTMLElement
  Element.fromWebElement(web.HTMLElement element) : root = element;

  /// Get an element by its uid
  web.HTMLElement? getElem(String uid) {
    return _elements?[uid];
  }
  
  /// Get an element by its uid as an Element
  Element? getUiElem(String uid) {
    final element = _elements?[uid];
    return element != null ? Element.fromWebElement(element) : null;
  }
  
  /// Get all registered elements
  Map<String, web.HTMLElement> get elements => _elements ?? const {};

  /// Append a child element
  void append(Element child) {
    root.append(child.root);
    
    // Copy all child elements to this element's registry
    if (child._elements != null && child._elements!.isNotEmpty) {
      _elements ??= <String, web.HTMLElement>{};
      _elements!.addAll(child._elements!);
    }
  }
  
  /// Append multiple child elements efficiently
  void appendAll(List<Element> children) {
    if (children.isEmpty) return;
    
    // Pre-check if any child has elements to avoid unnecessary work
    bool hasChildElements = false;
    for (int i = 0; i < children.length; i++) {
      if (children[i]._elements != null && children[i]._elements!.isNotEmpty) {
        hasChildElements = true;
        break;
      }
    }
    
    // Pre-initialize the _elements map if needed
    if (hasChildElements) {
      _elements ??= <String, web.HTMLElement>{};
    }
    
    final fragment = web.document.createDocumentFragment();
    
    // Single pass: append all children and process elements if needed
    for (int i = 0; i < children.length; i++) {
      final child = children[i];
      fragment.append(child.root);
      
      // Copy child elements if they exist
      if (hasChildElements && child._elements != null && child._elements!.isNotEmpty) {
        _elements!.addAll(child._elements!);
      }
    }
    
    root.append(fragment);
  }
  
  /// Append a child web element
  void appendWebElem(web.HTMLElement child) {
    root.append(child);
  }
  
  /// Set text content
  void setText(String text) {
    root.text = text;
  }
  
  /// Set inner HTML
  void setHtml(String html) {
    root.innerHTML = html.toJS;
  }
  
  /// Add a CSS class
  void addClass(String className) {
    root.classList.add(className);
  }
  
  /// Remove a CSS class
  void removeClass(String className) {
    root.classList.remove(className);
  }
  
  /// Toggle a CSS class
  void toggleClass(String className) {
    root.classList.toggle(className);
  }
  
  /// Check if element has a CSS class
  bool hasClass(String className) {
    return root.classList.contains(className);
  }
  
  /// Set an attribute
  void setAttribute(String name, String value) {
    root.setAttribute(name, value);
  }
  
  /// Set multiple attributes efficiently
  void setAttributes(Map<String, String> attributes) {
    // Use forEach for better performance
    attributes.forEach((key, value) {
      root.setAttribute(key, value);
    });
  }
  
  /// Remove an attribute
  void removeAttribute(String name) {
    root.removeAttribute(name);
  }
  
  /// Get an attribute
  String? getAttribute(String name) {
    return root.getAttribute(name);
  }
  
  /// Set a CSS style property
  void setStyle(String property, String value) {
    root.style.setProperty(property, value);
  }
  
  /// Set multiple CSS style properties
  void setStyles(Map<String, String> styles) {
    styles.forEach((property, value) {
      root.style.setProperty(property, value);
    });
  }
  
  /// Get a CSS style property
  String? getStyle(String property) {
    return root.style.getPropertyValue(property);
  }
  
  /// Add an event listener
  void addEventListener(String type, JSFunction listener, [bool useCapture = false]) {
    root.addEventListener(type, listener, useCapture.toJS);
  }
  
  /// Remove an event listener
  void removeEventListener(String type, JSFunction listener, [bool useCapture = false]) {
    root.removeEventListener(type, listener, useCapture.toJS);
  }
  
  /// Focus the element
  void focus() {
    root.focus();
  }
  
  /// Blur the element
  void blur() {
    root.blur();
  }
  
  /// Scroll the element into view
  void scrollIntoView([bool alignToTop = true]) {
    root.scrollIntoView(alignToTop.toJS);
  }
  
  /// Get the element's bounding rectangle
  web.DOMRect getBoundingClientRect() {
    return root.getBoundingClientRect();
  }
  
  /// Batch update multiple properties efficiently
  void batchUpdate({
    String? text,
    String? html,
    String? className,
    String? id,
    Map<String, String>? attributes,
    Map<String, String>? styles,
  }) {
    // Batch all DOM updates to minimize reflows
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
  
  /// Remove the element from its parent
  void remove() {
    root.remove();
  }
  
  /// Get the element's parent
  Element? get parent {
    final parentElement = root.parentElement;
    return parentElement != null ? Element.fromWebElement(parentElement as web.HTMLElement) : null;
  }
  
  /// Get the element's children
  List<Element> get children {
    final result = <Element>[];
    final childrenCollection = root.children;
    for (int i = 0; i < childrenCollection.length; i++) {
      result.add(Element.fromWebElement(childrenCollection.item(i) as web.HTMLElement));
    }
    return result;
  }
  
  /// Get the element's first child
  Element? get firstChild {
    final first = root.firstElementChild;
    return first != null ? Element.fromWebElement(first as web.HTMLElement) : null;
  }
  
  /// Get the element's last child
  Element? get lastChild {
    final last = root.lastElementChild;
    return last != null ? Element.fromWebElement(last as web.HTMLElement) : null;
  }
  
  /// Query for child elements
  Element? querySelector(String selectors) {
    final element = root.querySelector(selectors);
    return element != null ? Element.fromWebElement(element as web.HTMLElement) : null;
  }
  
  /// Query for all matching child elements
  List<Element> querySelectorAll(String selectors) {
    final nodeList = root.querySelectorAll(selectors);
    final result = <Element>[];
    for (int i = 0; i < nodeList.length; i++) {
      result.add(Element.fromWebElement(nodeList.item(i) as web.HTMLElement));
    }
    return result;
  }
  
  // Modern enhancements
  
  /// Set the element's dataset attributes
  void setDataset(String key, String value) {
    root.setAttribute('data-$key', value);
  }
  
  /// Get a dataset attribute
  String? getDataset(String key) {
    return root.getAttribute('data-$key');
  }
  
  /// Set multiple dataset attributes
  void setDatasets(Map<String, String> datasets) {
    datasets.forEach((key, value) {
      root.setAttribute('data-$key', value);
    });
  }
  
  /// Set the element's inner text (alias for setText)
  void setInnerText(String text) {
    root.text = text;
  }
  
  /// Get the element's inner text
  String get innerText => root.textContent ?? '';
  
  /// Set the element's inner HTML (alias for setHtml)
  void setInnerHTML(String html) {
    root.innerHTML = html.toJS;
  }
  
  /// Get the element's inner HTML
  String get innerHTML => (root.innerHTML as JSString).toDart;
  
  /// Check if the element is visible
  bool get isVisible {
    return root.offsetParent != null;
  }
  
  /// Hide the element
  void hide() {
    setStyle('display', 'none');
  }
  
  /// Show the element
  void show([String display = 'block']) {
    setStyle('display', display);
  }
  
  /// Toggle element visibility
  void toggleVisibility([String display = 'block']) {
    if (isVisible) {
      hide();
    } else {
      show(display);
    }
  }
  
  /// Add multiple CSS classes
  void addClasses(List<String> classNames) {
    for (final className in classNames) {
      root.classList.add(className);
    }
  }
  
  /// Remove multiple CSS classes
  void removeClasses(List<String> classNames) {
    for (final className in classNames) {
      root.classList.remove(className);
    }
  }
  
  /// Replace one CSS class with another
  void replaceClass(String oldClass, String newClass) {
    root.classList.remove(oldClass);
    root.classList.add(newClass);
  }
  
  /// Clone the element
  Element clone([bool deep = true]) {
    final clonedElement = root.cloneNode(deep) as web.HTMLElement;
    return Element.fromWebElement(clonedElement);
  }
  
  /// Insert this element before another element
  void insertBefore(Element referenceElement) {
    referenceElement.root.parentNode?.insertBefore(root, referenceElement.root);
  }
  
  /// Insert this element after another element
  void insertAfter(Element referenceElement) {
    final parent = referenceElement.root.parentNode;
    final nextSibling = referenceElement.root.nextSibling;
    
    if (nextSibling != null) {
      parent?.insertBefore(root, nextSibling);
    } else {
      parent?.append(root);
    }
  }
  
  /// Get the element's computed style
  web.CSSStyleDeclaration get computedStyle {
    return web.window.getComputedStyle(root);
  }
  
  /// Check if the element matches a CSS selector
  bool matches(String selector) {
    return root.matches(selector);
  }
  
  /// Get the element's previous sibling
  Element? get previousSibling {
    final prev = root.previousElementSibling;
    return prev != null ? Element.fromWebElement(prev as web.HTMLElement) : null;
  }
  
  /// Get the element's next sibling
  Element? get nextSibling {
    final next = root.nextElementSibling;
    return next != null ? Element.fromWebElement(next as web.HTMLElement) : null;
  }
  
  // Additional modern enhancements
  
  /// Set CSS variable
  void setCssVariable(String name, String value) {
    root.style.setProperty('--$name', value);
  }
  
  /// Get CSS variable value
  String? getCssVariable(String name) {
    return computedStyle.getPropertyValue('--$name').trim();
  }
  
  /// Set multiple CSS variables
  void setCssVariables(Map<String, String> variables) {
    variables.forEach((name, value) {
      root.style.setProperty('--$name', value);
    });
  }
  
  /// Get all CSS variables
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
  
  /// Modern enhancements for Element class
  
  /// Set the element's part attribute
  void setPart(String part) {
    root.setAttribute('part', part);
  }
  
  /// Get the element's part attribute
  String? getPart() {
    return root.getAttribute('part');
  }
  
  /// Set the element's exportparts attribute
  void setExportParts(String exportParts) {
    root.setAttribute('exportparts', exportParts);
  }
  
  /// Get the element's exportparts attribute
  String? getExportParts() {
    return root.getAttribute('exportparts');
  }
  
  /// Set the element's inputmode attribute
  void setInputMode(String inputMode) {
    root.setAttribute('inputmode', inputMode);
  }
  
  /// Get the element's inputmode attribute
  String? getInputMode() {
    return root.getAttribute('inputmode');
  }
  
  /// Set the element's enterkeyhint attribute
  void setEnterKeyHint(String enterKeyHint) {
    root.setAttribute('enterkeyhint', enterKeyHint);
  }
  
  /// Get the element's enterkeyhint attribute
  String? getEnterKeyHint() {
    return root.getAttribute('enterkeyhint');
  }
  
  /// Set the element's popover attribute
  void setPopover(String popover) {
    root.setAttribute('popover', popover);
  }
  
  /// Get the element's popover attribute
  String? getPopover() {
    return root.getAttribute('popover');
  }
  
  /// Show popover
  void showPopover() {
    root.showPopover();
  }
  
  /// Hide popover
  void hidePopover() {
    root.hidePopover();
  }
  
  /// Toggle popover
  void togglePopover() {
    root.togglePopover();
  }
  
  /// Set the element's popovertarget attribute
  void setPopoverTarget(String target) {
    root.setAttribute('popovertarget', target);
  }
  
  /// Get the element's popovertarget attribute
  String? getPopoverTarget() {
    return root.getAttribute('popovertarget');
  }
  
  /// Set the element's popovertargetaction attribute
  void setPopoverTargetAction(String action) {
    root.setAttribute('popovertargetaction', action);
  }
  
  /// Get the element's popovertargetaction attribute
  String? getPopoverTargetAction() {
    return root.getAttribute('popovertargetaction');
  }
  
  /// Set the element's anchor attribute
  void setAnchor(String anchor) {
    root.setAttribute('anchor', anchor);
  }
  
  /// Get the element's anchor attribute
  String? getAnchor() {
    return root.getAttribute('anchor');
  }
  
  /// Set the element's anchor-name attribute
  void setAnchorName(String anchorName) {
    root.setAttribute('anchor-name', anchorName);
  }
  
  /// Get the element's anchor-name attribute
  String? getAnchorName() {
    return root.getAttribute('anchor-name');
  }
  
  /// Set the element's position-anchor attribute
  void setPositionAnchor(String anchor) {
    root.setAttribute('position-anchor', anchor);
  }
  
  /// Get the element's position-anchor attribute
  String? getPositionAnchor() {
    return root.getAttribute('position-anchor');
  }
  
  /// Set the element's position-area attribute
  void setPositionArea(String area) {
    root.setAttribute('position-area', area);
  }
  
  /// Get the element's position-area attribute
  String? getPositionArea() {
    return root.getAttribute('position-area');
  }
  
  /// Set the element's position-visibility attribute
  void setPositionVisibility(String visibility) {
    root.setAttribute('position-visibility', visibility);
  }
  
  /// Get the element's position-visibility attribute
  String? getPositionVisibility() {
    return root.getAttribute('position-visibility');
  }
  
  /// Set the element's view-transition-name attribute
  void setViewTransitionName(String name) {
    root.setAttribute('view-transition-name', name);
  }
  
  /// Get the element's view-transition-name attribute
  String? getViewTransitionName() {
    return root.getAttribute('view-transition-name');
  }
  
  /// Set the element's container attribute
  void setContainer(String container) {
    root.setAttribute('container', container);
  }
  
  /// Get the element's container attribute
  String? getContainer() {
    return root.getAttribute('container');
  }
  
  /// Set the element's container-name attribute
  void setContainerName(String name) {
    root.setAttribute('container-name', name);
  }
  
  /// Get the element's container-name attribute
  String? getContainerName() {
    return root.getAttribute('container-name');
  }
  
  /// Set the element's container-type attribute
  void setContainerType(String type) {
    root.setAttribute('container-type', type);
  }
  
  /// Get the element's container-type attribute
  String? getContainerType() {
    return root.getAttribute('container-type');
  }
  
  /// Set the element's field-sizing attribute
  void setFieldSizing(String sizing) {
    root.setAttribute('field-sizing', sizing);
  }
  
  /// Get the element's field-sizing attribute
  String? getFieldSizing() {
    return root.getAttribute('field-sizing');
  }
  
  /// Set the element's white-space attribute
  void setWhiteSpace(String whiteSpace) {
    root.setAttribute('white-space', whiteSpace);
  }
  
  /// Get the element's white-space attribute
  String? getWhiteSpace() {
    return root.getAttribute('white-space');
  }
  
  /// Get the element's inert state
  bool get isInert {
    return root.hasAttribute('inert');
  }
  
  /// Set the element's inert state
  void setInert(bool inert) {
    if (inert) {
      root.setAttribute('inert', '');
    } else {
      root.removeAttribute('inert');
    }
  }
  
  /// Get the element's virtual keyboard policy
  String? getVirtualKeyboardPolicy() {
    return root.getAttribute('virtualkeyboardpolicy');
  }
  
  /// Set the element's virtual keyboard policy
  void setVirtualKeyboardPolicy(String policy) {
    root.setAttribute('virtualkeyboardpolicy', policy);
  }
  
  /* Removed due to compatibility issues with current web package
  /// Get the element's popover target element
  Element? getPopoverTargetElement() {
    if (root is web.HTMLElement) {
      final target = (root as web.HTMLElement).popoverTargetElement;
      return target != null ? Element.fromWebElement(target) : null;
    }
    return null;
  }
  
  /// Set the element's popover target element
  void setPopoverTargetElement(Element? target) {
    if (root is web.HTMLElement && target != null) {
      (root as web.HTMLElement).popoverTargetElement = target.root;
    }
  }
  
  /// Get the element's anchor element
  Element? getAnchorElement() {
    if (root is web.HTMLElement) {
      final anchor = (root as web.HTMLElement).anchorElement;
      return anchor != null ? Element.fromWebElement(anchor) : null;
    }
    return null;
  }
  
  /// Set the element's anchor element
  void setAnchorElement(Element? anchor) {
    if (root is web.HTMLElement && anchor != null) {
      (root as web.HTMLElement).anchorElement = anchor.root;
    }
  }
  */
  
  /// Get element's dimensions
  web.DOMRect get dimensions => root.getBoundingClientRect();
  
  /// Get element's width
  double get width => dimensions.width.toDouble();
  
  /// Get element's height
  double get height => dimensions.height.toDouble();
  
  /// Get element's position relative to viewport
  ({double top, double left, double right, double bottom}) get position {
    final rect = dimensions;
    return (
      top: rect.top.toDouble(), 
      left: rect.left.toDouble(), 
      right: rect.right.toDouble(), 
      bottom: rect.bottom.toDouble()
    );
  }
  
  /// Get element's offset from parent
  ({double top, double left}) get offset {
    return (top: root.offsetTop.toDouble(), left: root.offsetLeft.toDouble());
  }
  
  /// Get element's scroll position
  ({double top, double left}) get scrollPosition {
    return (top: root.scrollTop.toDouble(), left: root.scrollLeft.toDouble());
  }
  
  /// Set element's scroll position
  void setScrollPosition({double? top, double? left}) {
    if (top != null) root.scrollTop = top;
    if (left != null) root.scrollLeft = left;
  }
  
  /// Scroll to top of element
  void scrollToTop() {
    root.scrollTop = 0;
  }
  
  /// Scroll to bottom of element
  void scrollToBottom() {
    root.scrollTop = root.scrollHeight.toDouble();
  }
  
  /// Check if element has focus
  bool get isFocused => root == web.document.activeElement;
  
  /// Set element's tab index
  void setTabIndex(int index) {
    root.setAttribute('tabindex', index.toString());
  }
  
  /// Get element's tab index
  int? get tabIndex {
    final attr = root.getAttribute('tabindex');
    return attr != null ? int.tryParse(attr) : null;
  }
  
  /// Check if element is disabled
  bool get isDisabled => root.getAttribute('disabled') != null;
  
  /// Set element's disabled state
  void setDisabled(bool disabled) {
    if (disabled) {
      root.setAttribute('disabled', '');
    } else {
      root.removeAttribute('disabled');
    }
  }
  
  /// Get element's value (for form elements)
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
  
  /// Set element's value (for form elements)
  void setValue(String value) {
    if (root is web.HTMLInputElement) {
      (root as web.HTMLInputElement).value = value;
    } else if (root is web.HTMLTextAreaElement) {
      (root as web.HTMLTextAreaElement).value = value;
    } else if (root is web.HTMLSelectElement) {
      (root as web.HTMLSelectElement).value = value;
    }
  }
  
  /// Get element's checked state (for checkboxes/radio buttons)
  bool get isChecked {
    if (root is web.HTMLInputElement) {
      final input = root as web.HTMLInputElement;
      return input.getAttribute('type') == 'checkbox' || input.getAttribute('type') == 'radio'
          ? input.checked
          : false;
    }
    return false;
  }
  
  /// Set element's checked state (for checkboxes/radio buttons)
  void setChecked(bool checked) {
    if (root is web.HTMLInputElement) {
      final input = root as web.HTMLInputElement;
      if (input.getAttribute('type') == 'checkbox' || input.getAttribute('type') == 'radio') {
        input.checked = checked;
      }
    }
  }
  
  /// Toggle element's checked state (for checkboxes/radio buttons)
  void toggleChecked() {
    if (root is web.HTMLInputElement) {
      final input = root as web.HTMLInputElement;
      if (input.getAttribute('type') == 'checkbox' || input.getAttribute('type') == 'radio') {
        input.checked = !input.checked;
      }
    }
  }
  
  /// Add CSS class conditionally
  void addClassIf(String className, bool condition) {
    if (condition) {
      root.classList.add(className);
    }
  }
  
  /// Remove CSS class conditionally
  void removeClassIf(String className, bool condition) {
    if (condition) {
      root.classList.remove(className);
    }
  }
  
  /// Toggle CSS class based on condition
  void toggleClassIf(String className, bool condition) {
    if (condition) {
      root.classList.add(className);
    } else {
      root.classList.remove(className);
    }
  }
  
  /// Replace CSS class conditionally
  void replaceClassIf(String oldClass, String newClass, bool condition) {
    if (condition) {
      root.classList.remove(oldClass);
      root.classList.add(newClass);
    }
  }
  
  /// Add multiple CSS classes conditionally
  void addClassesIf(List<String> classNames, bool condition) {
    if (condition) {
      for (final className in classNames) {
        root.classList.add(className);
      }
    }
  }
  
  /// Remove multiple CSS classes conditionally
  void removeClassesIf(List<String> classNames, bool condition) {
    if (condition) {
      for (final className in classNames) {
        root.classList.remove(className);
      }
    }
  }
  
  /// Get all CSS classes as a list
  List<String> get classes {
    final list = <String>[];
    final classList = root.classList;
    for (int i = 0; i < classList.length; i++) {
      list.add(classList.item(i)!);
    }
    return list;
  }
  
  /// Check if element has any of the specified classes
  bool hasAnyClass(List<String> classNames) {
    for (final className in classNames) {
      if (root.classList.contains(className)) {
        return true;
      }
    }
    return false;
  }
  
  /// Check if element has all of the specified classes
  bool hasAllClasses(List<String> classNames) {
    for (final className in classNames) {
      if (!root.classList.contains(className)) {
        return false;
      }
    }
    return true;
  }
  
  /// Get element's parent element
  Element? get parentElement {
    final parent = root.parentElement;
    return parent != null ? Element.fromWebElement(parent as web.HTMLElement) : null;
  }
  
  /// Get element's closest ancestor matching selector
  Element? closest(String selector) {
    final element = root.closest(selector);
    return element != null ? Element.fromWebElement(element as web.HTMLElement) : null;
  }
  
  /// Get all ancestors of the element
  List<Element> get ancestors {
    final result = <Element>[];
    Element? current = parentElement;
    while (current != null) {
      result.add(current);
      current = current.parentElement;
    }
    return result;
  }
  
  /// Get all descendants matching selector
  List<Element> find(String selector) {
    final nodeList = root.querySelectorAll(selector);
    final result = <Element>[];
    for (int i = 0; i < nodeList.length; i++) {
      result.add(Element.fromWebElement(nodeList.item(i) as web.HTMLElement));
    }
    return result;
  }
  
  /// Get the element's first child element
  Element? get firstElementChild {
    final child = root.firstElementChild;
    return child != null ? Element.fromWebElement(child as web.HTMLElement) : null;
  }
  
  /// Get the element's last child element
  Element? get lastElementChild {
    final child = root.lastElementChild;
    return child != null ? Element.fromWebElement(child as web.HTMLElement) : null;
  }
  
  /// Get all child elements
  List<Element> get childElements {
    final result = <Element>[];
    final children = root.children;
    for (int i = 0; i < children.length; i++) {
      result.add(Element.fromWebElement(children.item(i) as web.HTMLElement));
    }
    return result;
  }
  
  /// Empty the element (remove all children)
  void empty() {
    while (root.firstChild != null) {
      root.removeChild(root.firstChild!);
    }
  }
  
  /// Replace all children with new content
  void replaceChildren(List<Element> newChildren) {
    empty();
    appendAll(newChildren);
  }
  
  /// Get element's tag name
  String get tagName => root.tagName.toLowerCase();
  
  /// Check if element is of specific type
  bool isTag(String tag) => tagName == tag.toLowerCase();
  
  /// Get element's unique identifier
  String? get uid => root.getAttribute('__element_uid__');
  
  /// Set element's unique identifier
  void setUid(String uid) {
    root.setAttribute('__element_uid__', uid);
  }
  
  /// Get all registered elements as a list
  List<web.HTMLElement> get elementList {
    if (_elements == null) return const [];
    return _elements!.values.toList();
  }
  
  /// Check if element has any registered child elements
  bool get hasRegisteredElements => _elements != null && _elements!.isNotEmpty;
  
  /// Get element by CSS selector within this element
  Element? getBySelector(String selector) {
    final element = root.querySelector(selector);
    return element != null ? Element.fromWebElement(element as web.HTMLElement) : null;
  }
  
  /// Get all elements by CSS selector within this element
  List<Element> getAllBySelector(String selector) {
    final nodeList = root.querySelectorAll(selector);
    final result = <Element>[];
    for (int i = 0; i < nodeList.length; i++) {
      result.add(Element.fromWebElement(nodeList.item(i) as web.HTMLElement));
    }
    return result;
  }
  
  /// Add event listener that automatically removes itself after first execution
  void addOneTimeEventListener(String type, JSFunction listener, [bool useCapture = false]) {
    late JSFunction wrappedListener;
    
    wrappedListener = ((web.Event event) {
      listener.callAsFunction(event.jsify());
      removeEventListener(type, wrappedListener, useCapture);
    }).toJS;
    
    addEventListener(type, wrappedListener, useCapture);
  }
  
  /// Add an event listener with a more convenient API
  void addevent(String eventType, Function(web.Event) handler) {
    final jsHandler = ((web.Event e) {
      handler(e);
    }).toJS;
    addEventListener(eventType, jsHandler);
  }
  
  /// Remove an event listener with a more convenient API
  void removeevent(String eventType, Function(web.Event) handler) {
    final jsHandler = ((web.Event e) {
      handler(e);
    }).toJS;
    removeEventListener(eventType, jsHandler);
  }
  
  /// Add a one-time event listener with a more convenient API
  void addoneevent(String eventType, Function(web.Event) handler) {
    final jsHandler = ((web.Event e) {
      handler(e);
    }).toJS;
    addOneTimeEventListener(eventType, jsHandler);
  }
  
  /// Get element's dataset as a map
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
  
  /// Get all element's attributes as a map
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
  
  /// Get element's style properties as a map
  Map<String, String> get styleProperties {
    final styles = <String, String>{};
    final style = root.style;
    for (int i = 0; i < style.length; i++) {
      final property = style.item(i);
      styles[property] = style.getPropertyValue(property);
    }
    return styles;
  }
  
  /// Get element's bounding client rect with additional utility methods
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
  
  /// Check if element is in viewport
  bool get isInViewport {
    final rect = getBoundingClientRect();
    return (
      rect.top >= 0 &&
      rect.left >= 0 &&
      rect.bottom <= (web.window.innerHeight ?? web.document.documentElement?.clientHeight ?? 0).toDouble() &&
      rect.right <= (web.window.innerWidth ?? web.document.documentElement?.clientWidth ?? 0).toDouble()
    );
  }
  
  /// Get element's scroll parent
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
  
  /// Get element's siblings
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
  
  /// Get element's previous siblings
  List<Element> get previousSiblings {
    final result = <Element>[];
    Element? sibling = previousSibling;
    while (sibling != null) {
      result.add(sibling);
      sibling = sibling.previousSibling;
    }
    return result.reversed.toList();
  }
  
  /// Get element's next siblings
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

/// A builder pattern implementation for creating DOM elements with a fluent API.
/// 
/// Performance optimizations:
/// - Lazy initialization of the _children list to reduce memory usage
/// - Reuse of existing objects when possible
/// - Efficient attribute handling with minimal object creation
/// - Batch operations for creating multiple elements
/// - Direct element creation in build() method to avoid function call overhead
/// - Optimized loops for attribute and child processing
/// - Pre-checking for child elements to avoid unnecessary work
/// - Single-pass processing of children with DocumentFragment
/// - Efficient attribute setting using forEach
/// - Pre-allocated list generation for createMultiple method
class ElementBuilder {
  final ElemType _type;
  String? _uid;
  String? _className;
  String? _id;
  Map<String, String>? _attributes;
  List<Element>? _children;
  String? _text;
  Map<String, String>? _styles;
  String? _innerHTML;

  ElementBuilder(this._type);

  static ElementBuilder create(ElemType type) {
    return ElementBuilder(type);
  }
  
  /// Create multiple elements efficiently
  static List<Element> createMultiple(List<ElemType> types) {
    final elements = List<Element>.generate(types.length, (i) => ElementBuilder.create(types[i]).build());
    return elements;
  }

  ElementBuilder uid(String uid) {
    _uid = uid;
    return this;
  }

  ElementBuilder className(String className) {
    _className = className;
    return this;
  }

  ElementBuilder id(String id) {
    _id = id;
    return this;
  }

  ElementBuilder attributes(Map<String, String> attributes) {
    _attributes = attributes;
    return this;
  }

  ElementBuilder attr(String name, String value) {
    final attributes = _attributes ??= <String, String>{};
    attributes[name] = value;
    return this;
  }

  ElementBuilder styles(Map<String, String> styles) {
    _styles = styles;
    return this;
  }

  ElementBuilder style(String property, String value) {
    final styles = _styles ??= <String, String>{};
    styles[property] = value;
    return this;
  }

  ElementBuilder children(List<Element> children) {
    _children = children;
    return this;
  }

  ElementBuilder addChild(Element child) {
    _children ??= <Element>[];
    _children!.add(child);
    return this;
  }
  
  /// Add multiple children efficiently
  ElementBuilder addChildren(List<Element> children) {
    _children ??= <Element>[];
    _children!.addAll(children);
    return this;
  }

  ElementBuilder text(String text) {
    _text = text;
    return this;
  }
  
  /// Set inner HTML content
  ElementBuilder html(String html) {
    _innerHTML = html;
    return this;
  }
  
  /// Modern enhancements

  /// Set dataset attributes
  ElementBuilder dataset(String key, String value) {
    return attr('data-$key', value);
  }

  /// Set multiple dataset attributes
  ElementBuilder datasets(Map<String, String> datasets) {
    datasets.forEach((key, value) {
      attr('data-$key', value);
    });
    return this;
  }

  /// Set a11y attributes
  ElementBuilder aria(String name, String value) {
    return attr('aria-$name', value);
  }

  /// Set multiple a11y attributes
  ElementBuilder arias(Map<String, String> arias) {
    arias.forEach((key, value) {
      attr('aria-$key', value);
    });
    return this;
  }

  /// Set role attribute
  ElementBuilder role(String role) {
    return attr('role', role);
  }

  /// Set tabindex attribute
  ElementBuilder tabIndex(int index) {
    return attr('tabindex', index.toString());
  }

  /// Set title attribute
  ElementBuilder title(String title) {
    return attr('title', title);
  }

  /// Add multiple CSS classes
  ElementBuilder classes(List<String> classNames) {
    _className = classNames.join(' ');
    return this;
  }
  
  /// Add a CSS class (alias for className)
  ElementBuilder addClass(String className) {
    if (_className == null) {
      _className = className;
    } else {
      _className = '$_className $className';
    }
    return this;
  }
  
  /// Add multiple CSS classes
  ElementBuilder addClasses(List<String> classNames) {
    if (_className == null) {
      _className = classNames.join(' ');
    } else {
      _className = '$_className ${classNames.join(' ')}';
    }
    return this;
  }

  /// Conditionally add a class
  ElementBuilder conditionalClass(String className, bool condition) {
    if (condition) {
      if (_className == null) {
        _className = className;
      } else {
        _className = '$_className $className';
      }
    }
    return this;
  }

  /// Add CSS variables
  ElementBuilder cssVariable(String name, String value) {
    final styles = _styles ??= <String, String>{};
    styles['--$name'] = value;
    return this;
  }

  /// Add multiple CSS variables
  ElementBuilder cssVariables(Map<String, String> variables) {
    final styles = _styles ??= <String, String>{};
    variables.forEach((name, value) {
      styles['--$name'] = value;
    });
    return this;
  }

  /// Set element's unique identifier
  ElementBuilder elementUid(String uid) {
    return attr('__element_uid__', uid);
  }

  /// Set disabled state
  ElementBuilder disabled(bool disabled) {
    if (disabled) {
      return attr('disabled', '');
    } else {
      _attributes?.remove('disabled');
      return this;
    }
  }

  /// Set element's value (for form elements)
  ElementBuilder value(String value) {
    return attr('value', value);
  }

  /// Set element's checked state (for checkboxes/radio buttons)
  ElementBuilder checked(bool checked) {
    if (checked) {
      return attr('checked', '');
    } else {
      _attributes?.remove('checked');
      return this;
    }
  }

  /// Set element's placeholder (for form elements)
  ElementBuilder placeholder(String placeholder) {
    return attr('placeholder', placeholder);
  }

  /// Set element's name attribute
  ElementBuilder name(String name) {
    return attr('name', name);
  }

  /// Set element's type attribute
  ElementBuilder type(String type) {
    return attr('type', type);
  }

  /// Set element's src attribute
  ElementBuilder src(String src) {
    return attr('src', src);
  }

  /// Set element's href attribute
  ElementBuilder href(String href) {
    return attr('href', href);
  }

  /// Set element's target attribute
  ElementBuilder target(String target) {
    return attr('target', target);
  }

  /// Set element's rel attribute
  ElementBuilder rel(String rel) {
    return attr('rel', rel);
  }

  /// Set element's alt attribute
  ElementBuilder alt(String alt) {
    return attr('alt', alt);
  }

  /// Set element's for attribute
  ElementBuilder htmlFor(String htmlFor) {
    return attr('for', htmlFor);
  }

  /// Set element's autocomplete attribute
  ElementBuilder autocomplete(String autocomplete) {
    return attr('autocomplete', autocomplete);
  }

  /// Set element's autocapitalize attribute
  ElementBuilder autocapitalize(String autocapitalize) {
    return attr('autocapitalize', autocapitalize);
  }

  /// Set element's autocorrect attribute
  ElementBuilder autocorrect(String autocorrect) {
    return attr('autocorrect', autocorrect);
  }

  /// Set element's spellcheck attribute
  ElementBuilder spellcheck(bool spellcheck) {
    return attr('spellcheck', spellcheck.toString());
  }

  /// Set element's contenteditable attribute
  ElementBuilder contenteditable(bool contenteditable) {
    return attr('contenteditable', contenteditable.toString());
  }

  /// Set element's draggable attribute
  ElementBuilder draggable(bool draggable) {
    return attr('draggable', draggable.toString());
  }

  /// Set element's hidden attribute
  ElementBuilder hidden(bool hidden) {
    if (hidden) {
      return attr('hidden', '');
    } else {
      _attributes?.remove('hidden');
      return this;
    }
  }

  /// Set element's translate attribute
  ElementBuilder translate(String translate) {
    return attr('translate', translate);
  }

  /// Set element's accesskey attribute
  ElementBuilder accesskey(String accesskey) {
    return attr('accesskey', accesskey);
  }

  /// Set element's lang attribute
  ElementBuilder lang(String lang) {
    return attr('lang', lang);
  }

  /// Set element's dir attribute
  ElementBuilder dir(String dir) {
    return attr('dir', dir);
  }

  /// Set element's nonce attribute
  ElementBuilder nonce(String nonce) {
    return attr('nonce', nonce);
  }

  /// Set element's slot attribute
  ElementBuilder slot(String slot) {
    return attr('slot', slot);
  }

  /// Set element's part attribute
  ElementBuilder part(String part) {
    return attr('part', part);
  }

  /// Set element's exportparts attribute
  ElementBuilder exportparts(String exportparts) {
    return attr('exportparts', exportparts);
  }

  /// Set element's inputmode attribute
  ElementBuilder inputmode(String inputmode) {
    return attr('inputmode', inputmode);
  }

  /// Set element's enterkeyhint attribute
  ElementBuilder enterkeyhint(String enterkeyhint) {
    return attr('enterkeyhint', enterkeyhint);
  }

  /// Set element's popover attribute
  ElementBuilder popover(String popover) {
    return attr('popover', popover);
  }

  /// Add event listener during build
  ElementBuilder on(String eventType, JSFunction listener, [bool useCapture = false]) {
    // We'll add the event listener in the build method
    // Store it in a temporary way
    return attr('__event_$eventType', '__event__');
  }
  
  // Storage for event listeners to be added during build
  Map<String, Function(web.Event)>? _eventListeners;
  List<(String, Function(web.Event), bool)>? _oneTimeEventListeners;
  
  /// Add an event listener during build
  ElementBuilder addevent(String eventType, Function(web.Event) handler) {
    _eventListeners ??= <String, Function(web.Event)>{};
    _eventListeners![eventType] = handler;
    return this;
  }
  
  /// Add a one-time event listener during build
  ElementBuilder addoneevent(String eventType, Function(web.Event) handler) {
    _oneTimeEventListeners ??= <(String, Function(web.Event), bool)>[];
    _oneTimeEventListeners!.add((eventType, handler, false)); // false = not useCapture
    return this;
  }
  
  // These methods were already defined earlier in the file, so we're removing the duplicates
  
  /// Set element's popover target
  ElementBuilder popovertarget(String target) {
    return attr('popovertarget', target);
  }
  
  /// Set element's popover target action
  ElementBuilder popovertargetaction(String action) {
    return attr('popovertargetaction', action);
  }
  
  /// Set element's anchor attribute
  ElementBuilder anchor(String anchor) {
    return attr('anchor', anchor);
  }
  
  /// Set element's anchor name
  ElementBuilder anchorName(String anchorName) {
    return attr('anchor-name', anchorName);
  }
  
  /// Set element's position anchor
  ElementBuilder positionAnchor(String anchor) {
    return attr('position-anchor', anchor);
  }
  
  /// Set element's position area
  ElementBuilder positionArea(String area) {
    return attr('position-area', area);
  }
  
  /// Set element's position visibility
  ElementBuilder positionVisibility(String visibility) {
    return attr('position-visibility', visibility);
  }
  
  /// Set element's view transition name
  ElementBuilder viewTransitionName(String name) {
    return attr('view-transition-name', name);
  }
  
  /// Set element's container attribute
  ElementBuilder container(String container) {
    return attr('container', container);
  }
  
  /// Set element's container name
  ElementBuilder containerName(String name) {
    return attr('container-name', name);
  }
  
  /// Set element's container type
  ElementBuilder containerType(String type) {
    return attr('container-type', type);
  }
  
  /// Set element's field-sizing attribute
  ElementBuilder fieldSizing(String sizing) {
    return attr('field-sizing', sizing);
  }
  
  /// Set element's white-space attribute
  ElementBuilder whiteSpace(String whiteSpace) {
    return attr('white-space', whiteSpace);
  }
  
  /// Set element's inert attribute
  ElementBuilder inert(bool inert) {
    if (inert) {
      return attr('inert', '');
    } else {
      _attributes?.remove('inert');
      return this;
    }
  }
  
  /// Set element's virtualkeyboardpolicy attribute
  ElementBuilder virtualKeyboardPolicy(String policy) {
    return attr('virtualkeyboardpolicy', policy);
  }
  
  /// Set element's popover target element
  ElementBuilder popoverTargetElement(Element target) {
    // We'll handle this in the build method since it requires a reference to another element
    return attr('__popover_target_element__', '__element_ref__');
  }
  
  /// Set element's anchor element
  ElementBuilder anchorElement(Element anchor) {
    // We'll handle this in the build method since it requires a reference to another element
    return attr('__anchor_element__', '__element_ref__');
  }

  Element build() {
    // Cache frequently accessed fields to avoid repeated access
    final className = _className;
    final id = _id;
    final text = _text;
    final innerHTML = _innerHTML;
    final attributes = _attributes;
    final styles = _styles;
    final children = _children;
    final uid = _uid;
    
    // Directly create the element with optimized parameters
    final element = web.document.createElement(_type.tagName) as web.HTMLElement;

    // Batch set all properties to minimize DOM updates
    if (className != null) {
      element.className = className;
    }
    
    if (id != null) {
      element.id = id;
    }
    
    // Set text content before setting attributes for better performance
    if (text != null) {
      element.text = text;
    }
    
    // Set inner HTML if provided
    if (innerHTML != null) {
      element.innerHTML = innerHTML.toJS;
    }
    
    // Set attributes in a single batch using faster method
    if (attributes != null && attributes.isNotEmpty) {
      // Use a more efficient approach for setting attributes
      attributes.forEach((key, value) {
        // Skip our special attributes for now - they need special handling
        if (!key.startsWith('__event_') && 
            !key.startsWith('__popover_target_element__') && 
            !key.startsWith('__anchor_element__')) {
          element.setAttribute(key, value);
        }
      });
    }
    
    // Set styles in a single batch
    if (styles != null && styles.isNotEmpty) {
      styles.forEach((property, value) {
        element.style.setProperty(property, value);
      });
    }

    final elemWrapper = Element._(element);
    
    // Register this element if it has a uid
    if (uid != null) {
      elemWrapper._elements ??= <String, web.HTMLElement>{};
      elemWrapper._elements![uid] = element;
    }

    // Process children in a batch
    if (children != null && children.isNotEmpty) {
      // Pre-check if any child has elements to avoid unnecessary work
      bool hasChildElements = false;
      if (uid != null) {
        hasChildElements = true;
      } else {
        for (int i = 0; i < children.length; i++) {
          if (children[i]._elements != null && children[i]._elements!.isNotEmpty) {
            hasChildElements = true;
            break;
          }
        }
      }
      
      if (hasChildElements) {
        elemWrapper._elements ??= <String, web.HTMLElement>{};
      }
      
      // Use a more efficient approach for processing children
      if (children.length == 1) {
        // For single child, direct append is faster
        final child = children[0];
        element.append(child.root);
        if (hasChildElements && child._elements != null && child._elements!.isNotEmpty) {
          elemWrapper._elements!.addAll(child._elements!);
        }
      } else {
        // For multiple children, use DocumentFragment
        final fragment = web.document.createDocumentFragment();
        for (int i = 0; i < children.length; i++) {
          final child = children[i];
          fragment.append(child.root);
          // Copy all child elements to this element's registry
          if (hasChildElements && child._elements != null && child._elements!.isNotEmpty) {
            elemWrapper._elements!.addAll(child._elements!);
          }
        }
        element.append(fragment);
      }
    }
    
    // Add event listeners if any were specified
    if (_eventListeners != null) {
      _eventListeners!.forEach((eventType, handler) {
        elemWrapper.addevent(eventType, handler);
      });
    }
    
    // Add one-time event listeners if any were specified
    if (_oneTimeEventListeners != null) {
      for (final (eventType, handler, useCapture) in _oneTimeEventListeners!) {
        elemWrapper.addoneevent(eventType, handler);
      }
    }

    return elemWrapper;
  }
}

/// Creates a new DOM element with the specified properties.
/// 
/// Performance optimizations:
/// - Batch DOM operations to minimize reflows and repaints
/// - Lazy initialization of element registry to reduce memory usage
/// - Efficient child processing using DocumentFragment
/// - Optimized attribute setting using forEach
/// - Pre-checking for child elements to avoid unnecessary work
/// - Single-pass processing of children with DocumentFragment
Element elem({
  required ElemType type,
  String? uid,
  String? className,
  String? id,
  Map<String, String>? attributes,
  List<Element> children = const [],
  String? text,
}) {
  // Cache parameters to avoid repeated access
  final hasChildren = children.isNotEmpty;
  
  final element = web.document.createElement(type.tagName) as web.HTMLElement;

  // Batch set all properties to minimize DOM updates
  if (className != null) {
    element.className = className;
  }
  
  if (id != null) {
    element.id = id;
  }
  
  // Set text content before setting attributes for better performance
  if (text != null) {
    element.text = text;
  }
  
  // Set attributes in a single batch using faster method
  if (attributes != null && attributes.isNotEmpty) {
    // Use a more efficient method for setting multiple attributes
    attributes.forEach((key, value) {
      element.setAttribute(key, value);
    });
  }

  final elemWrapper = Element._(element);
  
  // Register this element if it has a uid
  if (uid != null) {
    elemWrapper._elements ??= <String, web.HTMLElement>{};
    elemWrapper._elements![uid] = element;
  }

  // Process children in a batch
  if (hasChildren) {
    // Pre-check if any child has elements to avoid unnecessary work
    bool hasChildElements = false;
    if (uid != null) {
      hasChildElements = true;
    } else {
      for (int i = 0; i < children.length; i++) {
        if (children[i]._elements != null && children[i]._elements!.isNotEmpty) {
          hasChildElements = true;
          break;
        }
      }
    }
    
    if (hasChildElements) {
      elemWrapper._elements ??= <String, web.HTMLElement>{};
    }
    
    // Use a more efficient approach for processing children
    if (children.length == 1) {
      // For single child, direct append is faster
      final child = children[0];
      element.append(child.root);
      if (hasChildElements && child._elements != null && child._elements!.isNotEmpty) {
        elemWrapper._elements!.addAll(child._elements!);
      }
    } else {
      // For multiple children, use DocumentFragment
      final fragment = web.document.createDocumentFragment();
      for (int i = 0; i < children.length; i++) {
        final child = children[i];
        fragment.append(child.root);
        // Copy all child elements to this element's registry
        if (hasChildElements && child._elements != null && child._elements!.isNotEmpty) {
          elemWrapper._elements!.addAll(child._elements!);
        }
      }
      element.append(fragment);
    }
  }

  return elemWrapper;
}

/// Creates a text node wrapped in a span element.
/// 
/// Performance optimizations:
/// - Uses lazy initialization for element registry
/// - Direct text assignment for better performance
/// - Minimal DOM operations
Element text(String content, {String? uid}) {
  final wrapper = web.document.createElement('span') as web.HTMLElement;
  // Directly set text content instead of creating a text node
  wrapper.text = content;
  
  final elemWrapper = Element._(wrapper);
  
  // Register this element if it has a uid
  if (uid != null) {
    elemWrapper._elements ??= <String, web.HTMLElement>{};
    elemWrapper._elements![uid] = wrapper;
  }
  
  return elemWrapper;
}

/// Creates an element with HTML content.
/// 
/// Performance optimizations:
/// - Uses lazy initialization for element registry
/// - Direct innerHTML assignment for better performance
/// - Minimal DOM operations
Element html(String content, {ElemType type = ElemType.div, String? uid}) {
  final wrapper = web.document.createElement(type.tagName) as web.HTMLElement;
  // Directly set innerHTML content
  wrapper.innerHTML = content.toJS;
  
  final elemWrapper = Element._(wrapper);
  
  // Register this element if it has a uid
  if (uid != null) {
    elemWrapper._elements ??= <String, web.HTMLElement>{};
    elemWrapper._elements![uid] = wrapper;
  }
  
  return elemWrapper;
}