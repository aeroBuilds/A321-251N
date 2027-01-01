---@diagnostic disable: undefined-global, missing-fields, param-type-mismatch, missing-parameter

--*************************************************************************************--
--**                              SCRIPT INFORMATION                                 **--
--*************************************************************************************--

-- Aircraft:    A321-251N
-- Module:      attitude.lua
-- Author:      Lukas Koledic
-- Description: Draws the attitude indicator (sky/ground) clipped by the mask


--*************************************************************************************--
--**                                 LOCAL VARIABLES                                 **--
--*************************************************************************************--

local attitude_display = {}

local rollProp = globalPropertyf("sim/flightmodel/position/phi")

local pitchProp = globalPropertyf("sim/flightmodel/position/theta")

local airspeedProp = globalPropertyf("sim/cockpit2/gauges/indicators/airspeed_kts_pilot")

local PITCH_PIXELS_PER_DEGREE = 5.5

function attitude_display.update()
    attitude_display.roll = get(rollProp)
    attitude_display.pitch = get(pitchProp)
    attitude_display.airspeed = get(airspeedProp)
end


--*************************************************************************************--
--**                                 MODULE FUNCTIONS                                **--
--*************************************************************************************--

function attitude_display.draw(masks, sprites, PFD_W, PFD_H, DRAW_COLOR)
    local roll = get(rollProp) or 0
    local pitch = get(pitchProp) or 0

    local pitchOffset = -pitch * PITCH_PIXELS_PER_DEGREE

    local bgW = 894
    local bgH = 894
    local bgX = PFD_W / 2 - bgW / 2
    local bgY = PFD_H / 2 - bgH / 2 + pitchOffset

    sasl.gl.drawMaskStart()
    sasl.gl.drawTexture(masks.attitude, 0, 0, PFD_W, PFD_H, DRAW_COLOR)
    sasl.gl.drawUnderMask(false)

    sasl.gl.saveGraphicsContext()
    sasl.gl.setTranslateTransform(PFD_W / 2, PFD_H / 2)
    sasl.gl.setRotateTransform(-roll)
    sasl.gl.setTranslateTransform(-PFD_W / 2, -PFD_H / 2)

    sasl.gl.drawTexture(sprites.attitude_bg, bgX, bgY, bgW, bgH, DRAW_COLOR)

    sasl.gl.restoreGraphicsContext()

    sasl.gl.drawMaskEnd()
end


--*************************************************************************************--
--**                                  MODULE EXPORT                                  **--
--*************************************************************************************--

return attitude_display
