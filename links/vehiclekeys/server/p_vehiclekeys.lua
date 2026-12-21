if Link.vehiclekeys ~= 'p_vehiclekeys' then return end

local function strTrim(str)
    return string.gsub(str, '^%s*(.-)%s*$', '%1')
end

function GiveVehicleKeys(player, vehicle)
    local plate = strTrim(GetVehicleNumberPlateText(vehicle))
    local netId = NetworkGetNetworkIdFromEntity(vehicle)
  
    TriggerClientEvent('link:vehiclekeys:giveKey', player, plate, netId)
end

function RemoveVehicleKeys(player, vehicle)
    local plate = strTrim(GetVehicleNumberPlateText(vehicle))
    local netId = NetworkGetNetworkIdFromEntity(vehicle)
  
    TriggerClientEvent('link:vehiclekeys:removeKey', player, plate, netId, removeAll)
end
