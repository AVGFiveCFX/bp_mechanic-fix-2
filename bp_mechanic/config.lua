Config = {}

Config.framework = GetResourceState("es_extended") == "started" and "ESX" or "QBCORE"  ---- 'ESX OR QBCORE'

Config.TargetSystem = GetResourceState("ox_target") == "started" and "ox" or "qb" --- ox , qb or custom

Config.SQLPlugin = 'oxmysql' -- or 'ghmattisql' or 'mysql-async'

Config.DataType = GetResourceState("es_extended") == "started" and "owned_vehicles" or "player_vehicles"  -- or 'owned_vehicles', 'player_vehicles'

Config.DebugMode = true

Config.DrawUi = 'ox' ---- ox , qb or custom

Config.saveDataBase = true ---- save mods in database


Config.Columns = { ---- !! Database settings !!
    identifier = GetResourceState("es_extended") == "started" and "owner" or 'citizenid', -- for esx 'owner', 'citizenid' or custom
    plate = 'plate',
    vehicle = GetResourceState("es_extended") == "started" and "vehicle" or 'mods' -- for esx 'vehicle', 'mods' or custom
}

Config.notifytype = GetResourceState("es_extended") == "started" and "oxnotify" or "qbnotify"  --- "oxnotify" , "esxnotify", "qbnotify"

Config.Settings = {
    repair = {label = 'Tamir', price = 1000},
    clean = {label = 'Temizleme', price = 200},
    color1 = {label = 'Renk 1', price = 50},
    color2 = {label = 'Renk 2', price = 50},
    neonColor = {label = 'Neon Renk', price = 50},
    smokeColor = {label = 'Duman Rengi', price = 50},
    pearlescent = {label = 'Sedef Rengi', price = 50},
    wheelColor = {label = 'Tekerlek Rengi', price = 50},
    extra = {label = 'Ekstra', price = 100}

}

Config.JobBillPercent = 100  --- %100 If you do 100%, all the money received from the customer goes into the till.


