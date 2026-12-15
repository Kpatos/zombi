local function isAuthorized(src)
    return IsPlayerAceAllowed(src, 'admin') or IsPlayerAceAllowed(src, 'god')
end

local function registerToggle(command, event)
    RegisterCommand(command, function(source)
        local src = source

        if src == 0 then
            print('[zombi] Bu komut yalnizca oyun icinden kullanilabilir.')
            return
        end

        if not isAuthorized(src) then
            exports.qbx_core:Notify(src, 'Bu komutu kullanma yetkin yok.', 'error')
            return
        end

        TriggerClientEvent(event, src)
    end, false)
end

registerToggle('superjump', 'zombi:client:toggle')
registerToggle('fastrun', 'zombi:client:toggleRun')
registerToggle('zombi', 'zombi:client:toggleAll')
registerToggle('z', 'zombi:client:toggleAll')
