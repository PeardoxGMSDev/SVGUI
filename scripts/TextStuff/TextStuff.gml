function draw_text_top_align_centered(_row, _text) {
    var _pad = (display_get_gui_width() / 2) - (string_width(_text) / 2);
    draw_text(_pad, _row, _text);
}

function draw_text_bottom_align_centered(_row, _text) {
    var _hpad = (display_get_gui_width() / 2) - (string_width(_text) / 2);
    var _vpad = display_get_gui_height()  - string_height(_text) - _row;
    draw_text(_hpad, _vpad, _text);
}