Config.Mechanics = {
    ['1'] = {
        label = 'Los Santos Mechanic Free', -- Garage / Mechanic name
        opentype = 'target', -- 'drawtext' or 'target'
        opensettings = {
            targetsize = 2.0,
            drawtextsize = 2.0,
            targettext = 'Open Mechanic', -- Text for qb-target
            drawtext = 'Mechanic', -- Text for drawtext
            settingsdrawtext = 'Mechanic Settings',
            key = 'E' -- Key for drawtext
        },
        blips = {
            sprite = 446, -- Blip icon
            color = 4,   -- Blip color
            scale = 0.6, -- Blip size
            label = "Los Santos Mechanic",-- Blip label
            coord = vector3(-211.661545, -1324.786865, 30.459351)
        },
        coords = {
            vector4(-211.661545, -1324.786865, 30.459351, 138.897629), -- Mechanic interaction point
            vector4(6944.23, 354.26, 58.03, 0.0), -- Yeni mekanik noktası
            -- Add more vector4 if needed for multiple mechanic points
        },
        settingscoord = vector4(-200.8703, -1317.698, 31.0893, 267.8997), -- Mechanic settings point
        job_access = {
            -- ['mechanic'] = 0, -- Access grade for normal mechanic menu
            -- ['police'] = 3, -- Example: police grade 3 can access mechanic menu
            -- -- Leave empty for everyone to access
        },
        settings_access = {
            ['mechanic'] = 1, -- Access grade for mechanic settings menu
            -- Leave empty or omit to restrict settings menu
        },
        mechanicvault = false,
        mechanicmaxvault = 100000,
        vehiclevaluepercent = 0.1,
        vehiclevalue = false,
        enablediscount = false,
        handlingsettings = true,
        freeupgradeclass = {
            [18] = true, -- emergency class , ex. police, ambulance vehicle.
	        [19] = true, -- military class
        }
    },


    ['2'] = {
        label = 'Los Santos Mechanic Premium', -- Garage / Mechanic name
        opentype = 'target', -- 'drawtext' or 'target'
        opensettings = {
            targetsize = 2.0,
            drawtextsize = 2.0,
            targettext = 'Open Mechanic', -- Text for qb-target
            drawtext = 'Mechanic', -- Text for drawtext
            settingsdrawtext = 'Mechanic Settings',
            key = 'E' -- Key for drawtext
        },
        blips = {
            sprite = 446, -- Blip icon
            color = 4,   -- Blip color
            scale = 0.6, -- Blip size
            label = "Los Santos Mechanic Premium",-- Blip label
            coord = vector3(-338.676910, -138.421982, 38.580933)
        },
        coords = {
            vector4(-338.676910, -138.421982, 38.580933, 0.0), -- Mechanic interaction point
            vector4(7906.34, -842.07, 47.56, 0.0), -- Yeni mekanik2 noktası
            vector4(7900.38, -844.58, 47.56, 0.0), -- Yeni mekanik2 yuvası
            -- Add more vector4 if needed for multiple mechanic points
        },
        settingscoord = vector4(-345.494507, -131.182419, 39.002197, 85.03), -- Mechanic settings point
        job_access = {
            ['mechanic'] = 0, -- Access grade for normal mechanic menu
            ['police'] = 3, -- Example: police grade 3 can access mechanic menu
            -- Leave empty for everyone to access
        },
        settings_access = {
            ['mechanic'] = 1, -- Access grade for mechanic settings menu
            -- Leave empty or omit to restrict settings menu
        },
        mechanicvault = true,
        mechanicmaxvault = 100000,
        vehiclevaluepercent = 0.1,
        vehiclevalue = false,
        enablediscount = false,
        handlingsettings = true,
        freeupgradeclass = {
            [18] = true, -- emergency class , ex. police, ambulance vehicle.
	        [19] = true, -- military class
        }
    },

    ['3'] = {
        label = 'Mekanik 3', -- Garage / Mechanic name
        opentype = 'drawtext', -- 'drawtext' or 'target'
        opensettings = {
            targetsize = 2.0,
            drawtextsize = 2.0,
            targettext = 'Mekanik 3', -- Text for qb-target
            drawtext = 'Mekanik 3', -- Text for drawtext
            settingsdrawtext = 'Mekanik 3 Ayarları',
            key = 'E' -- Key for drawtext
        },
        blips = {
            sprite = 446, -- Blip icon
            color = 4,   -- Blip color
            scale = 0.6, -- Blip size
            label = "Mekanik 3",-- Blip label
            coord = vector3(1711.6, 3687.43, 34.52)
        },
        coords = {
            vector4(1711.6, 3687.43, 34.52, 0.0), -- Mekanik3 ün araç yuvaları 1
            vector4(1708.81, 3692.19, 34.52, 0.0), -- Araç yuvası 2
            vector4(1705.72, 3697.43, 34.52, 0.0), -- Araç yuvası 3
            vector4(1697.14, 3706.54, 34.52, 0.0), -- Araç yuvası 4
            -- Add more vector4 if needed for multiple mechanic points
        },
        settingscoord = vector4(1711.6, 3687.43, 34.52, 0.0), -- Mechanic settings point
        job_access = {
            ['mechanic3'] = 0, -- Access grade for normal mechanic menu
            -- Leave empty for everyone to access
        },
        settings_access = {
            ['mechanic3'] = 1, -- Access grade for mechanic settings menu
            -- Leave empty or omit to restrict settings menu
        },
        mechanicvault = false,
        mechanicmaxvault = 100000,
        vehiclevaluepercent = 0.1,
        vehiclevalue = false,
        enablediscount = false,
        handlingsettings = true,
        freeupgradeclass = {
            [18] = true, -- emergency class , ex. police, ambulance vehicle.
	        [19] = true, -- military class
        }
    }
}



Config.VehicleValueList = { 
	[1] = {model = 'zentorno', value = 100000},
}



