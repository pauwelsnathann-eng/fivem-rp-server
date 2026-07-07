-- ============================================
-- CLIENT - PERSONNAGES
-- ============================================

RegisterNetEvent('character:spawn', function(charData)
    local char = charData
    
    -- Obtenir le modèle par défaut
    local modelHash = GetHashKey('a_m_m_business_1')
    
    RequestModel(modelHash)
    while not HasModelLoaded(modelHash) do
        Wait(10)
    end
    
    -- Spawn le joueur
    local x = char.x or 425.4
    local y = char.y or -979.5
    local z = char.z or 29.4
    local heading = char.heading or 0.0
    
    local ped = CreatePed(4, modelHash, x, y, z, heading, true, false)
    SetEntityAsMissionEntity(ped, true, true)
    SetPlayerModel(PlayerId(), modelHash)
    
    -- Teleport de la caméra
    SetEntityCoords(GetPlayerPed(-1), x, y, z, false, false, false, true)
    SetEntityHeading(GetPlayerPed(-1), heading)
    
    TriggerEvent('chat:addMessage', {
        args = {'✅ SPAWN', 'Bienvenue ' .. char.firstname .. '!'}
    })
end)

-- Commande pour afficher les infos du personnage
RegisterKeyMapping('mycharinfo', 'Voir mes infos', 'keyboard', 'F1')
RegisterCommand('mycharinfo', function()
    TriggerEvent('chat:addMessage', {
        args = {'ℹ️ COMMANDES', '/mychar /play /job /balance /givemoney'}
    })
end)