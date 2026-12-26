require 'cairo'
pcall(require, 'cairo_xlib')

local function colour(cr, hex)
    cairo_set_source_rgb(cr, ((hex >> 16) & 255) / 255,
        ((hex >> 8) & 255) / 255, (hex & 255) / 255)
end

local function text(cr, str, x, y, size, hex, font)
    cairo_select_font_face(cr, font or "Doto",
        CAIRO_FONT_SLANT_NORMAL, CAIRO_FONT_WEIGHT_BOLD)
    cairo_set_font_size(cr, size)
    colour(cr, hex)
    cairo_move_to(cr, x, y)
    cairo_show_text(cr, str)
    cairo_new_path(cr)
end

local function ring(cr, y, var, label, hex)
    local pct = tonumber(conky_parse(var)) or 0
    cairo_set_line_width(cr, 5)
    colour(cr, hex)
    cairo_new_path(cr)
    cairo_arc(cr, 40, y, 28, -math.pi / 2,
        -math.pi / 2 + 2 * math.pi * pct / 100)
    cairo_stroke(cr)
    text(cr, label, 28, y + 5, 12, 0xdddddd, "Ubuntu")
    text(cr, math.floor(pct) .. "%", 30, y + 18, 11, 0xdddddd, "Ubuntu")
end

function conky_widgets()
    if conky_window == nil then return end
    local cs = cairo_xlib_surface_create(conky_window.display,
        conky_window.drawable, conky_window.visual,
        conky_window.width, conky_window.height)
    local cr = cairo_create(cs)
    cairo_scale(cr, 1.5, 1.5)

    ring(cr, 50,  '${cpu cpu0}', 'CPU', 0xe67e22)
    ring(cr, 150, '${memperc}',  'RAM', 0xb03a5b)
    ring(cr, 250, '${battery_percent __BAT__}', 'BAT', 0x5dade2)
    ring(cr, 350, '${fs_used_perc /}', 'DSK', 0xd4ac0d)

    text(cr, os.date("%I:%M"), 130, 120, 46, 0xe67e22)
    local day = os.date("%a"):upper()
    for i = 1, #day do
        text(cr, day:sub(i, i), 200, 130 + i * 56, 52, 0x5dade2)
    end

    local temp = conky_parse('${execi 900 curl -s -m 5 "wttr.in/?m&format=%t"}')
    local sky = conky_parse('${execi 900 curl -s -m 5 "wttr.in/?m&format=%C"}')
    text(cr, (temp:gsub("+", "")), 130, 292, 22, 0xe67e22)
    text(cr, sky, 130, 320, 13, 0x5dade2, "Ubuntu Mono")
    text(cr, conky_parse('${sysname} ${kernel}'), 130, 350, 11,
        0xbbbbbb, "Ubuntu Mono")

    cairo_destroy(cr)
    cairo_surface_destroy(cs)
end
