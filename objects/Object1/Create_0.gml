self.winWidth = window_get_width();
self.winHeight = window_get_height();

var _slice = new reference_slice();
_slice.addHorizontal(231, 43, 45);
_slice.addVertical(90, 44, 44);

self.svg = new SVGButton();
self.svg.setDesignSize(self.winWidth, self.winHeight);
self.svg.addButton(buttonUp, SVGButtonState.Up);
self.svg.addButton(buttonDown, SVGButtonState.Down);
self.svg.addButton(buttonHover, SVGButtonState.Hover);
self.svg.setNineSlice(_slice);
self.svg.setState(SVGButtonState.Up);