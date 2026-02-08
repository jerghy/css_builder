class ContainerType {
  final String value;
  
  const ContainerType._(this.value);
  
  static const normal = ContainerType._('normal');
  static const size = ContainerType._('size');
  static const inlineSize = ContainerType._('inline-size');
}

class ContainerName {
  final String value;
  
  const ContainerName._(this.value);
  
  static ContainerName named(String name) {
    return ContainerName._(name);
  }
  
  static ContainerName multiple(List<String> names) {
    return ContainerName._(names.join(' '));
  }
}

class AspectRatio {
  final String value;
  
  const AspectRatio._(this.value);
  
  static const auto = AspectRatio._('auto');
  static AspectRatio custom(String ratio) => AspectRatio._(ratio);
  static const square = AspectRatio._('1 / 1');
  static const video = AspectRatio._('16 / 9');
  static const photo = AspectRatio._('4 / 3');
}

class ScrollBehavior {
  final String value;
  
  const ScrollBehavior._(this.value);
  
  static const auto = ScrollBehavior._('auto');
  static const smooth = ScrollBehavior._('smooth');
}

class ScrollSnapType {
  final String value;
  
  const ScrollSnapType._(this.value);
  
  static const none = ScrollSnapType._('none');
  static const x = ScrollSnapType._('x');
  static const y = ScrollSnapType._('y');
  static const block = ScrollSnapType._('block');
  static const inline = ScrollSnapType._('inline');
  static const both = ScrollSnapType._('both');
  
  static ScrollSnapType mandatory(String axis) {
    return ScrollSnapType._('$axis mandatory');
  }
  
  static ScrollSnapType proximity(String axis) {
    return ScrollSnapType._('$axis proximity');
  }
}

class ScrollSnapAlign {
  final String value;
  
  const ScrollSnapAlign._(this.value);
  
  static const none = ScrollSnapAlign._('none');
  static const start = ScrollSnapAlign._('start');
  static const end = ScrollSnapAlign._('end');
  static const center = ScrollSnapAlign._('center');
  
  static ScrollSnapAlign both(String value) {
    return ScrollSnapAlign._('$value $value');
  }
}
