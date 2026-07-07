-- ============================================
-- SYSTÈME D'ARGENT
-- ============================================

local auth = exports['auth']

RegisterCommand('balance', function(source, args, rawCommand)
    if not auth:IsPlayerLoggedIn(source) then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'❌ ERREUR', 'Vous devez être connecté'}
        })
        return
    end
    
    local userId = auth:GetPlayerUserId(source)
    
    MySQL.Async.fetchAll('SELECT cash, bank FROM characters WHERE user_id = @user_id LIMIT 1', {
        ['@user_id'] = userId
    }, function(result)
        if result and #result > 0 then
            local cash = result[1].cash
            local bank = result[1].bank
            
            TriggerClientEvent('chat:addMessage', source, {
                args = {'💰 COMPTE', 'Cash: $' .. cash .. ' | Banque: $' .. bank}
            })
        end
    end)
end)

RegisterCommand('givemoney', function(source, args, rawCommand)
    if not auth:IsPlayerLoggedIn(source) then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'❌ ERREUR', 'Vous devez être connecté'}
        })
        return
    end
    
    local amount = tonumber(args[1]) or 0
    
    if amount <= 0 then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'❌ ERREUR', 'Usage: /givemoney <montant>'}
        })
        return
    end
    
    local userId = auth:GetPlayerUserId(source)
    
    MySQL.Async.execute('UPDATE characters SET cash = cash + @amount WHERE user_id = @user_id', {
        ['@amount'] = amount,
        ['@user_id'] = userId
    }, function(rowsChanged)
        if rowsChanged > 0 then
            TriggerClientEvent('chat:addMessage', source, {
                args = {'✅ ARGENT', 'Vous avez reçu $' .. amount}
            })
        end
    end)
end)

RegisterCommand('withdrawbank', function(source, args, rawCommand)
    if not auth:IsPlayerLoggedIn(source) then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'❌ ERREUR', 'Vous devez être connecté'}
        })
        return
    end
    
    local amount = tonumber(args[1]) or 0
    
    if amount <= 0 then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'❌ ERREUR', 'Usage: /withdrawbank <montant>'}
        })
        return
    end
    
    local userId = auth:GetPlayerUserId(source)
    
    MySQL.Async.fetchAll('SELECT bank FROM characters WHERE user_id = @user_id LIMIT 1', {
        ['@user_id'] = userId
    }, function(result)
        if result and #result > 0 then
            if result[1].bank >= amount then
                MySQL.Async.execute('UPDATE characters SET cash = cash + @amount, bank = bank - @amount WHERE user_id = @user_id', {
                    ['@amount'] = amount,
                    ['@user_id'] = userId
                }, function()
                    TriggerClientEvent('chat:addMessage', source, {
                        args = {'💸 RETRAIT', 'Vous avez retiré $' .. amount}
                    })
                end)
            else
                TriggerClientEvent('chat:addMessage', source, {
                    args = {'❌ ERREUR', 'Solde insuffisant'}
                })
            end
        end
    end)
end)

RegisterCommand('depositbank', function(source, args, rawCommand)
    if not auth:IsPlayerLoggedIn(source) then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'❌ ERREUR', 'Vous devez être connecté'}
        })
        return
    end
    
    local amount = tonumber(args[1]) or 0
    
    if amount <= 0 then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'❌ ERREUR', 'Usage: /depositbank <montant>'}
        })
        return
    end
    
    local userId = auth:GetPlayerUserId(source)
    
    MySQL.Async.fetchAll('SELECT cash FROM characters WHERE user_id = @user_id LIMIT 1', {
        ['@user_id'] = userId
    }, function(result)
        if result and #result > 0 then
            if result[1].cash >= amount then
                MySQL.Async.execute('UPDATE characters SET cash = cash - @amount, bank = bank + @amount WHERE user_id = @user_id', {
                    ['@amount'] = amount,
                    ['@user_id'] = userId
                }, function()
                    TriggerClientEvent('chat:addMessage', source, {
                        args = {'💳 DÉPÔT', 'Vous avez déposé $' .. amount}
                    })
                end)
            else
                TriggerClientEvent('chat:addMessage', source, {
                    args = {'❌ ERREUR', 'Vous n\'avez pas assez d\'argent'}
                })
            end
        end
    end)
end)