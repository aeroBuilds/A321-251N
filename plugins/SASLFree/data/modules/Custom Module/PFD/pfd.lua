---@diagnostic disable: undefined-global

--*************************************************************************--
--**                              SCRIPT INFORMATION                     **--
--*************************************************************************--

-- Aircraft:    A321-251N
-- Module:      pfd.lua
-- Author:      Lukas Koledic
-- Description: PFD module loader; imports every PFD script one by one


--*************************************************************************--
--**                              LOCAL VARIABLES                        **--
--*************************************************************************--

local pfd = {}

-- PFD scripts to load, one by one, in order
local pfdScripts = {
    "Custom Module/PFD/attitude",
    "Custom Module/PFD/airspeed",
    "Custom Module/PFD/altitude",
    "Custom Module/PFD/flight_director",
    "Custom Module/PFD/pfd_display",
}


--*************************************************************************--
--**                              INITIALIZATION                         **--
--*************************************************************************--

local pfd_display = nil

for _, script in ipairs(pfdScripts) do
    local mod = request(moduleDirectory .. "/" .. script)
    if script == "Custom Module/PFD/pfd_display" then
        pfd_display = mod
    end
end


--*************************************************************************--
--**                              MODULE FUNCTIONS                       **--
--*************************************************************************--

function pfd.update()
    if pfd_display and pfd_display.update then
        pfd_display.update()
    end
end


--*************************************************************************--
--**                                  MODULE EXPORT                      **--
--*************************************************************************--

return pfd
