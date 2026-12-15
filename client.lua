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


-- Zombi modu: Dusme hasarini engelle
CreateThread(function()
    local fallProtectionActive = false

    while true do
        local ped = PlayerPedId()

        if enabled and (IsPedFalling(ped) or IsPedRagdoll(ped)) then
            if not fallProtectionActive then
                SetEntityProofs(
                    ped,
                    false, -- Mermi
                    false, -- Ates
                    false, -- Patlama
                    true,  -- Carpismaya karsi koruma
                    false, -- Yakin dovus
                    false, -- Buhar
                    false, -- P7
                    false  -- Bogulma
                )

                fallProtectionActive = true
            end
        else
            if fallProtectionActive then
                SetEntityProofs(
                    ped,
                    false, false, false, false,
                    false, false, false, false
                )

                fallProtectionActive = false
            end
        end

        Wait(0)
    end
end)
