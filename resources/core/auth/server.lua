-- ============================================
-- SYSTÈME D'AUTHENTIFICATION
-- ============================================

local loggedIn = {}

RegisterCommand('register', function(source, args, rawCommand)
    local username = args[1]
    local password = args[2]
    
    if not username or not password then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'❌ ERREUR', 'Usage: /register <username> <password>'}
        })
        return
    end
    
    if string.len(username) < 3 then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'❌ ERREUR', 'Le pseudo doit faire au moins 3 caractères'}
        })
        return
    end
    
    MySQL.Async.execute('INSERT INTO users (username, password) VALUES (@username, @password)', {
        ['@username'] = username,
        ['@password'] = password
    }, function(rowsChanged)
        if rowsChanged > 0 then
            TriggerClientEvent('chat:addMessage', source, {
                args = {'✅ SUCCÈS', 'Compte créé! Connectez-vous avec /login'}
            })
        else
            TriggerClientEvent('chat:addMessage', source, {
                args = {'❌ ERREUR', 'Cet utilisateur existe déjà'}
            })
        end
    end)
end)

RegisterCommand('login', function(source, args, rawCommand)
    local username = args[1]
    local password = args[2]
    
    if not username or not password then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'❌ ERREUR', 'Usage: /login <username> <password>'}
        })
        return
    end
    
    MySQL.Async.fetchAll('SELECT * FROM users WHERE username = @username', {
        ['@username'] = username
    }, function(result)
        if result and #result > 0 then
            if result[1].password == password then
                loggedIn[source] = {
                    userId = result[1].id,
                    username = result[1].username
                }
                
                TriggerClientEvent('chat:addMessage', source, {
                    args = {'✅ LOGIN', 'Bienvenue ' .. username .. '!'}
                })
                TriggerClientEvent('chat:addMessage', source, {
                    args = {'📝 INFO', 'Créez un personnage: /newchar <prenom> <nom> <age>'}
                })
            else
                TriggerClientEvent('chat:addMessage', source, {
                    args = {'❌ ERREUR', 'Mot de passe incorrect'}
                })
            end
        else
            TriggerClientEvent('chat:addMessage', source, {
                args = {'❌ ERREUR', 'Utilisateur non trouvé'}
            })
        end
    end)
end)

RegisterCommand('logout', function(source, args, rawCommand)
    if loggedIn[source] then
        loggedIn[source] = nil
        TriggerClientEvent('chat:addMessage', source, {
            args = {'👋 LOGOUT', 'Vous êtes déconnecté'}
        })
    else
        TriggerClientEvent('chat:addMessage', source, {
            args = {'❌ ERREUR', 'Vous n\'êtes pas connecté'}
        })
    end
end)

function IsPlayerLoggedIn(source)
    return loggedIn[source] ~= nil
end

function GetPlayerUserId(source)
    if loggedIn[source] then
        return loggedIn[source].userId
    end
    return nil
end

-- Export pour les autres ressources
exports('IsPlayerLoggedIn', IsPlayerLoggedIn)
exports('GetPlayerUserId', GetPlayerUserId)