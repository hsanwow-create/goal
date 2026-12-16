local v_u_1 = {}
v_u_1.__index = v_u_1
local v_u_2 = shared.liar
local v_u_3 = v_u_2.lib("network")
local v_u_4 = v_u_2.cfg("Servers")
function v_u_1.new() -- name: new
    -- upvalues: (copy) v_u_1, (copy) v_u_4
    local v5 = v_u_1
    local v6 = setmetatable({}, v5)
    v6.kind = game.PlaceId == v_u_4.places.voice and "voice" or "main"
    v6.canVoice = nil
    v6.joining = false
    v6._pending = nil
    return v6
end
function v_u_1.canJoin(p7, p8) -- name: canJoin
    -- upvalues: (copy) v_u_4
    local v9 = v_u_4.places[p8]
    if type(v9) == "number" and v9 ~= game.PlaceId then
        return p8 ~= "voice" or p7.canVoice ~= false
    else
        return false
    end
end
function v_u_1.join(p_u_10, p_u_11, p_u_12) -- name: join
    -- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_4
    if not p_u_10.joining then
        p_u_10.joining = true
        task.spawn(function()
            -- upvalues: (ref) v_u_3, (copy) p_u_11, (copy) p_u_10, (copy) p_u_12, (ref) v_u_2, (ref) v_u_4
            local v13, v14 = v_u_3:request("servers/join"):invoke(p_u_11)
            p_u_10.joining = false
            if v13 then
                p_u_10._pending = p_u_12
            else
                v_u_2.interface("NotificationInterface"):notify("error", v14 == "studio" and v_u_4.text.studio or (v14 == "no_voice" and v_u_4.text.needVoice or v_u_4.text.failed))
                if v14 == "no_voice" then
                    p_u_10.canVoice = false
                end
                if p_u_12 then
                    p_u_12(false)
                end
            end
        end)
    end
end
function v_u_1.run(p_u_15) -- name: run
    -- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_4
    v_u_3:channel("servers/event"):on(function(p16)
        -- upvalues: (ref) v_u_2, (ref) v_u_4, (copy) p_u_15
        local v17 = v_u_2.interface("NotificationInterface")
        if p16 == "failed" then
            v17:notify("error", v_u_4.text.failed)
            local v18 = p_u_15._pending
            p_u_15._pending = nil
            if v18 then
                v18(false)
                return
            end
        elseif p16 == "noVoice" then
            v17:notify("error", v_u_4.text.noVoice, v_u_4.kickDelay)
        end
    end)
    task.spawn(function()
        -- upvalues: (ref) v_u_3, (copy) p_u_15
        local v19, v20 = v_u_3:request("servers/status"):invoke()
        p_u_15.kind = v19 == "voice" and "voice" or "main"
        p_u_15.canVoice = p_u_15.kind == "voice" and true or v20 == true
    end)
end
return v_u_1
