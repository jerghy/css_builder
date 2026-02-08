import '../framework/frame.dart';
import 'package:web/web.dart' as web;
import 'dart:js_interop';

Element? example(){
  final elem1=ElementBuilder.create(ElemType.section)
    .uid("elem1")
    .className("elemclass")
    .addChild(
      ElementBuilder.create(ElemType.div)
        .uid("elem11")
        .className("elem11class")
        .addChild(
          ElementBuilder.create(ElemType.span)
            .uid("elem111")
            .className("elem111class")
            .text("Hello World from example1")
            .build()
        )
        .build()
    )
    .addChild(example2()!)
    .build();
  return elem1;
}

Element? example2(){
  final elem2=ElementBuilder.create(ElemType.div)
    .uid("elem2")
    .className("elemclass2")
    .addChild(
      ElementBuilder.create(ElemType.span)
            .uid("elem222")
            .className("elem222class")
            .text("Hello World from example2")
            .build()
    )
    .build();

  return elem2;
}

void givecss(Element elem){
  final css1=css(".elemclass",[
    css("&").styles(
      display: Display.flex,
      backgroundColor: "green",
    ),
    css(".elem11class",[
      css("&").styles(
        display: Display.flex,
        backgroundColor: "red",
      ),
      css(".elem111class").styles(
        color: "white",
      )
    ]),

  ]);

  final cssString = css1.toCssString();
  final strly1 = web.document.createElement("style") as web.HTMLElement;
  strly1.innerHTML = cssString.toJS;
  elem.getElem("elem1")!.append(strly1);
}