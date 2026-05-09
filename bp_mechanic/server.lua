-- bp_mechanic server.lua

local MechanicVaults = {}

for k, v in pairs(Config.Mechanics) do
    MechanicVaults[tostring(k)] = 0
end

-- ─── Load script ────────────────────────────────────────────────────────────

RegisterNetEvent('bp_mechanic:loadscript')
AddEventHandler('bp_mechanic:loadscript', function()
    local src = source
    local name = GetPlayerName_(src) or GetPlayerName(src)
    local id   = src

    TriggerClientEvent('bp_mechanic:loadscript:client', src, src, id, name)
end)

-- ─── Callbacks ───────────────────────────────────────────────────────────────

if Config.framework == 'ESX' then
    local ESX = nil
    TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

    ESX.RegisterServerCallback('bp_mechanic:getInfo', function(source, cb, mechanicid)
        local job = GetPlayerJob(source)
        cb({ name = job.name, grade = job.grade, vaultmoney = MechanicVaults[tostring(mechanicid)] or 0, bank = GetPlayerBankMoney(source) })
    end)

    ESX.RegisterServerCallback('bp_mechanic:getplayerlist', function(source, cb)
        local players = {}
        for _, playerId in ipairs(GetPlayers()) do
            local pid = tonumber(playerId)
            if pid ~= source then
                local pname = GetPlayerName_(pid)
                table.insert(players, { id = pid, name = pname })
            end
        end
        cb(players)
    end)

elseif Config.framework == 'QBCORE' then
    local QBCore = exports['qb-core']:GetCoreObject()

    QBCore.Functions.CreateCallback('bp_mechanic:getInfo', function(source, cb, mechanicid)
        local job = GetPlayerJob(source)
        cb({ name = job.name, grade = job.grade, vaultmoney = MechanicVaults[tostring(mechanicid)] or 0, bank = GetPlayerBankMoney(source) })
    end)

    QBCore.Functions.CreateCallback('bp_mechanic:getplayerlist', function(source, cb)
        local players = {}
        for _, playerId in ipairs(GetPlayers()) do
            local pid = tonumber(playerId)
            if pid ~= source then
                local pname = GetPlayerName_(pid)
                table.insert(players, { id = pid, name = pname })
            end
        end
        cb(players)
    end)
end

-- ─── Payment: player pays directly ──────────────────────────────────────────

RegisterNetEvent('bp_mechanic:pay')
AddEventHandler('bp_mechanic:pay', function(orderlist, totalprice, mechanicid)
    local src = source
    local mechanic = Config.Mechanics[tostring(mechanicid)]
    if not mechanic then return end

    local money = GetPlayerMoney(src)
    if money < totalprice then
        TriggerClientEvent('bp_mechanic:notify', src, Config.Notifys.nomoney, 2000, 'base', 'error')
        return
    end

    RemovePlayerMoney(src, totalprice)

    local vaultShare = math.floor(totalprice * (Config.JobBillPercent / 100))
    if mechanic.mechanicvault then
        local currentVault = MechanicVaults[tostring(mechanicid)] or 0
        if currentVault + vaultShare <= mechanic.mechanicmaxvault then
            MechanicVaults[tostring(mechanicid)] = currentVault + vaultShare
        else
            TriggerClientEvent('bp_mechanic:notify', src, Config.Notifys.safemaxprice, 3000, 'base', 'error')
        end
    end

    TriggerClientEvent('bp_mechanic:correct', src, orderlist, src)
end)

-- ─── Payment: mechanic performs work for free (nopay) ───────────────────────

RegisterNetEvent('bp_mechanic:nopay')
AddEventHandler('bp_mechanic:nopay', function(orderlist, totalprice, mechanicid)
    local src = source
    TriggerClientEvent('bp_mechanic:correct', src, orderlist, src)
end)

-- ─── Payment: send bill to another player ────────────────────────────────────

RegisterNetEvent('bp_mechanic:sendbilltoplayer')
AddEventHandler('bp_mechanic:sendbilltoplayer', function(orderlist, totalprice, mechanicid, targetid)
    local src = source
    local target = tonumber(targetid)

    if not GetPlayerName(target) then
        TriggerClientEvent('bp_mechanic:notify', src, 'Oyuncu bulunamadı.', 2000, 'base', 'error')
        return
    end

    TriggerClientEvent('bp_mechanic:billquestionstart', target, orderlist, totalprice, src, mechanicid)

    -- Timeout: auto-cancel after 255 seconds
    SetTimeout(255000, function()
        TriggerClientEvent('bp_mechanic:cancelpay', src)
    end)
end)

