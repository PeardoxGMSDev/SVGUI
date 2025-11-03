global.scx = 1;
global.scy = 1;

enum SVGButtonState {
    Up, Down, Hover
}

function reference_slice_data(_total, _lower, _upper) constructor {
    self.total = _total;
    self.lower = _lower;
    self.upper = _upper;
}

function reference_slice() constructor {
    self.horizontal = undefined;
    self.vertical = undefined;
    
    static addHorizontal = function(_total, _lower, _higher) {
        self.horizontal = new reference_slice_data(_total, _lower, _higher);
    }

    static addVertical = function(_total, _lower, _higher) {
        self.vertical = new reference_slice_data(_total, _lower, _higher);
    }

}

function SpriteSize(_x, _y) constructor {
    self.width = _x;
    self.height = _y;
}

function SVGButton() constructor {
    self.buttonSprites = array_create(3, undefined);
    self.buttonSizes = array_create(3, undefined);
    self.state = -1;
    self.designWidth = -1;
    self.designHeight = -1;
    self.currentWidth = -1;
    self.currentHeight = -1;

    static sizeIsValid = function () {
        var _res = false;
        if((self.designWidth > 0) && (self.designWidth > 0) && (self.currentWidth > 0) && (self.currentWidth > 0)) {
            _res = true;
        }
        return _res;
    }    
    
    static setDesignSize = function (_width, _height) { 
        self.designWidth = _width;
        self.designHeight = _height;
        self.currentWidth = _width;
        self.currentHeight = _height;
        
        self.synchGUISize();
    }
    
    static addButton = function(_sprButton, _buttonState) {
        var _res = false;
        if(is_undefined(self.buttonSprites[_buttonState])) {
            var _surf;
            var _spr_width = sprite_get_width(_sprButton);
            var _spr_height = sprite_get_height(_sprButton);
            if((_spr_width > 0) && (_spr_height > 0)) {
                try {
                    _surf = surface_create(_spr_width, _spr_height);
                    surface_set_target(_surf);
                    draw_clear_alpha(c_black, 0);
                    var _prec = draw_get_circle_precision();
                    draw_set_circle_precision(1024);
                    draw_sprite(_sprButton, 0, 0, 0);
                    self.buttonSprites[_buttonState] = sprite_create_from_surface(_surf, 0, 0, _spr_width, _spr_height, false, false, 0, 0);
                    draw_set_circle_precision(_prec);
                    // sprite_set_offset(self.buttonSprites[_buttonState], 0, 0);
                    surface_reset_target();
                     _res = true;
                } finally {
                    if(_surf != -1) {
                        surface_free(_surf);
                    }
                }
            }
            return _res;
        }
    }
        
    static deleteButton = function(_sprButton, _buttonState) {
        var _res = false;
        if(!is_undefined(self.buttonSprites[_buttonState])) {
            sprite_delete(self.buttonSprites[_buttonState]);
            self.buttonSprites[_buttonState] = undefined;
            _res = true;
        }
        return _res;
    }
    
    static setNineSlice = function(_ref_slice) {
        for(var _i = 0; _i < array_length(self.buttonSprites) - 1; _i++) {
            if(!is_undefined(self.buttonSprites[_i])) {
                self.setSpriteNineSlice(self.buttonSprites[_i], _ref_slice);
            }
        }
    }
    
    static setSpriteNineSlice = function(_spr, _ref_slice) {
        var _res = false;
        if(!is_undefined(_ref_slice.horizontal) && !is_undefined(_ref_slice.vertical)) {
            var _ns = sprite_nineslice_create();
            
            var _rel_x1 = _ref_slice.horizontal.lower / _ref_slice.horizontal.total;
            var _rel_x2= _ref_slice.horizontal.upper / _ref_slice.horizontal.total;
            var _rel_y1 = _ref_slice.vertical.lower / _ref_slice.vertical.total;
            var _rel_y2= _ref_slice.vertical.upper / _ref_slice.vertical.total;

            
            _ns.enabled = true;
            _ns.left = round(sprite_get_width(_spr) * _rel_x1);
            _ns.right = round(sprite_get_width(_spr) * _rel_x2);
            _ns.top = round(sprite_get_height(_spr) * _rel_y1);
            _ns.bottom = round(sprite_get_height(_spr) * _rel_y2);
            
            _ns.tilemode[nineslice_left] = nineslice_stretch;
            _ns.tilemode[nineslice_top] = nineslice_stretch;
            _ns.tilemode[nineslice_right] = nineslice_stretch;
            _ns.tilemode[nineslice_bottom] = nineslice_stretch;
            _ns.tilemode[nineslice_centre] = nineslice_stretch;
    
            sprite_set_nineslice(_spr, _ns);
           _res = true;
        }
        return _res;
    }    
    
    static synchGUISize = function() {
        var _res = false;
        if((self.currentWidth != -1) && (self.currentHeight != -1)) {
            surface_resize(application_surface, self.currentWidth, self.currentHeight);
            display_set_gui_size(self.currentWidth, self.currentHeight);
            // room_set_width(room, self.currentWidth);
            // room_set_height(room, self.currentHeight);
            _res = true;
        }
        return _res;
    }
    
    static synchGUI = function() {
        var _res = false;
        var _sync = false;
        
        if(self.currentWidth != window_get_width()) {
            self.currentWidth = window_get_width();
            _sync = true;
        }
        
        if(self.currentHeight != window_get_height()) {
            self.currentHeight = window_get_height();
            _sync = true;
        }
        
        if(_sync) {
            self.synchGUISize();
            _res = true;
        }            
        return _res;
    }
    
    static setState = function(_state) {
        var _res = true;
        switch(_state) {
            case SVGButtonState.Up:
                self.state = SVGButtonState.Up;
                break;
            case SVGButtonState.Down:
                self.state = SVGButtonState.Down;
                break;
            case SVGButtonState.Hover:
                self.state = SVGButtonState.Hover;
                break;
            default:
                self.state = -1;
                _res = false;
                break;
        }
        return _res;
    }
    
    
    static draw = function(_x, _y) {
        var _spr = self.buttonSprites[self.state];
        
        var _stretch_x = round((sprite_get_width(_spr) / self.designWidth) * self.currentWidth);
        var _stretch_y = round((sprite_get_height(_spr) / self.designHeight) * self.currentHeight);
        global.scx = _stretch_x;
        global.scy = _stretch_y;
        
        draw_sprite_stretched(_spr, 0, _x, _y, _stretch_x, _stretch_y);
        
        show_debug_message(string(_x) + " x " + string(_y) + " : " + string(_stretch_x) + " x " + string(_stretch_y))
    }
    

}