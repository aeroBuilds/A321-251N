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


--*************************************************************************************--
--**                                 MODULE FUNCTIONS                                **--
--*************************************************************************************--

function attitude_display.draw(masks, sprites, PFD_W, PFD_H, DRAW_COLOR)
    sasl.gl.drawMaskStart()
    sasl.gl.drawTexture(masks.attitude, 0, 0, PFD_W, PFD_H, DRAW_COLOR)
    sasl.gl.drawUnderMask(false)

    sasl.gl.drawTexture(sprites.sky, 0, PFD_H / 2, PFD_W, PFD_H / 2, DRAW_COLOR)
    sasl.gl.drawTexture(sprites.ground, 0, 0, PFD_W, PFD_H / 2, DRAW_COLOR)
    sasl.gl.drawMaskEnd()
end


--*************************************************************************************--
--**                                  MODULE EXPORT                                  **--
--*************************************************************************************--

return attitude_display