-- ─── Payment: target confirms or rejects bill ────────────────────────────────

RegisterNetEvent('bp_mechanic:confirmpay')
AddEventHandler('bp_mechanic:confirmpay', function(accepted, billdata)
    local src    = source
    local senderid  = billdata.senderid
    local orderlist = billdata.data
    local totalprice = billdata.totalprice
    local mechanicid = billdata.mechanicid
    local mechanic   = Config.Mechanics[tostring(mechanicid)]

    if not accepted then
        TriggerClientEvent('bp_mechanic:cancelpay', senderid)
        return
    end

    local money = GetPlayerMoney(src)
    if money < totalprice then
        TriggerClientEvent('bp_mechanic:notify', src, Config.Notifys.nomoney, 2000, 'base', 'error')
        TriggerClientEvent('bp_mechanic:cancelpay', senderid)
        return
    end

    RemovePlayerMoney(src, totalprice)

    local vaultShare = math.floor(totalprice * (Config.JobBillPercent / 100))
    if mechanic and mechanic.mechanicvault then
        local currentVault = MechanicVaults[tostring(mechanicid)] or 0
        if currentVault + vaultShare <= mechanic.mechanicmaxvault then
            MechanicVaults[tostring(mechanicid)] = currentVault + vaultShare
        else
            TriggerClientEvent('bp_mechanic:notify', senderid, Config.Notifys.safemaxprice, 3000, 'base', 'error')
        end
    end

    TriggerClientEvent('bp_mechanic:successpay', src)
    TriggerClientEvent('bp_mechanic:correct', senderid, orderlist, senderid)
end)

-- ─── Save mods to database ───────────────────────────────────────────────────

RegisterNetEvent('bp_mechanic:saveMods')
AddEventHandler('bp_mechanic:saveMods', function(vehprops)
    local src = source
    if not Config.saveDataBase then return end

    local identifier = GetPlayerIdentifier_(src)
    if not identifier then return end

    local encoded = json.encode(vehprops)

    MySQL.update(
        'UPDATE ' .. Config.DataType .. ' SET ' .. Config.Columns.vehicle .. ' = ? WHERE ' .. Config.Columns.identifier .. ' = ?',
        { encoded, identifier }
    )
end)

-- ─── Mechanic vault (safe) actions ──────────────────────────────────────────

RegisterNetEvent('bp_mechanic:safemoneyaction')
AddEventHandler('bp_mechanic:safemoneyaction', function(mechanicid, data)
    local src = source
    local mechanic = Config.Mechanics[tostring(mechanicid)]
    if not mechanic or not mechanic.mechanicvault then return end

    local amount = tonumber(data.amount) or 0
    if amount <= 0 then return end

    local vault = MechanicVaults[tostring(mechanicid)] or 0

    if data.action == 'deposit' then
        local money = GetPlayerMoney(src)
        if money < amount then
            TriggerClientEvent('bp_mechanic:notify', src, Config.Notifys.nomoney, 2000, 'base', 'error')
            return
        end
        if vault + amount > mechanic.mechanicmaxvault then
            TriggerClientEvent('bp_mechanic:notify', src, Config.Notifys.safemaxprice, 2000, 'base', 'error')
            return
        end
        RemovePlayerMoney(src, amount)
        MechanicVaults[tostring(mechanicid)] = vault + amount
        TriggerClientEvent('bp_mechanic:notify', src, Config.Notifys.successdeposit, 2000, 'base', 'success')
        TriggerClientEvent('bp_mechanic:writenewmoney', src, MechanicVaults[tostring(mechanicid)], 'successdeposit')

    elseif data.action == 'withdraw' then
        if vault < amount then
            TriggerClientEvent('bp_mechanic:notify', src, Config.Notifys.nomoney, 2000, 'base', 'error')
            return
        end
        MechanicVaults[tostring(mechanicid)] = vault - amount
        AddPlayerMoney(src, amount)
        TriggerClientEvent('bp_mechanic:notify', src, Config.Notifys.successwithdraw, 2000, 'base', 'success')
        TriggerClientEvent('bp_mechanic:writenewmoney', src, MechanicVaults[tostring(mechanicid)], 'successwithdraw')
    end
end)

AddEventHandler('onResourceStart', function(resourceName)
    if GetCurrentResourceName() ~= resourceName then return end
    print('[bp_mechanic] Server started successfully.')
end)
