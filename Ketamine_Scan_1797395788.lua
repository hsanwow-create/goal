local v_u_1 = game:GetService("Workspace")
local v_u_2 = {}
v_u_2.__index = v_u_2
local v_u_3 = {
    0,
    0.05,
    0.16,
    0.2,
    0.36,
    0.42,
    0.55,
    0.58,
    0.7,
    0.76,
    0.84,
    0.87
}
function v_u_2.new() -- name: new
    -- upvalues: (copy) v_u_2
    local v4 = v_u_2
    local v5 = setmetatable({}, v4)
    v5.lit = true
    v5.items = {}
    v5.connections = {}
    v5.token = 0
    return v5
end
function v_u_2._track(p6, p7) -- name: _track
    local v8
    if p7:IsA("Light") then
        v8 = p7.Enabled
    elseif p7:IsA("SurfaceAppearance") then
        if p7.EmissiveStrength <= 0 then
            return
        end
        v8 = p7.EmissiveStrength
    else
        if not p7:IsA("BasePart") or p7.Material ~= Enum.Material.Neon then
            return
        end
        v8 = p7.Material
    end
    p6.items[p7] = v8
    if not p6.lit then
        if p7:IsA("Light") then
            p7.Enabled = false
            return
        end
        if p7:IsA("SurfaceAppearance") then
            p7.EmissiveStrength = 0
            return
        end
        p7.Material = Enum.Material.SmoothPlastic
    end
end
function v_u_2.bind(p_u_9, p10, p11) -- name: bind
    p_u_9:unbind()
    for _, v12 in { p11.lightsFolder, p11.lampsFolder } do
        local v13 = p10:FindFirstChild(v12)
        if not v13 then
            continue
        end
        for _, v14 in v13:GetDescendants() do
            p_u_9:_track(v14)
        end
        local v15 = p_u_9.connections
        local v16 = v13.DescendantAdded
        table.insert(v15, v16:Connect(function(p17)
            -- upvalues: (copy) p_u_9
            p_u_9:_track(p17)
        end))
        local v18 = p_u_9.connections
        local v19 = v13.DescendantRemoving
        table.insert(v18, v19:Connect(function(p20)
            -- upvalues: (copy) p_u_9
            p_u_9.items[p20] = nil
        end))
    end
end
function v_u_2.unbind(p21) -- name: unbind
    p21.token = p21.token + 1
    p21:setLit(true)
    for _, v22 in p21.connections do
        v22:Disconnect()
    end
    local v23 = p21.connections
    table.clear(v23)
    local v24 = p21.items
    table.clear(v24)
end
function v_u_2.setLit(p25, p26, p27) -- name: setLit
    if not p27 then
        p25.token = p25.token + 1
    end
    if p25.lit ~= p26 then
        p25.lit = p26
        for v28, v29 in p25.items do
            if v28:IsA("Light") then
                v28.Enabled = p26 and v29
            elseif v28:IsA("SurfaceAppearance") then
                v28.EmissiveStrength = p26 and v29 and v29 or 0
            else
                v28.Material = p26 and v29 and v29 or Enum.Material.SmoothPlastic
            end
        end
    end
end
function v_u_2.flicker(p_u_30, p31, p32) -- name: flicker
    -- upvalues: (copy) v_u_1, (copy) v_u_3
    p_u_30.token = p_u_30.token + 1
    local v_u_33 = p_u_30.token
    local v34 = v_u_1:GetServerTimeNow() - p31
    for v_u_35, v36 in v_u_3 do
        local v37 = v36 * p32 - v34
        if v37 < 0 then
            continue
        end
        task.delay(v37, function()
            -- upvalues: (copy) p_u_30, (copy) v_u_33, (copy) v_u_35
            if p_u_30.token == v_u_33 then
                p_u_30:setLit(v_u_35 % 2 == 0, true)
            end
        end)
    end
end
return v_u_2
