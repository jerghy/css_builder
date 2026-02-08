import 'package:web/web.dart' as web;
import './elements/example.dart';

void main() {
  final element = web.document.querySelector('#output') as web.HTMLDivElement;
  element.append(example()!.getElem("elem1")!);
}
