local bind = BLT.Keybinds:get_keybind("silent_assassin_quiet_kills_toggle")
if bind and bind:Key() == nil then
    for _, other in ipairs(BLT.Keybinds:keybinds()) do
        if other:Key() == "k" then
            return
        end
    end
    bind:SetKey("k")
end
