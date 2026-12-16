local v_u_1 = {}
v_u_1.__index = v_u_1
local v2 = shared.liar
local v_u_3 = v2.lib("signal")
v2.lib("maid")
function v_u_1.new(p4, p5) -- name: new
    -- upvalues: (copy) v_u_1, (copy) v_u_3
    local v6 = v_u_1
    local v7 = setmetatable({}, v6)
    v7.name = p4
    v7.enabled = true
    v7.bindActivated = v_u_3.new()
    v7.bindDeactivated = v_u_3.new()
    v7._triggers = {}
    v7:addTrigger(p5)
    return v7
end
function v_u_1.activate(p8) -- name: activate
    if p8.enabled then
        p8.bindActivated:fire()
        return p8
    end
end
function v_u_1.deactivate(p9) -- name: deactivate
    if p9.enabled then
        p9.bindDeactivated:fire()
        return p9
    end
end
function v_u_1.toggle(p10, p11) -- name: toggle
    if typeof(p11) == "boolean" then
        p10.enabled = p11
        return p10
    end
end
function v_u_1.hasTrigger(p12, p13) -- name: hasTrigger
    local v14 = typeof(p13) ~= "table" and { p13 } or p13
    for _, v15 in next, v14 do
        if typeof(v15) ~= "EnumItem" or not table.find(p12._triggers, v15) then
            continue
        end
        return true
    end
    return false
end
function v_u_1.addTrigger(p16, p17) -- name: addTrigger
    local v18 = typeof(p17) ~= "table" and { p17 } or p17
    for _, v19 in next, v18 do
        if typeof(v19) ~= "EnumItem" or table.find(p16._triggers, v19) then
            continue
        end
        local v20 = p16._triggers
        table.insert(v20, v19)
    end
    return p16
end
function v_u_1.removeTrigger(p21, p22) -- name: removeTrigger
    local v23 = typeof(p22) ~= "table" and { p22 } or p22
    for _, v24 in next, v23 do
        if typeof(v24) ~= "EnumItem" then
            continue
        end
        local v25 = table.find(p21._triggers, v24)
        if not v25 then
            continue
        end
        table.remove(p21._triggers, v25)
    end
    return p21
end
function v_u_1.destroy(p26) -- name: destroy
    local v27 = p26._triggers
    table.clear(v27)
    p26.name = nil
    p26.enabled = nil
    p26._triggers = nil
    p26.bindActivated:disconnectAll()
    p26.bindDeactivated:disconnectAll()
    p26.bindActivated = nil
    p26.bindDeactivated = nil
    setmetatable(p26, nil)
    table.clear(p26)
    table.freeze(p26)
end
return v_u_1
