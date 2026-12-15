local enabled = false
local loopRunning = false
local fastRun = false
local RUN_SPEED = 1.49 -- 1.0 normal, en fazla 1.49

local function startLoop()
    if loopRunning then return end -- ayni anda ikinci dongu acilmasin
    loopRunning = true

    CreateThread(function()
        while enabled do
            SetSuperJumpThisFrame(PlayerId())
            Wait(0)
        end
        loopRunning = false -- kapaninca thread tamamen sonlanir
    end)
end

RegisterNetEvent('zombi:client:toggle', function()
    enabled = not enabled

    if enabled then
        startLoop()
        exports.qbx_core:Notify('Super Jump aktif.', 'success')
    else
        exports.qbx_core:Notify('Super Jump pasif.', 'error')
    end
end)

local function setFastRun(state)
    fastRun = state
    SetRunSprintMultiplierForPlayer(PlayerId(), state and RUN_SPEED or 1.0)
end

RegisterNetEvent('zombi:client:toggleRun', function()
    setFastRun(not fastRun)

    if fastRun then
        exports.qbx_core:Notify('Hizli kosma aktif.', 'success')
    else
        exports.qbx_core:Notify('Hizli kosma pasif.', 'error')
    end
end)

-- /zombi: ikisini birden acar, ikisi de aciksa kapatir
RegisterNetEvent('zombi:client:toggleAll', function()
    local state = not (enabled and fastRun)

    enabled = state
    if state then startLoop() end
    setFastRun(state)

    exports.qbx_core:Notify(state and 'Zombi modu aktif.' or 'Zombi modu pasif.', state and 'success' or 'error')
end)

-- Script durdurulursa hizi normale dondur
AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() and fastRun then
        setFastRun(false)
    end
end)

-- Karakterden cikis yapilinca ozelligi kapat
RegisterNetEvent('QBCore:Client:OnPlayerUnload', function()
    enabled = false
    setFastRun(false)
end)

TriggerEvent('chat:addSuggestion', '/superjump', 'Super Jump ac/kapat (admin/god)')
TriggerEvent('chat:addSuggestion', '/fastrun', 'Hizli kosma ac/kapat (admin/god)')
TriggerEvent('chat:addSuggestion', '/zombi', 'Zombi modu ac/kapat (admin/god)')
TriggerEvent('chat:addSuggestion', '/z', 'Zombi modu ac/kapat (admin/god)')

-- Super Jump aktifken dusme hasarini engelle
CreateThread(function()
    while true do
        if enabled then
            local ped = PlayerPedId()

            SetEntityProofs(
                ped,
                false, -- Bullet
                false, -- Fire
                false, -- Explosion
                false, -- Collision
                true,  -- Melee
                false, -- Steam
                false, -- Drowning
                false  -- Unknown
            )

            Wait(500)
        else
            Wait(1000)
        end
    end
end)

