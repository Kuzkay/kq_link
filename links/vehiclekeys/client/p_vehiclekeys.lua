if Link.vehiclekeys ~= 'p_vehiclekeys' then return end

RegisterNetEvent('kq_link:client:p_vehiclekeys:giveKey', function(plate, netId)
    exports['p_vehiclekeys']:createKey(plate, NetworkGetEntityFromNetworkId(netId))
end)

RegisterNetEvent('kq_link:client:p_vehiclekeys:removeKey', function(plate)
    exports['p_vehiclekeys']:removeKey(plate, nil, true)
end)
