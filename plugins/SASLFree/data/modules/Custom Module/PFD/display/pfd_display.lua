---@diagnostic disable: undefined-global, missing-fields, param-type-mismatch, missing-parameter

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

local PFD_W = 447
local PFD_H = 447

local DRAW_COLOR = { 1, 1, 1, 1 }

local overlay = {
    tapes = sasl.gl.loadImage(
        moduleDirectory .. "/Custom Module/PFD/assets/textures/pfd_tapes_bg.png"
    )
}

local masks = {
    pfd = sasl.gl.loadImage(
        moduleDirectory .. "/Custom Module/PFD/assets/masks/pfd_mask.png"
    ),
    attitude = sasl.gl.loadImage(
        moduleDirectory .. "/Custom Module/PFD/assets/masks/attitude_mask.png"
    )
}

local frames = {
    pfd_frame = sasl.gl.loadImage(
        moduleDirectory .. "/Custom Module/PFD/assets/frames/pfd_frame_v2.png"
    )
}

local sprites = {
    attitude_bg = sasl.gl.loadImage(
        moduleDirectory .. "/Custom Module/PFD/assets/backgrounds/attitude_bg.png"
    ),
    wings = sasl.gl.loadImage(
        moduleDirectory .. "/Custom Module/PFD/assets/symbols/wings_static.png"
    )
}

local attitude = request(
    moduleDirectory .. "/Custom Module/PFD/elements/attitude"
)

local vs_display = request(
    moduleDirectory .. "/Custom Module/PFD/elements/vertical_speed"
)

local airspeed = request(
    moduleDirectory .. "/Custom Module/PFD/elements/airspeed"
)

local UPDATE_INTERVAL = 1 / 60   -- 60 FPS attitude dataref update
local updateTimer = sasl.createTimer()
sasl.startTimer(updateTimer)


--*************************************************************************************--
--**                            PFD CANVAS COMPONENT                                 **--
--*************************************************************************************--

local pfdCanvasComponent = loadComponent("pfd_canvas", function ()
    fbo = true

    local function drawTapes()
        sasl.gl.drawMaskStart()
        sasl.gl.drawTexture(masks.pfd, 0, 0, PFD_W, PFD_H, DRAW_COLOR)
        sasl.gl.drawUnderMask(false)

        sasl.gl.drawTexture(overlay.tapes, 0, 0, PFD_W, PFD_H, DRAW_COLOR)
        sasl.gl.drawMaskEnd()
    end

    function draw()
         sasl.gl.drawTexture(frames.pfd_frame, 0, 0, PFD_W, PFD_H, DRAW_COLOR)

         attitude.draw(masks, sprites, PFD_W, PFD_H, DRAW_COLOR)

         local wingW = 447
         local wingH = 447
         local wingX = PFD_W / 2 - wingW / 2
         local wingY = PFD_H / 2 - wingH / 2 + 11
         sasl.gl.drawTexture(sprites.wings, wingX, wingY, wingW, wingH, DRAW_COLOR)

         drawTapes()

         airspeed.draw(masks, sprites, PFD_W, PFD_H, DRAW_COLOR)

         vs_display.draw(masks, sprites, PFD_W, PFD_H, DRAW_COLOR)
    end
end )


--*************************************************************************************--
--**                                 INITIALIZATION                                  **--
--*************************************************************************************--

pfd_display.window = contextWindow {
    name = "PFD",
    position = { 0, 0, PFD_W, PFD_H },
    minimumSize = { PFD_W, PFD_H },
    maximumSize = { PFD_W, PFD_H },
    visible = true,
    noBackground = true,
    noResize = true,
    proportional = false,
    components = {
        pfdCanvasComponent {
            position = { 0, 0, PFD_W, PFD_H }
        }
    }
}


--*************************************************************************************--
--**                                 MODULE FUNCTIONS                                **--
--*************************************************************************************--

function pfd_display.init()
    -- Initialize display state, fonts, or cached X-Plane 12 datarefs
end

function pfd_display.update()
    if sasl.getElapsedSeconds(updateTimer) >= UPDATE_INTERVAL then
        attitude.update()
        sasl.resetTimer(updateTimer)
    end
end


--*************************************************************************************--
--**                                  MODULE EXPORT                                  **--
--*************************************************************************************--

return pfd_display
