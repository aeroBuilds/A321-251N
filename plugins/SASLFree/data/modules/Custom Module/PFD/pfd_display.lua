---@diagnostic disable: undefined-global

--*************************************************************************************--
--**                              SCRIPT INFORMATION                                 **--
--*************************************************************************************--

-- Aircraft:    A321-251N
-- Module:      pfd_display.lua
-- Author:      Lukas Koledic
-- Description: Display code for the PFD, otherwise known as the Primary Flight Display.


--*************************************************************************************--
--**                                 LOCAL VARIABLES                                 **--
--*************************************************************************************--

local pfd_display = {}

local backgrounds = {}

backgrounds.sky = sasl.gl.loadImage(
    moduleDirectory .. "/Custom Module/pfd/assets/backgrounds/sky_static.png"
)

backgrounds.ground = sasl.gl.loadImage(
    moduleDirectory .. "/Custom Module/pfd/assets/backgrounds/ground_static.png"
)


--*************************************************************************************--
--**                                 INITIALIZATION                                  **--
--*************************************************************************************--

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
