local v_u_1 = game:GetService("Workspace")
local v_u_2 = {}
v_u_2.__index = v_u_2
v_u_2.priority = -100
local v_u_3 = shared.liar
local v_u_4 = v_u_3.lib("signal")
local v_u_5 = v_u_3.lib("network")
function v_u_2.new() -- name: new
    -- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_4
    local v6 = v_u_2
    local v7 = setmetatable({}, v6)
    v7.profile = v_u_3.value(nil)
    v7.round = v_u_3.value(nil)
    v7.life = v_u_3.value("menu")
    v7.loadout = v_u_3.value(nil)
    v7.events = v_u_4.new()
    return v7
end
function v_u_2.timeLeft(p8) -- name: timeLeft
    -- upvalues: (copy) v_u_1
    local v9 = p8.round:get()
    if not v9 or (not v9.duration or v9.duration <= 0) then
        return (1 / 0)
    end
    local v10 = v9.startedAt + v9.duration - v_u_1:GetServerTimeNow()
    return math.max(0, v10)
end
function v_u_2.init(p_u_11) -- name: init
    -- upvalues: (copy) v_u_5
    v_u_5:channel("data/sync"):on(function(p12)
        -- upvalues: (copy) p_u_11
        p_u_11.profile:set(p12)
    end)
    v_u_5:channel("round/state"):on(function(p13)
        -- upvalues: (copy) p_u_11
        p_u_11.round:set(p13)
    end)
    v_u_5:channel("round/event"):on(function(p14, p15)
        -- upvalues: (copy) p_u_11
        p_u_11.events:fire(p14, p15 or {})
    end)
    v_u_5:channel("progress/levelUp"):on(function(p16)
        -- upvalues: (copy) p_u_11
        p_u_11.events:fire("levelUp", p16 or {})
    end)
    task.spawn(function()
        -- upvalues: (ref) v_u_5, (copy) p_u_11
        local v17 = v_u_5:request("data/get"):invoke()
        if type(v17) == "table" and p_u_11.profile:get() == nil then
            p_u_11.profile:set(v17)
        end
    end)
end
return v_u_2
