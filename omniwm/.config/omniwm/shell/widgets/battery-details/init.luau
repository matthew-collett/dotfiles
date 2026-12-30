--!nolint FunctionUnused
-- SPDX-License-Identifier: GPL-2.0-only
-- Copyright (C) 2026 OmniNull — https://github.com/OmniNull/OmniWM

local look = require("../lib/look")
local battery = require("../lib/battery")

local FONT = "JetBrainsMonoNL Nerd Font"

-- copy of battery.cell with FONT
local function cell(state, w: number, h: number, inside: string?)
    local body = { w = w, h = h, radius = h * 0.3, border = "foreground/0.45", borderWidth = 1,
        ui.box{ align = "leading", dx = 2, w = math.max(1.5, (w - 4) * state.level / 100), h = h - 4,
            radius = (h - 4) * 0.3, fill = if inside then state.tint .. "/0.22" else state.tint } }
    if inside then
        body[#body + 1] = look.text{ text = inside, size = h * 0.72, weight = "semibold", font = FONT }
    elseif state.charging or state.plugged then
        body[#body + 1] = look.glyph{ name = "bolt.fill", size = h * 0.78,
            color = if state.level >= battery.boltContrastLevel then "background" else "foreground" }
    end
    return ui.row{ gap = 1,
        ui.stack(body),
        ui.box{ w = math.max(1.5, h * 0.14), h = h * 0.4, radius = h * 0.07, fill = "foreground/0.45" } }
end

function render(ctx)
    local state = battery.state(ctx)
    if not state then
        return ui.box{ w = 0, h = 0 }
    end
    local behaviour = { onClick = ui.popout, help = state.percent }
    local button = look.batteryDetailsBar and look.batteryDetailsBar(ctx, state)
    if not button then
        local scale = look.scale(ctx)
        local props = table.clone(behaviour)
        if ctx.data.bar.style.vertical then
            props.gap = scale
            props.pad = 2 * scale
            props[#props + 1] = cell(state, 17 * scale, 10 * scale)
            props[#props + 1] = look.text{ text = state.text, size = 10 * scale, font = FONT }
        elseif state.mode == "inside" then
            props[#props + 1] = cell(state, 30 * scale, 15 * scale, state.text)
        else
            props[#props + 1] = cell(state, 23 * scale, 12 * scale)
            if state.mode == "beside" then
                props[#props + 1] = look.text{ text = state.percent, size = 13 * scale, reserve = state.reserve, font = FONT }
            end
        end
        button = look.bar(ctx, props)
    end
    for key, value in behaviour do
        button[key] = value
    end
    return button
end

function popout(ctx)
    return battery.popout(ctx)
end
