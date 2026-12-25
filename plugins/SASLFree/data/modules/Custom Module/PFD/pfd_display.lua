---@diagnostic disable: undefined-global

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

local backgrounds = {}

local frames = {}

backgrounds.sky = sasl.gl.loadImage(
    moduleDirectory .. "/Custom Module/PFD/assets/backgrounds/sky_static.png"
)

backgrounds.ground = sasl.gl.loadImage(
    moduleDirectory .. "/Custom Module/PFD/assets/backgrounds/ground_static.png"
)

frames.pfd_frame = sasl.gl.loadImage(
    moduleDirectory .. "/Custom Module/PFD/assets/frames/pfd_frame.png"
)

-- pfd_frame.png is 894 x 894; the context window is half that (447 x 447)
-- The PNG is therefore 2x supersampled and scales to fit the window perfectly
local PFD_W = 447
local PFD_H = 447


--*************************************************************************************--
--**                                 INITIALIZATION                                  **--
--*************************************************************************************--

-- Background component: draws the frame texture every frame static background
-- noBackground = true in the context window means there is no default
-- rectangle underneath; this PNG is THE background
local background = {
    position = { 0, 0, PFD_W, PFD_H },
    size = { PFD_W, PFD_H },
    visible = true,
    components = {},
    update = function() end,
    draw = function(comp)
        sasl.gl.drawTexture(frames.pfd_frame, 0, 0, comp.size[1], comp.size[2], { 1, 1, 1, 1 })
    end,
}

-- PFD context window: 447 x 447, pfd_frame.png is THE background
pfd_display.window = contextWindow {
    name = "PFD",
    position = { 0, 0, PFD_W, PFD_H },
    minimumSize = { PFD_W, PFD_H },
    maximumSize = { PFD_W, PFD_H },
    visible = true,
    noBackground = true,
    noResize = true,
    proportional = false,
    components = { background },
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
