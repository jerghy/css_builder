class Cursor {
  final String value;
  
  const Cursor._(this.value);
  
  static const pointer = Cursor._('pointer');
  static const defaultCursor = Cursor._('default');
  static const text = Cursor._('text');
  static const grab = Cursor._('grab');
  static const grabbing = Cursor._('grabbing');
  static const move = Cursor._('move');
  static const notAllowed = Cursor._('not-allowed');
  static const zoomIn = Cursor._('zoom-in');
  static const zoomOut = Cursor._('zoom-out');
}

class UserSelect {
  final String value;
  
  const UserSelect._(this.value);
  
  static const auto = UserSelect._('auto');
  static const text = UserSelect._('text');
  static const none = UserSelect._('none');
  static const contain = UserSelect._('contain');
  static const all = UserSelect._('all');
}

class TouchAction {
  final String value;
  
  const TouchAction._(this.value);
  
  static const auto = TouchAction._('auto');
  static const none = TouchAction._('none');
  static const panX = TouchAction._('pan-x');
  static const panY = TouchAction._('pan-y');
  static const panLeft = TouchAction._('pan-left');
  static const panRight = TouchAction._('pan-right');
  static const panUp = TouchAction._('pan-up');
  static const panDown = TouchAction._('pan-down');
  static const pinchZoom = TouchAction._('pinch-zoom');
  static const manipulation = TouchAction._('manipulation');
}

class PointerEvents {
  final String value;
  
  const PointerEvents._(this.value);
  
  static const auto = PointerEvents._('auto');
  static const none = PointerEvents._('none');
  static const visiblePainted = PointerEvents._('visiblePainted');
  static const visibleFill = PointerEvents._('visibleFill');
  static const visibleStroke = PointerEvents._('visibleStroke');
  static const visible = PointerEvents._('visible');
  static const painted = PointerEvents._('painted');
  static const fill = PointerEvents._('fill');
  static const stroke = PointerEvents._('stroke');
  static const all = PointerEvents._('all');
}

class Resize {
  final String value;
  
  const Resize._(this.value);
  
  static const none = Resize._('none');
  static const both = Resize._('both');
  static const horizontal = Resize._('horizontal');
  static const vertical = Resize._('vertical');
  static const block = Resize._('block');
  static const inline = Resize._('inline');
}

class Contain {
  final String value;
  
  const Contain._(this.value);
  
  static const none = Contain._('none');
  static const strict = Contain._('strict');
  static const content = Contain._('content');
  static const size = Contain._('size');
  static const layout = Contain._('layout');
  static const style = Contain._('style');
  static const paint = Contain._('paint');
  static Contain custom(String value) => Contain._(value);
}

class ContentVisibility {
  final String value;
  
  const ContentVisibility._(this.value);
  
  static const visible = ContentVisibility._('visible');
  static const auto = ContentVisibility._('auto');
  static const hidden = ContentVisibility._('hidden');
}

class WillChange {
  final String value;
  
  const WillChange._(this.value);
  
  static const auto = WillChange._('auto');
  static const scrollPosition = WillChange._('scroll-position');
  static const contents = WillChange._('contents');
  static WillChange custom(String properties) => WillChange._(properties);
}
