-- ============================================
-- CLIENT - AUTHENTIFICATION
-- ============================================

-- Affichage du welcome message
Citizen.CreateThread(function()
    Wait(500)
    TriggerEvent('chat:addMessage', {
        args = {'🎮 FIVEM RP', 'Bienvenue! Utilisez /register et /login pour démarrer'}
    })
end)