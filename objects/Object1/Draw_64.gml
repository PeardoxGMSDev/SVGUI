
draw_text_top_align_centered(8,"GUI Size : " + string(display_get_gui_width()) + " x " + string(display_get_gui_height()) + " | Surface = " + string(surface_get_width(application_surface)) + " x " + string(surface_get_height(application_surface)));
draw_text_bottom_align_centered(8,"Button Size : " + string(self.sprite_width) + " x " + string(self.sprite_height) + " | Scale = " + string(global.scx) + " x " + string(global.scy));

self.svg.draw(x, y);