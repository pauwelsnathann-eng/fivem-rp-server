-- ============================================
-- SYSTÈME D'EMPLOI
-- ============================================

local auth = exports['auth']

RegisterCommand('joblist', function(source, args, rawCommand)
    TriggerClientEvent('chat:addMessage', source, {
        args = {'💼 EMPLOIS', 'Liste des emplois disponibles'}
    })
    
    MySQL.Async.fetchAll('SELECT name, label, salary FROM jobs ORDER BY label', {}, function(result)
        if result and #result > 0 then
            for i, job in ipairs(result) do
                TriggerClientEvent('chat:addMessage', source, {
                    args = {'📝 JOB', job.label .. ' ($' .. job.salary .. '/heure)'}
                })
            end
        end
    end)
end)

RegisterCommand('job', function(source, args, rawCommand)
    if not auth:IsPlayerLoggedIn(source) then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'❌ ERREUR', 'Vous devez être connecté'}
        })
        return
    end
    
    local jobname = args[1]
    
    if not jobname then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'❌ ERREUR', 'Usage: /job <nom_emploi>'}
        })
        return
    end
    
    -- Vérifier que l'emploi existe
    MySQL.Async.fetchAll('SELECT label FROM jobs WHERE name = @name', {
        ['@name'] = jobname
    }, function(result)
        if result and #result > 0 then
            local userId = auth:GetPlayerUserId(source)
            
            MySQL.Async.execute('UPDATE characters SET job = @job, job_grade = 0 WHERE user_id = @user_id', {
                ['@job'] = jobname,
                ['@user_id'] = userId
            }, function()
                TriggerClientEvent('chat:addMessage', source, {
                    args = {'✅ EMPLOI', 'Vous êtes maintenant ' .. result[1].label}
                })
            end)
        else
            TriggerClientEvent('chat:addMessage', source, {
                args = {'❌ ERREUR', 'Emploi inexistant'}
            })
        end
    end)
end)

RegisterCommand('myjob', function(source, args, rawCommand)
    if not auth:IsPlayerLoggedIn(source) then
        TriggerClientEvent('chat:addMessage', source, {
            args = {'❌ ERREUR', 'Vous devez être connecté'}
        })
        return
    end
    
    local userId = auth:GetPlayerUserId(source)
    
    MySQL.Async.fetchAll('SELECT c.job, j.label, c.job_grade FROM characters c LEFT JOIN jobs j ON c.job = j.name WHERE c.user_id = @user_id LIMIT 1', {
        ['@user_id'] = userId
    }, function(result)
        if result and #result > 0 then
            TriggerClientEvent('chat:addMessage', source, {
                args = {'💼 MON EMPLOI', result[1].label .. ' (Grade: ' .. result[1].job_grade .. ')'}
            })
        end
    end)
end)

-- Système de salaire automatique
Citizen.CreateThread(function()
    while true do
        Wait(60000) -- Toutes les minutes (à adapter)
        
        MySQL.Async.fetchAll('SELECT c.id, c.user_id, j.salary FROM characters c LEFT JOIN jobs j ON c.job = j.name WHERE c.job != "unemployed"', {}, function(result)
            if result and #result > 0 then
                for i, char in ipairs(result) do
                    local salary = char.salary or 0
                    if salary > 0 then
                        MySQL.Async.execute('UPDATE characters SET cash = cash + @salary WHERE id = @id', {
                            ['@salary'] = salary,
                            ['@id'] = char.id
                        })
                    end
                end
            end
        end)
    end
end)