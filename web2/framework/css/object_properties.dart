class ObjectFit {
  final String value;
  
  const ObjectFit._(this.value);
  
  static const fill = ObjectFit._('fill');
  static const contain = ObjectFit._('contain');
  static const cover = ObjectFit._('cover');
  static const none = ObjectFit._('none');
  static const scaleDown = ObjectFit._('scale-down');
}

class ObjectPosition {
  final String value;
  
  const ObjectPosition._(this.value);
  
  static const leftTop = ObjectPosition._('left top');
  static const leftCenter = ObjectPosition._('left center');
  static const leftBottom = ObjectPosition._('left bottom');
  static const rightTop = ObjectPosition._('right top');
  static const rightCenter = ObjectPosition._('right center');
  static const rightBottom = ObjectPosition._('right bottom');
  static const centerTop = ObjectPosition._('center top');
  static const centerCenter = ObjectPosition._('center center');
  static const centerBottom = ObjectPosition._('center bottom');
}
