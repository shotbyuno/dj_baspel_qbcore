local xSound = exports.xsound

RegisterNetEvent('dj_baspel:playMusic', function (YoutubeURL)
    local src = source
    local ped = GetPlayerPed(src)
    local coords = GetEntityCoords(ped)

    for k, v in pairs(Config.Locations) do
        local dist = #(coords - v.coords)
        if dist < 3 then
            local defaultVolume = Config.DefaultVolume

            xSound:PlayUrlPos(-1, v.name, YoutubeURL, defaultVolume, coords)
            xSound:Distance(-1, v.name, v.radius)
            v.isPlaying = true

            if Config.Debug then
                print('DEBUG dj_baspel | Music started at: '..coords..' radius: '..v.radius)
            end
        end
    end
end)

RegisterNetEvent('dj_baspel:stopMusic', function()
    local src = source
    local ped = GetPlayerPed(src)
    local coords = GetEntityCoords(ped)

    for k, v in pairs(Config.Locations) do
        local dist = #(coords - v.coords)
        if dist < 3 and v.isPlaying then
            v.isPlaying = false
            xSound:Destroy(-1, v.name)

            if Config.Debug then
                print('DEBUG dj_baspel | Music stopped at: '..coords)
            end
        end
    end
end)

RegisterNetEvent('dj_baspel:pauseMusic', function()
    local src = source
    local ped = GetPlayerPed(src)
    local coords = GetEntityCoords(ped)

    for k, v in pairs(Config.Locations) do
        local dist = #(coords - v.coords)
        if dist < 3 and v.isPlaying then
            v.isPlaying = false
            xSound:Pause(-1, v.name)

            if Config.Debug then
                print('DEBUG dj_baspel | Music paused at: '..coords)
            end
        end
    end
end)

RegisterNetEvent('dj_baspel:resumeMusic', function()
    local src = source
    local ped = GetPlayerPed(src)
    local coords = GetEntityCoords(ped)

    for k, v in pairs(Config.Locations) do
        local dist = #(coords - v.coords)
        if dist < 3 and not v.isPlaying then
            v.isPlaying = true
            xSound:Resume(-1, v.name)

            if Config.Debug then
                print('DEBUG dj_baspel | Music resumed at: '..coords)
            end
        end
    end
end)

RegisterNetEvent('dj_baspel:changeVolume', function(volume)
    local src = source
    local ped = GetPlayerPed(src)
    local coords = GetEntityCoords(ped)

    for k, v in pairs(Config.Locations) do
        local dist = #(coords - v.coords)
        if dist < 3 and v.isPlaying then
            local vol = tonumber(volume)
            if not vol then return end

            xSound:setVolume(-1, v.name, vol)

            if Config.Debug then
                print('DEBUG dj_baspel | Volume changed to: '..vol)
            end
        end
    end
end)