function SetupTarget(k, mechanic)
  
    for i, coords in ipairs(mechanic.coords) do
        if Config.TargetSystem == "ox" then
            local zone = exports.ox_target:addSphereZone({
                coords = vec3(coords.x, coords.y, coords.z),
                radius = mechanic.opensettings.targetsize or 2.0,
                debug = false,
                drawSprite = true,
                options = {
                    {
                        name = "mechanic_menu_"..k.."_"..i,
                        icon = 'fa-solid fa-tools',
                        label = mechanic.opensettings.targettext,
                        onSelect = function()
                            TriggerEvent("bp_mechanic:openMenu", k)
                        end
                    }
                }
            })
            table.insert(MechanicZones, zone)

        elseif Config.TargetSystem == "qb" then
            local zoneId = "mechanic_"..k.."_"..i
            exports['qb-target']:AddBoxZone(zoneId, vector3(coords.x, coords.y, coords.z), 2.0, 2.0, {
                name = zoneId,
                heading = coords.w,
                debugPoly = false,
                minZ = coords.z - 1.0,
                maxZ = coords.z + 1.0
            }, {
                options = {
                    {
                        icon = 'fa-solid fa-tools',
                        label = mechanic.opensettings.targettext,
                        action = function()
                            TriggerEvent("bp_mechanic:openMenu", k)
                        end
                    }
                },
                distance = mechanic.opensettings.targetsize or 2.0
            })
            table.insert(MechanicZones, zoneId)
        end
    end

    
    if mechanic.settingscoord then
        local s = mechanic.settingscoord
        if Config.TargetSystem == "ox" then
            local zone = exports.ox_target:addSphereZone({
                coords = vec3(s.x, s.y, s.z),
                radius = 2.0,
                debug = false,
                drawSprite = true,
                options = {
                    {
                        name = "mechanic_settings_"..k,
                        icon = 'fa-solid fa-gear',
                        label = "Mekanik Ayarları",
                        onSelect = function()
                            TriggerEvent("bp_mechanic:openSettings", k)
                        end
                    }
                }
            })
            table.insert(MechanicZones, zone)
        elseif Config.TargetSystem == "qb" then
            local zoneId = "mechanic_settings_"..k
            exports['qb-target']:AddBoxZone(zoneId, vector3(s.x, s.y, s.z), 2.0, 2.0, {
                name = zoneId,
                heading = s.w,
                debugPoly = false,
                minZ = s.z - 1.0,
                maxZ = s.z + 1.0
            }, {
                options = {
                    {
                        icon = 'fa-solid fa-gear',
                        label = "Mekanik Ayarları",
                        action = function()
                            TriggerEvent("bp_mechanic:openSettings", k)
                        end
                    }
                },
                distance = 2.0
            })
            table.insert(MechanicZones, zoneId)
        end
    end
end


Config.Notifys = {
    ["joberror"] = "Geçerli bir işiniz yok.",
    ["noinvehicle"] = "Mekanikleri kullanmak için aracın içinde olmalısınız.",
    ["freecamon"] = "Serbest kamera modu aktif. Butonları sağ alt köşede görebilirsiniz.",
    ["nomoney"] = "Yeterli paranız yok.",
    ["noconfirmbill"] = "Kişi faturayı reddetti.",
    ["confirmbill"] = "Fatura ödemesi başarılı.",
    ["safemaxprice"] = "Kasa limiti aşıldı!",
    ["successdeposit"] = "Para yatırma başarılı!",
    ["successwithdraw"] = "Para çekme başarılı!",
    ["restarting"] = "Ayarlar ve liste sıfırlandı.",
    ["partbuy"] = "Parça Satın Alma",
    ["partbuycustomer"] = "Parça Satın Alma (Müşteri)",
    ["deposit"] = "Para Yatır",
    ["withdraw"] = "Para Çek",
    ["driver"] = "Sürücü koltuğunda olmalısınız!",
    ["tyresmokeon"] = "Lastik dumanı AKTİF!",
    ["tyresmokeoff"] = "Lastik dumanı PASİF!",
    ["bulletprofon"] = "Kurşungeçirmez lastikler TAKILDI",
    ["bulletprofoff"] = "Kurşungeçirmez lastikler ÇIKARILDI",
    ["driftwheelon"] = "Drift lastikleri AKTİF",
    ["driftwheeloff"] = "Drift lastikleri PASİF"









        
}

function notifycustom(text,time, types)

end