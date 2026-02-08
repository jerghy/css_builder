import 'css_builder.dart';

void main() {
  // Example of how to use the CSS builder with class-based properties
  final styles = [
    css('.counter', [
      css('&').styles(
        display: Display.flex,
        position: Position.relative,
        top: '10px',
        left: '20px',
        padding: Padding.symmetric(vertical: '10px'),
        margin: Margin.all('5px'),
        border: Border.solid(color: '#007bff', width: '2px'),
        alignItems: AlignItems.center,
        justifyContent: JustifyContent.center,
        flexDirection: FlexDirection.column,
        flexWrap: FlexWrap.wrap,
        boxShadow: BoxShadow.simple(offsetX: '2px', offsetY: '2px', blurRadius: '5px', color: '#888'),
        borderRadius: BorderRadius.all(Radius.circular('10px')),
        backgroundColor: '#f0f0f0',
        zIndex: '1',
        overflow: Overflow.hidden,
      ),
      css('button', [
        css('&').styles(
          display: Display.flex,
          width: '2em',
          height: '2em',
          border: Border.none(),
          borderRadius: BorderRadius.all(Radius.circular('2em')),
          cursor: Cursor.pointer,
          justifyContent: JustifyContent.center,
          alignItems: AlignItems.center,
          fontSize: '2rem',
          backgroundColor: 'transparent',
          fontWeight: FontWeight.bold,
          fontStyle: FontStyle.normal,
          textDecoration: TextDecoration.underline,
          boxShadow: BoxShadow.inset(offsetX: '1px', offsetY: '1px', blurRadius: '2px', color: '#ccc'),
        ),
        css('&:hover').styles(
          backgroundColor: '#0001',
          cursor: Cursor.grab,
        ),
      ]),
      css('span').styles(
        minWidth: '2.5em',
        padding: Padding.symmetric(horizontal: '2rem'),
        margin: Margin.only(top: '10px', bottom: '5px'),
        boxSizing: BoxSizing.borderBox,
        color: '#007bff',
        textAlign: TextAlign.center,
        fontSize: '2rem',
        fontWeight: FontWeight.numeric(600),
        backgroundRepeat: BackgroundRepeat.noRepeat,
        backgroundSize: BackgroundSize.cover,
        backgroundPosition: BackgroundPosition.centerCenter,
        opacity: Opacity.fromDouble(0.9),
      ),
    ]),
    keyframes('fadeIn', {
      '0%': {'background-color': '#ff0000', 'opacity': '0'},
      '100%': {'background-color': '#0000ff', 'opacity': '1'},
    }),
    css(".btn").styles(
      width: "100px",
      height: "100px",
      backgroundColor: "red",
      position: Position.absolute,
      top: "50%",
      left: "50%",
      transform: "translate(-50%, -50%)",
      // borderRadius: BorderRadius.all(Radius.circular('8px')),
      boxShadow: BoxShadow.multiple([
        BoxShadow.simple(offsetX: '0', offsetY: '2px', blurRadius: '4px', color: 'rgba(0,0,0,0.1)'),
        BoxShadow.simple(offsetX: '0', offsetY: '4px', blurRadius: '8px', color: 'rgba(0,0,0,0.1)'),
      ]),
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular('8px'),
        topRight: Radius.circular('18px'),
        bottomLeft: Radius.circular('28px'),
        bottomRight: Radius.circular('38px'),
      ),
    ),
  ];

  // Export to CSS string
  final cssString = exportToCss(styles);
  print(cssString);
}