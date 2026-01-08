local oxmysql = exports.oxmysql
local Core = exports.vorp_core:GetCore()

local SESSION_TIME = 10 * 60 -- 10 minutos

CreateThread(function()
    while true do
        Wait(SESSION_TIME * 1000)
        for _, src in ipairs(GetPlayers()) do
            local user = Core.getUser(tonumber(src))
            if user then
                local character = user.getUsedCharacter
                if character and character.identifier then
                    oxmysql:update(
                        "UPDATE characters SET hours = hours + ? WHERE identifier = ?",
                        { SESSION_TIME / 3600, character.identifier }
                    )
                end
            end
        end
    end
end)
