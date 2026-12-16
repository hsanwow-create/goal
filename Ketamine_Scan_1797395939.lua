local v_u_1 = game:GetService("UserInputService")
local v_u_2 = {}
v_u_2.__index = v_u_2
local v3 = shared.liar
local v_u_4 = require(v3:awaitchild(script, "Bind"))
function v_u_2.new() -- name: new
    -- upvalues: (copy) v_u_2
    local v5 = v_u_2
    local v6 = setmetatable({}, v5)
    v6._binds = {}
    v6._connections = {}
    return v6
end
function v_u_2._request(p7, p8, p9, p10) -- name: _request
    if not p10 then
        local v11 = { p9.UserInputType, p9.KeyCode }
        for _, v12 in next, p7._binds do
            if not v12:hasTrigger(v11) then
                continue
            end
            v12[p8 and "activate" or "deactivate"](v12)
        end
    end
end
function v_u_2.createBind(p13, p14, p15) -- name: createBind
    -- upvalues: (copy) v_u_4
    if p13:findBind(p14) then
        p13:removeBind(p14)
    end
    local v16 = v_u_4.new(p14, p15)
    local v17 = p13._binds
    table.insert(v17, v16)
    return v16
end
function v_u_2.findBind(p18, p19) -- name: findBind
    for v20, v21 in next, p18._binds do
        if v21.name ~= p19 then
            continue
        end
        return v21, v20
    end
end
function v_u_2.removeBind(p22, p23) -- name: removeBind
    local v24, v25 = p22:findBind(p23)
    if v24 and v25 then
        v24:destroy()
        table.remove(p22._binds, v25)
    end
end
function v_u_2.run(p_u_26) -- name: run
    -- upvalues: (copy) v_u_1
    local v27 = p_u_26._connections
    local v28 = v_u_1.InputBegan
    table.insert(v27, v28:Connect(function(...)
        -- upvalues: (copy) p_u_26
        p_u_26:_request(true, ...)
    end))
    local v29 = p_u_26._connections
    local v30 = v_u_1.InputEnded
    table.insert(v29, v30:Connect(function(...)
        -- upvalues: (copy) p_u_26
        p_u_26:_request(false, ...)
    end))
end
return v_u_2
