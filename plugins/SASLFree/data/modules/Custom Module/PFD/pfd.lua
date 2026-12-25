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

-- Import every PFD script, one by one
for _, script in ipairs(pfdScripts) do
    request(moduleDirectory .. "/" .. script)
end


--*************************************************************************--
--**                              MODULE FUNCTIONS                       **--
--*************************************************************************--

function pfd.update()
    -- PFD per-frame update (placeholder for PFD logic)
end


--*************************************************************************--
--**                                  MODULE EXPORT                      **--
--*************************************************************************--

return pfd
