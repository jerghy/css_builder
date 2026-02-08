class Padding {
  final String value;
  
  const Padding._(this.value);
  
  static Padding symmetric({String? vertical, String? horizontal}) {
    if (vertical != null && horizontal != null) {
      return Padding._('$vertical $horizontal');
    } else if (vertical != null) {
      return Padding._('$vertical');
    } else if (horizontal != null) {
      return Padding._('0 $horizontal');
    }
    return Padding._('0');
  }
  
  static Padding all(String value) {
    return Padding._(value);
  }
  
  static Padding only({String? top, String? right, String? bottom, String? left}) {
    final t = top ?? '0';
    final r = right ?? '0';
    final b = bottom ?? '0';
    final l = left ?? '0';
    return Padding._('$t $r $b $l');
  }
}

class Margin {
  final String value;
  
  const Margin._(this.value);
  
  static Margin symmetric({String? vertical, String? horizontal}) {
    if (vertical != null && horizontal != null) {
      return Margin._('$vertical $horizontal');
    } else if (vertical != null) {
      return Margin._('$vertical');
    } else if (horizontal != null) {
      return Margin._('0 $horizontal');
    }
    return Margin._('0');
  }
  
  static Margin all(String value) {
    return Margin._(value);
  }
  
  static Margin only({String? top, String? right, String? bottom, String? left}) {
    final t = top ?? '0';
    final r = right ?? '0';
    final b = bottom ?? '0';
    final l = left ?? '0';
    return Margin._('$t $r $b $l');
  }
}

class Border {
  final String value;
  
  const Border._(this.value);
  
  static const unset = Border._('unset');
  
  static Border solid({String? color, String? width}) {
    return Border._('${width ?? '1px'} solid ${color ?? '#000'}');
  }
  
  static Border dashed({String? color, String? width}) {
    return Border._('${width ?? '1px'} dashed ${color ?? '#000'}');
  }
  
  static Border dotted({String? color, String? width}) {
    return Border._('${width ?? '1px'} dotted ${color ?? '#000'}');
  }
  
  static Border none() {
    return Border._('none');
  }
}

class BorderRadius {
  final String value;
  
  const BorderRadius._(this.value);
  
  static BorderRadius all(Radius radius) {
    return BorderRadius._(radius.value);
  }
  
  static BorderRadius only({Radius? topLeft, Radius? topRight, Radius? bottomLeft, Radius? bottomRight}) {
    if (topLeft != null && 
        topRight != null && 
        bottomLeft != null && 
        bottomRight != null &&
        topLeft.value == topRight.value &&
        topRight.value == bottomLeft.value &&
        bottomLeft.value == bottomRight.value) {
      return BorderRadius._(topLeft.value);
    }
    
    final tl = topLeft?.value ?? '0';
    final tr = topRight?.value ?? '0';
    final br = bottomRight?.value ?? '0';
    final bl = bottomLeft?.value ?? '0';
    
    if (tl == tr && bl == br) {
      if (tl == bl) {
        return BorderRadius._(tl);
      } else {
        return BorderRadius._('$tl $bl');
      }
    }
    
    return BorderRadius._('$tl $tr $br $bl');
  }
}

class Radius {
  final String value;
  
  const Radius._(this.value);
  
  static Radius circular(String value) {
    return Radius._(value);
  }
}

class BoxSizing {
  final String value;
  
  const BoxSizing._(this.value);
  
  static const borderBox = BoxSizing._('border-box');
  static const contentBox = BoxSizing._('content-box');
}

class Overflow {
  final String value;
  
  const Overflow._(this.value);
  
  static const visible = Overflow._('visible');
  static const hidden = Overflow._('hidden');
  static const scroll = Overflow._('scroll');
  static const auto = Overflow._('auto');
  
  static Overflow both(Overflow value) {
    return Overflow._('${value.value} ${value.value}');
  }
  
  static Overflow xy(Overflow x, Overflow y) {
    return Overflow._('${x.value} ${y.value}');
  }
}
