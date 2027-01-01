---@diagnostic disable: undefined-global, missing-fields, param-type-mismatch, missing-parameter

--*************************************************************************************--
--**                              SCRIPT INFORMATION                                 **--
--*************************************************************************************--

-- Aircraft:    A321-251N
-- Module:      airspeed.lua
-- Author:      Lukas Koledic
-- Description: Speed tape; animated texture region


--*************************************************************************************--
--**                                 LOCAL VARIABLES                                 **--
--*************************************************************************************--

local airspeed_display = {}

local airspeedProp = globalPropertyf("sim/cockpit2/gauges/indicators/airspeed_kts_pilot")

addSearchResourcesPath(moduleDirectory .. "/Custom Module/FONTS/assets/B612/")
local font = sasl.gl.loadFont("B612-Regular.ttf")

local TAPE_X, TAPE_Y, TAPE_W, TAPE_H = 5, 95, 49, 243
local CENTER_Y = 217
local PX_PER_KT = 2.875
local MIN_KT = 30
local WHITE = { 1, 1, 1, 1 }

local speed = MIN_KT


--*************************************************************************************--
--**                                 MODULE FUNCTIONS                                **--
--*************************************************************************************--

function airspeed_display.draw(masks, sprites, PFD_W, PFD_H, DRAW_COLOR)
    local speed = math.max(MIN_KT, get(airspeedProp) or MIN_KT)

    sasl.gl.setClipArea(TAPE_X, TAPE_Y, TAPE_W, TAPE_H)

    local first = math.max(MIN_KT, math.floor((speed - 50) / 10) * 10)

    for kt = first, first + 110, 10 do
        local y = CENTER_Y + (kt - speed) * PX_PER_KT
        sasl.gl.drawWideLine(44, y, TAPE_X + TAPE_W, y, 1.5, WHITE)

        if kt % 20 == 0 then
            sasl.gl.drawText(font, 40, y - 6, tostring(kt), 18,
                false, false, TEXT_ALIGN_RIGHT, WHITE)
        end
    end

    sasl.gl.resetClipArea()
end


--*************************************************************************************--
--**                                  MODULE EXPORT                                  **--
--*************************************************************************************--

return airspeed_display
