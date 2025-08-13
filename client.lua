RegisterNetEvent('caleb-newyorkplates:applyPlate', function(vehicleNetId, newPlate)
    local veh = NetToVeh(vehicleNetId)
    if DoesEntityExist(veh) then
        SetVehicleNumberPlateText(veh, newPlate)
        SetVehicleNumberPlateTextIndex(veh, Config.PlateIndex)
    end
end)

-- Replace this with your garage/shop spawn event
RegisterNetEvent('esx:spawnVehicle', function(vehicleProps, vehicleNetId)
    TriggerServerEvent('caleb-newyorkplates:checkAndApply', vehicleNetId, vehicleProps.plate, vehicleProps)
end)