local v1 = game:GetService("Players")
local v_u_2 = {}
v_u_2.__index = v_u_2
local v_u_3 = shared.liar
local v_u_4 = v_u_3.lib("signal")
local v_u_5 = v_u_3.lib("network")
local v_u_6 = v1.LocalPlayer
local v_u_7 = {
    ["phase"] = "You can\'t join right now",
    ["escaped"] = "You escaped \226\128\148 wait for the next round",
    ["alive"] = "You are already in the game",
    ["cooldown"] = "Wait a moment before respawning",
    ["too_late"] = "Too late to join this round",
    ["spam"] = "Not so fast",
    ["invalid"] = "Couldn\'t join",
    ["no_spawnpoint"] = "No spawn point on this map",
    ["unknown"] = "Couldn\'t join"
}
local v_u_8 = {
    ["boot"] = "The round is loading",
    ["loading"] = "The round is loading",
    ["intermission"] = "The round is about to start",
    ["escape"] = "Escape in progress \226\128\148 joining is closed",
    ["results"] = "The round is over \226\128\148 wait for the next one",
    ["cleanup"] = "The round is over \226\128\148 wait for the next one"
}
function v_u_2.new() -- name: new
    -- upvalues: (copy) v_u_2, (copy) v_u_4
    local v9 = v_u_2
    local v10 = setmetatable({}, v9)
    v10.denied = v_u_4.new()
    v10.deathMenuDelay = 5
    return v10
end
function v_u_2.getLife(p11) -- name: getLife
    return p11._state.life:get()
end
function v_u_2.respawnIn(p12) -- name: respawnIn
    local v13 = (p12._respawnReadyAt or 0) - os.clock()
    return math.max(0, v13)
end
function v_u_2.deathEndsIn(p14) -- name: deathEndsIn
    local v15 = (p14._deathEndsAt or 0) - os.clock()
    return math.max(0, v15)
end
function v_u_2.respawn(p16) -- name: respawn
    -- upvalues: (copy) v_u_5
    if p16:getLife() ~= "dead" or p16._respawning then
        return false, "busy"
    end
    p16._respawning = true
    local v17, v18 = v_u_5:request("round/spawn"):invoke()
    p16._respawning = false
    if not v17 then
        p16:_deny(v18)
    end
    return v17, v18
end
function v_u_2._setLife(p19, p20) -- name: _setLife
    p19._state.life:set(p20)
end
function v_u_2.requestPlay(p_u_21) -- name: requestPlay
    -- upvalues: (copy) v_u_5
    if p_u_21:getLife() ~= "menu" then
        return false, "busy"
    end
    p_u_21:_setLife("requesting")
    local v22, v23 = v_u_5:request("round/spawn"):invoke()
    if v22 then
        if p_u_21:getLife() == "requesting" then
            task.delay(5, function()
                -- upvalues: (copy) p_u_21
                if p_u_21:getLife() == "requesting" then
                    p_u_21:_setLife("menu")
                    p_u_21:_deny("unknown")
                end
            end)
        end
        return true, "ok"
    end
    if p_u_21:getLife() == "requesting" then
        p_u_21:_setLife("menu")
    end
    p_u_21:_deny(v23)
    return false, v23
end
function v_u_2.spectate(p24) -- name: spectate
    if p24:getLife() ~= "menu" then
        return false
    end
    p24:_setLife("spectating")
    return true
end
function v_u_2.stopSpectate(p25) -- name: stopSpectate
    if p25:getLife() == "spectating" then
        p25:_setLife("menu")
    end
end
function v_u_2._deny(p26, p27) -- name: _deny
    -- upvalues: (copy) v_u_7, (copy) v_u_8, (copy) v_u_3
    local v28 = v_u_7[p27] or "Couldn\'t join"
    if p27 == "phase" then
        local v29 = p26._state.round:get()
        if v29 then
            v28 = v_u_8[v29.phase] or v28
        end
    end
    v_u_3.logger.info("spawn denied:", p27)
    p26.denied:fire(p27, v28)
