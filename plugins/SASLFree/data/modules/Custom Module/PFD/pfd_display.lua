---@diagnostic disable: undefined-global, missing-fields

--*************************************************************************************--
--**                              SCRIPT INFORMATION                                 **--
--*************************************************************************************--

-- Aircraft:    A321-251N
-- Module:      pfd_display.lua
-- Author:      Lukas Koledic
-- Description: Display code for the PFD, otherwise known as the Primary Flight Display


--*************************************************************************************--
--**                                 LOCAL VARIABLES                                 **--
--*************************************************************************************--

local pfd_display = {}

local sprites = {}

local frames = {}

local masks = {}

local overlay = {}

overlay.tapes = sasl.gl.loadImage(
    moduleDirectory .. "/Custom Module/PFD/assets/textures/pfd_tapes_bg.png"
)

masks.pfd = sasl.gl.loadImage(
    moduleDirectory .. "/Custom Module/PFD/assets/masks/pfd_mask.png"
)

frames.pfd_frame = sasl.gl.loadImage(
    moduleDirectory .. "/Custom Module/PFD/assets/frames/pfd_frame_v2.png"
)

sprites.sky = sasl.gl.loadImage(
    moduleDirectory .. "/Custom Module/PFD/assets/backgrounds/sky_static.png"
)

sprites.ground = sasl.gl.loadImage(
    moduleDirectory .. "/Custom Module/PFD/assets/backgrounds/ground_static.png"
)

local PFD_W = 447
local PFD_H = 447


--*************************************************************************************--
--**                                 INITIALIZATION                                  **--
--*************************************************************************************--

local background = {
    position = { 0, 0, PFD_W, PFD_H },
    size = { PFD_W, PFD_H },
    visible = true,
    components = {},
    update = function() end,
    draw = function(comp)
        sasl.gl.drawTexture(
            frames.pfd_frame,
            0, 0,
            comp.size[1], comp.size[2],
            { 1, 1, 1, 1 }
        )
    end
}

local tapes_overlay = {
    position = { 0, 0, PFD_W, PFD_H },
    size = { PFD_W, PFD_H },
    visible = true,
    components = {},
    update = function() end,
    draw = function(comp)
        sasl.gl.drawTexture(
            overlay.tapes,
            0, 0,
            comp.size[1], comp.size[2],
            { 1, 1, 1, 1 }
        )
    end
}

pfd_display.window = contextWindow {
    name = "PFD",
    position = { 0, 0, PFD_W, PFD_H },
    minimumSize = { PFD_W, PFD_H },
    maximumSize = { PFD_W, PFD_H },
    visible = true,
    noBackground = true,
    noResize = true,
    proportional = false,
    components = { background, tapes_overlay },
}

function pfd_display.init()
    -- Initialize display state, fonts, or cached X-Plane 12 datarefs
end


--*************************************************************************************--
--**                                 MODULE FUNCTIONS                                **--
--*************************************************************************************--

function pfd_display.update()
    -- Update PFD logic or drawing calls
end


--*************************************************************************************--
--**                                  MODULE EXPORT                                  **--
--*************************************************************************************--

return pfd_display
