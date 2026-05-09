-- bp_mechanic sv_wrapper.lua
-- QBCore / ESX server-side framework wrapper

function GetFrameworkPlayer(src)
    if Config.framework == 'ESX' then
        local ESX = exports['es_extended']:getSharedObject()
        return ESX.GetPlayerFromId(src)
    elseif Config.framework == 'QBCORE' then
        local QBCore = exports['qb-core']:GetCoreObject()
        return QBCore.Functions.GetPlayer(src)
    end
    return nil
end

function GetPlayerJob(src)
    if Config.framework == 'ESX' then
        local xPlayer = GetFrameworkPlayer(src)
        if xPlayer then
            return { name = xPlayer.getJob().name, grade = xPlayer.getJob().grade }
        end
    elseif Config.framework == 'QBCORE' then
        local Player = GetFrameworkPlayer(src)
        if Player then
            local job = Player.PlayerData.job
            return { name = job.name, grade = job.grade.level }
        end
    end
    return { name = '', grade = 0 }
end

function GetPlayerName_(src)
    if Config.framework == 'ESX' then
        local xPlayer = GetFrameworkPlayer(src)
        if xPlayer then return xPlayer.getName() end
    elseif Config.framework == 'QBCORE' then
        local Player = GetFrameworkPlayer(src)
        if Player then
            return Player.PlayerData.charinfo.firstname .. ' ' .. Player.PlayerData.charinfo.lastname
        end
    end
    return GetPlayerName(src) or 'Unknown'
end

function GetPlayerIdentifier_(src)
    if Config.framework == 'ESX' then
        local xPlayer = GetFrameworkPlayer(src)
        if xPlayer then return xPlayer.identifier end
    elseif Config.framework == 'QBCORE' then
        local Player = GetFrameworkPlayer(src)
        if Player then return Player.PlayerData.citizenid end
    end
    return nil
end

function GetPlayerMoney(src)
    if Config.framework == 'ESX' then
        local xPlayer = GetFrameworkPlayer(src)
        if xPlayer then return xPlayer.getMoney() end
    elseif Config.framework == 'QBCORE' then
        local Player = GetFrameworkPlayer(src)
        if Player then return Player.Functions.GetMoney('cash') end
    end
    return 0
end

function GetPlayerBankMoney(src)
    if Config.framework == 'ESX' then
        local xPlayer = GetFrameworkPlayer(src)
        if xPlayer then
            local account = xPlayer.getAccount('bank')
            return account and account.money or 0
        end
    elseif Config.framework == 'QBCORE' then
        local Player = GetFrameworkPlayer(src)
        if Player then
            return (Player.PlayerData.money and Player.PlayerData.money['bank']) or 0
        end
    end
    return 0
end

function RemovePlayerMoney(src, amount)
    if Config.framework == 'ESX' then
        local xPlayer = GetFrameworkPlayer(src)
        if xPlayer then xPlayer.removeMoney(amount) end
    elseif Config.framework == 'QBCORE' then
        local Player = GetFrameworkPlayer(src)
        if Player then Player.Functions.RemoveMoney('cash', amount) end
    end
end

function AddPlayerMoney(src, amount)
    if Config.framework == 'ESX' then
        local xPlayer = GetFrameworkPlayer(src)
        if xPlayer then xPlayer.addMoney(amount) end
    elseif Config.framework == 'QBCORE' then
        local Player = GetFrameworkPlayer(src)
        if Player then Player.Functions.AddMoney('cash', amount) end
    end
end

function GetPlayerPlate(src)
    local identifier = GetPlayerIdentifier_(src)
    if not identifier then return nil end

    local result = MySQL.scalar.await(
        'SELECT ' .. Config.Columns.plate .. ' FROM ' .. Config.DataType .. ' WHERE ' .. Config.Columns.identifier .. ' = ? LIMIT 1',
        { identifier }
    )
    return result
end
