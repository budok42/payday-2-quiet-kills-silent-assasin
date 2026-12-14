Hooks:PreHook(CopBrain, "clbk_death", "SilentAssassinQuietKills", function(brain)
    if not Global.silent_assassin_quiet_kills_enabled or not Network:is_server() or not managers.groupai:state():whisper_mode() then
        return
    end

    local unit = brain._unit
    local data = unit:unit_data()
    if data.has_alarm_pager and unit:movement():cool() and not brain:is_pager_started() then
        data.has_alarm_pager = false
    end
end)
