if Link.vehiclekeys ~= 'p_vehiclekeys' then return end

local function strTrim(str)
    return string.gsub(str, '^%s*(.-)%s*$', '%1')
end

function GiveVehicleKeys(player, vehicle)
    local plate = strTrim(GetVehicleNumberPlateText(vehicle))
    local netId = NetworkGetNetworkIdFromEntity(vehicle)
  
    TriggerClientEvent('kq_link:client:p_vehiclekeys:giveKey', player, plate, netId)
end

function RemoveVehicleKeys(player, vehicle)
    local plate = strTrim(GetVehicleNumberPlateText(vehicle))
    local netId = NetworkGetNetworkIdFromEntity(vehicle)
  
    TriggerClientEvent('kq_link:client:p_vehiclekeys:removeKey', player, plate, netId, removeAll)
end
