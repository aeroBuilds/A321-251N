---@diagnostic disable: undefined-global, missing-fields, param-type-mismatch, missing-parameter

--*************************************************************************************--
--**                              SCRIPT INFORMATION                                 **--
--*************************************************************************************--

-- Aircraft:    A321-251N
-- Module:      vertical_speed.lua
-- Author:      Lukas Koledic
-- Description: Vertical speed indicator - animated needle with fpm readout


--*************************************************************************************--
--**                                 LOCAL VARIABLES                                 **--
--*************************************************************************************--

local vs_display = {}

local verticalSpeedProp = globalPropertyf("sim/flightmodel/position/vh_ind_fpm")

addSearchResourcesPath(moduleDirectory .. "/Custom Module/FONTS/assets/B612/")
local fontB612 = sasl.gl.loadFont("B612-Regular.ttf")

local TIP_X, END_X, PIVOT_X = 425.5, 442, 468

local TICK_TABLE = {
    {-6000,  132.0},
    {-4000,  117.0},
    {-2000,  102.0},
    {-1000,   72.0},
    {-500,    36.0},
    {0,        0.0},
    {500,    -36.0},
    {1000,   -72.0},
    {2000,  -102.0},
    {4000,  -117.0},
    {6000,  -132.0},
}

local THRESHOLD_FPM = 6000

local COLOR_GREEN = { 0.2, 0.8, 0.2, 1 }
local COLOR_AMBER = { 0.9, 0.6, 0.0, 1 }
local COLOR_BLACK = { 0.0, 0.0, 0.0, 1 }

local ZERO_FPM_Y = 217
local SCALE = 1
local TEXT_PAD = 2
local TEXT_GAP = 4


--*************************************************************************************--
--**                                 MODULE FUNCTIONS                                **--
--*************************************************************************************--

local function fpm_to_offset(fpm)
    if fpm <= -6000 then return 132.0 end
    if fpm >= 6000 then return -132.0 end

    for i = 1, #TICK_TABLE - 1 do
        local f1, o1 = TICK_TABLE[i][1], TICK_TABLE[i][2]
        local f2, o2 = TICK_TABLE[i + 1][1], TICK_TABLE[i + 1][2]
        if fpm >= f1 and fpm <= f2 then
            local t = (fpm - f1) / (f2 - f1)
            return o1 + t * (o2 - o1)
        end
    end
    return 0.0
end

function vs_display.draw(masks, sprites, PFD_W, PFD_H, DRAW_COLOR)
    local fpm = get(verticalSpeedProp) or 0

    local absFpm = math.abs(fpm)

    local offset = fpm_to_offset(fpm) * SCALE

    local color = (absFpm > THRESHOLD_FPM) and COLOR_AMBER or COLOR_GREEN

    local tipY = ZERO_FPM_Y - offset
    local endY = ZERO_FPM_Y - offset * (PIVOT_X - END_X) / (PIVOT_X - TIP_X)

    sasl.gl.drawWideLine(TIP_X, tipY, END_X, endY, 2, color)

    if absFpm >= 200 then
        local displayValue = math.min(99, math.floor(absFpm / 100))
        local text = string.format("%02d", displayValue)

        local textSize = 14
        local tw, th = sasl.gl.measureText(fontB612, text, textSize, false, false)

        local tx = 435 - tw / 2
        local ty
        if fpm >= 0 then
            ty = tipY + TEXT_GAP
        else
            ty = tipY - TEXT_GAP - th
        end

        sasl.gl.drawRectangle(tx - TEXT_PAD, ty - TEXT_PAD, tw + TEXT_PAD * 2, th + TEXT_PAD * 2, COLOR_BLACK)

        sasl.gl.drawText(fontB612, tx, ty, text, textSize, false, false, TEXT_ALIGN_LEFT, color)
    end
end


--*************************************************************************************--
--**                                  MODULE EXPORT                                  **--
--*************************************************************************************--

return vs_display
