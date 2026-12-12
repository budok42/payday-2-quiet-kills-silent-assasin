local own_id = ModInstance:GetId()

-- The game builds a fresh list for lobby metadata and peer updates.
Hooks:PostHook(MenuCallbackHandler, "build_mods_list", "QuietKillsSharedList", function()
    local mods = Hooks:GetReturn()
    for index, entry in ipairs(mods or {}) do
        if entry[2] == own_id then
            table.remove(mods, index)
            break
        end
    end
end)
