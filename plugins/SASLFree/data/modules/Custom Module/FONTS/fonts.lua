---@diagnostic disable: undefined-global

--*************************************************************************************--
--**                              SCRIPT INFORMATION                                 **--
--*************************************************************************************--

-- Aircraft:    A321-251N
-- Module:      fonts.lua
-- Author:      Lukas Koledic
-- Description: Loads and caches B612 font variants (exposed as a function), for implementation in future systems


--*************************************************************************************--
--**                                 LOCAL VARIABLES                                 **--
--*************************************************************************************--

local fonts = {}

local loaded = {}

local fontFiles = {
    regular = "B612-Regular.ttf",
    bold = "B612-Bold.ttf",
    italic = "B612-Italic.ttf",
    boldItalic = "B612-BoldItalic.ttf",

    mono = "B612Mono-Regular.ttf",
    monoBold = "B612Mono-Bold.ttf",
    monoItalic = "B612Mono-Italic.ttf",
    monoBoldItalic = "B612Mono-BoldItalic.ttf"
}


--*************************************************************************************--
--**                                 INITIALIZATION                                  **--
--*************************************************************************************--

addSearchResourcesPath (
    moduleDirectory .. "/Custom Module/FONTS/assets/B612/"
)


--*************************************************************************************--
--**                                 MODULE FUNCTIONS                                **--
--*************************************************************************************--

function fonts.load(name)
    if not loaded[name] then
        loaded[name] = sasl.gl.loadFont(fontFiles[name])
    end

    return loaded[name]
end


--*************************************************************************************--
--**                                  MODULE EXPORT                                  **--
--*************************************************************************************--

return fonts
