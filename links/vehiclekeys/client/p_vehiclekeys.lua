if Link.vehiclekeys ~= 'p_vehiclekeys' then return end

RegisterNetEvent('kq_link:client:p_vehiclekeys:giveKey', function(plate, netId)
    return exports['p_vehiclekeys']:createKey(plate, netId)
end)

RegisterNetEvent('kq_link:client:p_vehiclekeys:removeKey', function(plate, netId)
    return exports['p_vehiclekeys']:removeKey(plate, netId, true)
end)