end
function v_u_2._onEvent(p30, p31, p32) -- name: _onEvent
    -- upvalues: (copy) v_u_3
    local v33 = p30:getLife()
    if p31 == "spawned" then
        if v33 ~= "playing" then
            p30._state.loadout:set(p32.loadout)
            p30:_setLife("playing")
        end
    elseif p31 == "died" then
        if v33 == "playing" then
            p30:_setLife("dead")
        end
        local v34 = os.clock()
        if p32 then
            p32 = p32.respawnIn
        end
        p30._respawnReadyAt = v34 + (tonumber(p32) or 0)
    elseif p31 == "escaped" then
        if v33 == "playing" then
            p30:_setLife("escaped")
            return
        end
    elseif p31 == "roundEnded" then
        if v33 == "playing" or (v33 == "dead" or (v33 == "escaped" or v33 == "spectating")) then
            p30:_setLife("menu")
            return
        end
    elseif p31 == "reward" then
        local v35 = v_u_3.logger.info
        local v36 = p32.money or 0
        local v37 = p32.xp or 0
        local v38 = p32.reason
        v35(("reward: +%d alum, +%d xp (%s)"):format(v36, v37, (tostring(v38))))
    end
end
function v_u_2._onLife(p_u_39, p40, p41) -- name: _onLife
    if p40 == "playing" then
        p_u_39:_startGame()
        return
    elseif p40 == "dead" then
        p_u_39:_stopGame()
        local v_u_42 = (p_u_39._deathToken or 0) + 1
        p_u_39._deathToken = v_u_42
        p_u_39._deathEndsAt = os.clock() + 5
        task.delay(5, function()
            -- upvalues: (copy) p_u_39, (copy) v_u_42
            if p_u_39:getLife() == "dead" and p_u_39._deathToken == v_u_42 then
                p_u_39:_setLife("menu")
            end
        end)
        return
    elseif p40 == "escaped" then
        p_u_39:_stopGame()
        p_u_39:_setLife("menu")
    elseif p40 == "menu" and p41 == "playing" then
        p_u_39:_stopGame()
    end
end
function v_u_2._startGame(p43) -- name: _startGame
    -- upvalues: (copy) v_u_6
    if (v_u_6.Character or v_u_6.CharacterAdded:Wait()):WaitForChild("Humanoid", 10) then
        p43._loadout:enableViewModel()
        p43._camera:setView("first")
        p43._movement:enable()
    else
        p43:_setLife("menu")
    end
end
function v_u_2._stopGame(p44) -- name: _stopGame
    p44._camera:setView("third")
    p44._loadout:clearLoadout()
    p44._viewmodels:cleanup()
    p44._movement:disable()
    p44._state.loadout:set(nil)
end
function v_u_2.init(p_u_45) -- name: init
    -- upvalues: (copy) v_u_3
    p_u_45._state = v_u_3.controller("StateController")
    p_u_45._loadout = v_u_3.controller("LoadoutController")
    p_u_45._camera = v_u_3.controller("CameraController")
    p_u_45._movement = v_u_3.controller("MovementController")
    p_u_45._viewmodels = v_u_3.controller("ViewmodelController")
    p_u_45._state.events:connect(function(p46, p47)
        -- upvalues: (copy) p_u_45
        p_u_45:_onEvent(p46, p47)
    end)
    v_u_3.controller("CharacterController").characterDied:connect(function()
        -- upvalues: (copy) p_u_45
        if p_u_45:getLife() == "playing" then
            p_u_45:_setLife("dead")
        end
    end)
    local v_u_48 = nil
    p_u_45._state.life:connect(function(p49)
        -- upvalues: (ref) v_u_48, (copy) p_u_45
        local v50 = v_u_48
        v_u_48 = p49
        if v50 ~= nil then
            p_u_45:_onLife(p49, v50)
        end
    end)
end
return v_u_2
