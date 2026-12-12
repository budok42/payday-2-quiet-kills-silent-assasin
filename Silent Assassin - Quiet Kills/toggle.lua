local hud = managers.hud
if not hud or not hud._hud_hint then
    return
end

if not Network:is_server() then
    hud:show_hint({text = "Silent Assassin - HOST ONLY", time = 2})
    return
end

Global.silent_assassin_quiet_kills_disabled = not Global.silent_assassin_quiet_kills_disabled
local status = Global.silent_assassin_quiet_kills_disabled and "OFF" or "ON"
hud:show_hint({text = "Silent Assassin - " .. status, time = 1.5})
