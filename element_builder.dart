import 'package:web/web.dart' as web;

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
    root.innerHTML = html;
  }
  
  /// Add a CSS class
  void addClass(String className) {
    root.classList.add(className);
  }
  
  /// Remove a CSS class
  void removeClass(String className) {
    root.classList.remove(className);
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
  
  /// Get an attribute
  String? getAttribute(String name) {
    return root.getAttribute(name);
  }
  
  /// Batch update multiple properties efficiently
  void batchUpdate({
    String? text,
    String? html,
    String? className,
    String? id,
    Map<String, String>? attributes,
  }) {
    // Batch all DOM updates to minimize reflows
    if (text != null) {
      root.text = text;
    }
    
    if (html != null) {
      root.innerHTML = html;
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
    return text(html); // Reuse text method but for HTML content
  }

  Element build() {
    // Cache frequently accessed fields to avoid repeated access
    final className = _className;
    final id = _id;
    final text = _text;
    final attributes = _attributes;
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
    
    // Set attributes in a single batch using faster method
    if (attributes != null && attributes.isNotEmpty) {
      // Use a more efficient approach for setting attributes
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
  wrapper.innerHTML = content;
  
  final elemWrapper = Element._(wrapper);
  
  // Register this element if it has a uid
  if (uid != null) {
    elemWrapper._elements ??= <String, web.HTMLElement>{};
    elemWrapper._elements![uid] = wrapper;
  }
  
  return elemWrapper;
}