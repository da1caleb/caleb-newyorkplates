local ESX = exports['es_extended']:getSharedObject()

local function GenerateNYPlate()
    local plate
    local exists = true

    while exists do
        local letters = ""
        for i=1, Config.Letters do
            letters = letters .. string.char(math.random(65, 90))
        end

        local numbers = ""
        for i=1, Config.Numbers do
            numbers = numbers .. tostring(math.random(0, 9))
        end

        if Config.IncludeDash then
            plate = string.format("%s-%s", letters, numbers)
        else
            plate = letters .. numbers
        end

        local result = MySQL.scalar.await('SELECT plate FROM owned_vehicles WHERE plate = ?', { plate })
        if not result then
            exists = false
        end
    end

    return plate
end

local function UpdatePlateInDB(owner, oldPlate, newPlate, vehicleProps)
    MySQL.update.await(
        'UPDATE owned_vehicles SET plate = ?, vehicle = ? WHERE plate = ? AND owner = ?',
        { newPlate, json.encode(vehicleProps), oldPlate, owner }
    )
end

local function IsNYPlate(plate)
    if Config.IncludeDash then
        return string.match(plate, Config.Pattern) ~= nil
    else
        return #plate == (Config.Letters + Config.Numbers)
    end
end

RegisterNetEvent('caleb-newyorkplates:checkAndApply', function(vehicleNetId, plate, vehicleProps)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return end

    if not IsNYPlate(plate) then
        local newPlate = GenerateNYPlate()
        vehicleProps.plate = newPlate
        UpdatePlateInDB(xPlayer.identifier, plate, newPlate, vehicleProps)
        TriggerClientEvent('caleb-newyorkplates:applyPlate', src, vehicleNetId, newPlate)
    end
end)