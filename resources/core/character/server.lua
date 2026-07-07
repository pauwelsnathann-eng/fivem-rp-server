-- ============================================
-- GESTION DES PERSONNAGES
-- ============================================

local auth = exports['auth']

RegisterCommand('newchar', function(source, args, rawCommand)
    if not auth:IsPlayerLoggedIn(source) then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'❌ ERREUR', 'Vous devez être connecté'}
        })
        return
    end
    
    local firstname = args[1]
    local lastname = args[2]
    local age = tonumber(args[3]) or 25
    local gender = args[4] or 'M'
    
    if not firstname or not lastname then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'❌ ERREUR', 'Usage: /newchar <prenom> <nom> [age] [M/F]'}
        })
        return
    end
    
    local userId = auth:GetPlayerUserId(source)
    
    MySQL.Async.execute('INSERT INTO characters (user_id, firstname, lastname, age, gender) VALUES (@user_id, @firstname, @lastname, @age, @gender)', {
        ['@user_id'] = userId,
        ['@firstname'] = firstname,
        ['@lastname'] = lastname,
        ['@age'] = age,
        ['@gender'] = gender
    }, function(rowsChanged)
        if rowsChanged > 0 then
            TriggerClientEvent('chat:addMessage', source, {
                args = {'✅ PERSONNAGE', 'Personnage créé: ' .. firstname .. ' ' .. lastname}
            })
            TriggerEvent('character:load', source, userId)
        end
    end)
end)

RegisterCommand('mychar', function(source, args, rawCommand)
    if not auth:IsPlayerLoggedIn(source) then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'❌ ERREUR', 'Vous devez être connecté'}
        })
        return
    end
    
    local userId = auth:GetPlayerUserId(source)
    
    MySQL.Async.fetchAll('SELECT * FROM characters WHERE user_id = @user_id', {
        ['@user_id'] = userId
    }, function(result)
        if result and #result > 0 then
            for i, char in ipairs(result) do
                TriggerClientEvent('chat:addMessage', source, {
                    args = {'👤 PERSO', char.firstname .. ' ' .. char.lastname .. ' | Âge: ' .. char.age .. ' | Emploi: ' .. char.job}
                })
            end
        else
            TriggerClientEvent('chat:addMessage', source, {
                args = {'❌ INFO', 'Aucun personnage trouvé. Créez-en un: /newchar'}
            })
        end
    end)
end)

RegisterCommand('play', function(source, args, rawCommand)
    if not auth:IsPlayerLoggedIn(source) then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'❌ ERREUR', 'Vous devez être connecté'}
        })
        return
    end
    
    local charIndex = tonumber(args[1]) or 1
    local userId = auth:GetPlayerUserId(source)
    
    MySQL.Async.fetchAll('SELECT * FROM characters WHERE user_id = @user_id LIMIT 1 OFFSET ' .. (charIndex - 1), {
        ['@user_id'] = userId
    }, function(result)
        if result and #result > 0 then
            local char = result[1]
            TriggerEvent('character:spawn', source, char)
            TriggerClientEvent('character:spawn', source, char)
        else
            TriggerClientEvent('chat:addMessage', source, {
                args = {'❌ ERREUR', 'Personnage non trouvé'}
            })
        end
    end)
end)

-- Charger le personnage
RegisterNetEvent('character:spawn', function(charData)
    local char = charData
    
    -- Teleport le joueur à sa dernière position
    local x = char.x or 425.4
    local y = char.y or -979.5
    local z = char.z or 29.4
    local heading = char.heading or 0.0
    
    TriggerEvent('playerSpawned', {
        x = x,
        y = y,
        z = z,
        heading = heading
    })
end)