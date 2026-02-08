class BackgroundRepeat {
  final String value;
  
  const BackgroundRepeat._(this.value);
  
  static const repeat = BackgroundRepeat._('repeat');
  static const repeatX = BackgroundRepeat._('repeat-x');
  static const repeatY = BackgroundRepeat._('repeat-y');
  static const noRepeat = BackgroundRepeat._('no-repeat');
  static const space = BackgroundRepeat._('space');
  static const round = BackgroundRepeat._('round');
}

class BackgroundSize {
  final String value;
  
  const BackgroundSize._(this.value);
  
  static const cover = BackgroundSize._('cover');
  static const contain = BackgroundSize._('contain');
  static const auto = BackgroundSize._('auto');
  
  static BackgroundSize custom(String width, [String? height]) {
    return BackgroundSize._('$width${height != null ? ' $height' : ''}');
  }
}

class BackgroundPosition {
  final String value;
  
  const BackgroundPosition._(this.value);
  
  static const leftTop = BackgroundPosition._('left top');
  static const leftCenter = BackgroundPosition._('left center');
  static const leftBottom = BackgroundPosition._('left bottom');
  static const rightTop = BackgroundPosition._('right top');
  static const rightCenter = BackgroundPosition._('right center');
  static const rightBottom = BackgroundPosition._('right bottom');
  static const centerTop = BackgroundPosition._('center top');
  static const centerCenter = BackgroundPosition._('center center');
  static const centerBottom = BackgroundPosition._('center bottom');
}
