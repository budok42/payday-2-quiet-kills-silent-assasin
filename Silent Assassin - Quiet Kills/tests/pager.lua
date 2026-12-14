-- Run from the mod folder with LuaJIT: luajit tests/pager.lua ../base/req/core/Hooks.lua
dofile(arg[1])
Global = {}

local function constant(value)
    return function() return value end
end

CopBrain = {
    clbk_death = function(self) return self._unit:unit_data().has_alarm_pager end,
}
dofile("copbrain.lua")

local function pager_after_death(host, stealth, cool, pager_started, has_pager)
    Network = {is_server = constant(host)}
    managers = {groupai = {state = constant({whisper_mode = constant(stealth)})}}
    local unit = {
        unit_data = constant({has_alarm_pager = has_pager}),
        movement = constant({cool = constant(cool)}),
    }
    return CopBrain.clbk_death({_unit = unit, is_pager_started = constant(pager_started)})
end

local function toggle(host, expected)
    Network = {is_server = constant(host)}
    local hint
    managers.hud = {_hud_hint = {}, show_hint = function(_, params) hint = params.text end}
    dofile("toggle.lua")
    assert(hint == "Silent Assassin - " .. expected)
end

assert(pager_after_death(true, true, true, false, true) == true, "pager is suppressed at startup")
toggle(false, "HOST ONLY")
assert(pager_after_death(true, true, true, false, true) == true, "client can enable the rule")
toggle(true, "ON")
assert(pager_after_death(true, true, true, false, true) == false, "quiet guard starts a pager")
assert(pager_after_death(true, true, false, false, true) == true, "alerted guard loses pager")
assert(pager_after_death(true, false, true, false, true) == true, "effect outside stealth")
assert(pager_after_death(false, true, true, false, true) == true, "effect on client")
assert(pager_after_death(true, true, true, true, true) == true, "active pager is changed")
assert(pager_after_death(true, true, true, false, false) == false, "pager added to another unit")
toggle(false, "HOST ONLY")
assert(pager_after_death(true, true, true, false, true) == false, "client can disable the rule")
toggle(true, "OFF")
assert(pager_after_death(true, true, true, false, true) == true)
toggle(true, "ON")
assert(pager_after_death(true, true, true, false, true) == false)

ModInstance = {GetId = constant("quiet-kills")}
MenuCallbackHandler = {build_mods_list = function(_, entries) return entries end}
dofile("modlist.lua")
ModInstance = nil
local first = {"Another mod", "other"}
local last = {"Silent Assassin - Quiet Kills", "different-id"}
local own = {"Silent Assassin - Quiet Kills", "quiet-kills"}
local shared = MenuCallbackHandler:build_mods_list({first, own, last})
assert(#shared == 2 and shared[1] == first and shared[2] == last)
assert(#MenuCallbackHandler:build_mods_list({own}) == 0)
assert(#MenuCallbackHandler:build_mods_list({first}) == 1)
