import 'package:web/web.dart' as web;
import 'dart:js_interop';
import 'element_types.dart';
import 'element_wrapper.dart';

Element elem({
  required ElemType type,
  String? uid,
  String? className,
  String? id,
  Map<String, String>? attributes,
  List<Element> children = const [],
  String? text,
}) {
  final hasChildren = children.isNotEmpty;
  
  final element = web.document.createElement(type.tagName) as web.HTMLElement;

  if (className != null) {
    element.className = className;
  }
  
  if (id != null) {
    element.id = id;
  }
  
  if (text != null) {
    element.textContent = text;
  }
  
  if (attributes != null && attributes.isNotEmpty) {
    attributes.forEach((key, value) {
      element.setAttribute(key, value);
    });
  }

  final elemWrapper = Element.fromHtmlElement(element, uid: uid);

  if (hasChildren) {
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

  return elemWrapper;
}

Element text(String content, {String? uid}) {
  final wrapper = web.document.createElement('span') as web.HTMLElement;
  wrapper.textContent = content;
  
  final elemWrapper = Element.fromHtmlElement(wrapper, uid: uid);
  
  return elemWrapper;
}

Element html(String content, {ElemType type = ElemType.div, String? uid}) {
  final wrapper = web.document.createElement(type.tagName) as web.HTMLElement;
  wrapper.innerHTML = content.toJS;
  
  final elemWrapper = Element.fromHtmlElement(wrapper, uid: uid);
  
  return elemWrapper;
}
