import 'package:web/web.dart' as web;
import 'dart:js_interop';
import 'element_types.dart';
import 'element_wrapper.dart';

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
  
  ElementBuilder addChildren(List<Element> children) {
    _children ??= <Element>[];
    _children!.addAll(children);
    return this;
  }

  ElementBuilder text(String text) {
    _text = text;
    return this;
  }
  
  ElementBuilder html(String html) {
    _innerHTML = html;
    return this;
  }
  
  ElementBuilder dataset(String key, String value) {
    return attr('data-$key', value);
  }

  ElementBuilder datasets(Map<String, String> datasets) {
    datasets.forEach((key, value) {
      attr('data-$key', value);
    });
    return this;
  }

  ElementBuilder aria(String name, String value) {
    return attr('aria-$name', value);
  }

  ElementBuilder arias(Map<String, String> arias) {
    arias.forEach((key, value) {
      attr('aria-$key', value);
    });
    return this;
  }

  ElementBuilder role(String role) {
    return attr('role', role);
  }

  ElementBuilder tabIndex(int index) {
    return attr('tabindex', index.toString());
  }

  ElementBuilder title(String title) {
    return attr('title', title);
  }

  ElementBuilder classes(List<String> classNames) {
    _className = classNames.join(' ');
    return this;
  }
  
  ElementBuilder addClass(String className) {
    if (_className == null) {
      _className = className;
    } else {
      _className = '$_className $className';
    }
    return this;
  }
  
  ElementBuilder addClasses(List<String> classNames) {
    if (_className == null) {
      _className = classNames.join(' ');
    } else {
      _className = '$_className ${classNames.join(' ')}';
    }
    return this;
  }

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

  ElementBuilder cssVariable(String name, String value) {
    final styles = _styles ??= <String, String>{};
    styles['--$name'] = value;
    return this;
  }

  ElementBuilder cssVariables(Map<String, String> variables) {
    final styles = _styles ??= <String, String>{};
    variables.forEach((name, value) {
      styles['--$name'] = value;
    });
    return this;
  }

  ElementBuilder elementUid(String uid) {
    return attr('__element_uid__', uid);
  }

  ElementBuilder disabled(bool disabled) {
    if (disabled) {
      return attr('disabled', '');
    } else {
      _attributes?.remove('disabled');
      return this;
    }
  }

  ElementBuilder value(String value) {
    return attr('value', value);
  }

  ElementBuilder checked(bool checked) {
    if (checked) {
      return attr('checked', '');
    } else {
      _attributes?.remove('checked');
      return this;
    }
  }

  ElementBuilder placeholder(String placeholder) {
    return attr('placeholder', placeholder);
  }

  ElementBuilder name(String name) {
    return attr('name', name);
  }

  ElementBuilder type(String type) {
    return attr('type', type);
  }

  ElementBuilder src(String src) {
    return attr('src', src);
  }

  ElementBuilder href(String href) {
    return attr('href', href);
  }

  ElementBuilder target(String target) {
    return attr('target', target);
  }

  ElementBuilder rel(String rel) {
    return attr('rel', rel);
  }

  ElementBuilder alt(String alt) {
    return attr('alt', alt);
  }

  ElementBuilder htmlFor(String htmlFor) {
    return attr('for', htmlFor);
  }

  ElementBuilder autocomplete(String autocomplete) {
    return attr('autocomplete', autocomplete);
  }

  ElementBuilder autocapitalize(String autocapitalize) {
    return attr('autocapitalize', autocapitalize);
  }

  ElementBuilder autocorrect(String autocorrect) {
    return attr('autocorrect', autocorrect);
  }

  ElementBuilder spellcheck(bool spellcheck) {
    return attr('spellcheck', spellcheck.toString());
  }

  ElementBuilder contenteditable(bool contenteditable) {
    return attr('contenteditable', contenteditable.toString());
  }

  ElementBuilder draggable(bool draggable) {
    return attr('draggable', draggable.toString());
  }

  ElementBuilder hidden(bool hidden) {
    if (hidden) {
      return attr('hidden', '');
    } else {
      _attributes?.remove('hidden');
      return this;
    }
  }

  ElementBuilder translate(String translate) {
    return attr('translate', translate);
  }

  ElementBuilder accesskey(String accesskey) {
    return attr('accesskey', accesskey);
  }

  ElementBuilder lang(String lang) {
    return attr('lang', lang);
  }

  ElementBuilder dir(String dir) {
    return attr('dir', dir);
  }

  ElementBuilder nonce(String nonce) {
    return attr('nonce', nonce);
  }

  ElementBuilder slot(String slot) {
    return attr('slot', slot);
  }

  ElementBuilder part(String part) {
    return attr('part', part);
  }

  ElementBuilder exportparts(String exportparts) {
    return attr('exportparts', exportparts);
  }

  ElementBuilder inputmode(String inputmode) {
    return attr('inputmode', inputmode);
  }

  ElementBuilder enterkeyhint(String enterkeyhint) {
    return attr('enterkeyhint', enterkeyhint);
  }

  ElementBuilder popover(String popover) {
    return attr('popover', popover);
  }

  ElementBuilder on(String eventType, JSFunction listener, [bool useCapture = false]) {
    return attr('__event_$eventType', '__event__');
  }
  
  Map<String, Function(web.Event)>? _eventListeners;
  List<(String, Function(web.Event), bool)>? _oneTimeEventListeners;
  
  ElementBuilder addevent(String eventType, Function(web.Event) handler) {
    _eventListeners ??= <String, Function(web.Event)>{};
    _eventListeners![eventType] = handler;
    return this;
  }
  
  ElementBuilder addoneevent(String eventType, Function(web.Event) handler) {
    _oneTimeEventListeners ??= <(String, Function(web.Event), bool)>[];
    _oneTimeEventListeners!.add((eventType, handler, false));
    return this;
  }
  
  ElementBuilder popovertarget(String target) {
    return attr('popovertarget', target);
  }
  
  ElementBuilder popovertargetaction(String action) {
    return attr('popovertargetaction', action);
  }
  
  ElementBuilder anchor(String anchor) {
    return attr('anchor', anchor);
  }
  
  ElementBuilder anchorName(String anchorName) {
    return attr('anchor-name', anchorName);
  }
  
  ElementBuilder positionAnchor(String anchor) {
    return attr('position-anchor', anchor);
  }
  
  ElementBuilder positionArea(String area) {
    return attr('position-area', area);
  }
  
  ElementBuilder positionVisibility(String visibility) {
    return attr('position-visibility', visibility);
  }
  
  ElementBuilder viewTransitionName(String name) {
    return attr('view-transition-name', name);
  }
  
  ElementBuilder container(String container) {
    return attr('container', container);
  }
  
  ElementBuilder containerName(String name) {
    return attr('container-name', name);
  }
  
  ElementBuilder containerType(String type) {
    return attr('container-type', type);
  }
  
  ElementBuilder fieldSizing(String sizing) {
    return attr('field-sizing', sizing);
  }
  
  ElementBuilder whiteSpace(String whiteSpace) {
    return attr('white-space', whiteSpace);
  }
  
  ElementBuilder inert(bool inert) {
    if (inert) {
      return attr('inert', '');
    } else {
      _attributes?.remove('inert');
      return this;
    }
  }
  
  ElementBuilder virtualKeyboardPolicy(String policy) {
    return attr('virtualkeyboardpolicy', policy);
  }
  
  ElementBuilder popoverTargetElement(Element target) {
    return attr('__popover_target_element__', '__element_ref__');
  }
  
  ElementBuilder anchorElement(Element anchor) {
    return attr('__anchor_element__', '__element_ref__');
  }

  Element build() {
    final className = _className;
    final id = _id;
    final text = _text;
    final innerHTML = _innerHTML;
    final attributes = _attributes;
    final styles = _styles;
    final children = _children;
    final uid = _uid;
    
    final element = web.document.createElement(_type.tagName) as web.HTMLElement;

    if (className != null) {
      element.className = className;
    }
    
    if (id != null) {
      element.id = id;
    }
    
    if (text != null) {
      element.textContent = text;
    }
    
    if (innerHTML != null) {
      element.innerHTML = innerHTML.toJS;
    }
    
    if (attributes != null && attributes.isNotEmpty) {
      attributes.forEach((key, value) {
        if (!key.startsWith('__event_') && 
            !key.startsWith('__popover_target_element__') && 
            !key.startsWith('__anchor_element__')) {
          element.setAttribute(key, value);
        }
      });
    }
    
    if (styles != null && styles.isNotEmpty) {
      styles.forEach((property, value) {
        element.style.setProperty(property, value);
      });
    }

    final elemWrapper = Element.fromHtmlElement(element, uid: uid);
    
    if (uid != null) {
      elemWrapper.setElementUid(uid, element);
    }

    if (children != null && children.isNotEmpty) {
      bool hasChildElements = false;
      if (uid != null) {
        hasChildElements = true;
      } else {
        for (int i = 0; i < children.length; i++) {
          if (children[i].elements.isNotEmpty) {
            hasChildElements = true;
            break;
          }
        }
      }
      
      if (children.length == 1) {
        final child = children[0];
        element.appendChild(child.root);
        if (hasChildElements && child.elements.isNotEmpty) {
          elemWrapper.addElements(child.elements);
        }
      } else {
        final fragment = web.document.createDocumentFragment();
        for (int i = 0; i < children.length; i++) {
          final child = children[i];
          fragment.appendChild(child.root);
          if (hasChildElements && child.elements.isNotEmpty) {
            elemWrapper.addElements(child.elements);
          }
        }
        element.appendChild(fragment);
      }
    }
    
    if (_eventListeners != null) {
      _eventListeners!.forEach((eventType, handler) {
        elemWrapper.addevent(eventType, handler);
      });
    }
    
    if (_oneTimeEventListeners != null) {
      for (final (eventType, handler, useCapture) in _oneTimeEventListeners!) {
        elemWrapper.addoneevent(eventType, handler);
      }
    }

    return elemWrapper;
  }
}
