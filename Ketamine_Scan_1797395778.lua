local v_u_1 = game:GetService("TweenService")
local v_u_2 = game:GetService("Workspace")
local v_u_3 = {}
v_u_3.__index = v_u_3
local v_u_4 = shared.liar.cfg("Barricade")
function v_u_3.new() -- name: new
    -- upvalues: (copy) v_u_3
    local v5 = v_u_3
    local v6 = setmetatable({}, v5)
    v6.active = {}
    v6.looping = false
    return v6
end
local function v_u_10(p7) -- name: partsOf
    local v8 = {}
    for _, v9 in p7:GetDescendants() do
        if not v9:IsA("BasePart") then
            continue
        end
        table.insert(v8, v9)
    end
    return v8
end
function v_u_3._appear(p_u_11, p_u_12) -- name: _appear
    -- upvalues: (copy) v_u_10, (copy) v_u_1, (copy) v_u_4
    local v_u_13 = v_u_10(p_u_12)
    p_u_11.active[p_u_12] = v_u_13
    local v_u_14 = p_u_12:GetPivot()
    local v_u_15 = Instance.new("NumberValue")
    v_u_15.Value = 1
    local v_u_18 = v_u_15.Changed:Connect(function(p16)
        -- upvalues: (copy) p_u_12, (copy) v_u_14, (copy) v_u_13
        if p_u_12.Parent then
            p_u_12:PivotTo(v_u_14 + Vector3.new(0, 1, 0) * (p16 * 1.5))
            for _, v17 in v_u_13 do
                v17.LocalTransparencyModifier = p16
            end
        end
    end)
    local v19 = v_u_1:Create(v_u_15, TweenInfo.new(v_u_4.effects.appear, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        ["Value"] = 0
    })
    v19.Completed:Once(function()
        -- upvalues: (copy) v_u_18, (copy) v_u_15, (copy) p_u_12, (copy) v_u_14, (copy) v_u_13
        v_u_18:Disconnect()
        v_u_15:Destroy()
        if p_u_12.Parent then
            p_u_12:PivotTo(v_u_14)
            for _, v20 in v_u_13 do
                v20.LocalTransparencyModifier = 0
            end
        end
    end)
    v19:Play()
    p_u_12.Destroying:Once(function()
        -- upvalues: (copy) p_u_11, (copy) p_u_12
        p_u_11.active[p_u_12] = nil
    end)
    p_u_11:_loop()
end
function v_u_3._loop(p_u_21) -- name: _loop
    -- upvalues: (copy) v_u_2, (copy) v_u_4
    if not p_u_21.looping then
        p_u_21.looping = true
        task.spawn(function()
            -- upvalues: (copy) p_u_21, (ref) v_u_2, (ref) v_u_4
            local v22 = false
            while next(p_u_21.active) do
                local v23 = v_u_2:GetServerTimeNow()
                v22 = not v22
                for v24, v25 in p_u_21.active do
                    if v24.Parent then
                        if (v24:GetAttribute("ExpiresAt") or (1 / 0)) - v23 > v_u_4.effects.blinkBefore then
                            continue
                        end
                        local v26 = v22 and 0.6 or 0
                        for _, v27 in v25 do
                            v27.LocalTransparencyModifier = v26
                        end
                    else
                        p_u_21.active[v24] = nil
                    end
                end
                task.wait(0.15)
            end
            p_u_21.looping = false
        end)
    end
end
function v_u_3._watchFolder(p_u_28, p29) -- name: _watchFolder
    for _, v30 in p29:GetChildren() do
        p_u_28:_appear(v30)
    end
    p29.ChildAdded:Connect(function(p31)
        -- upvalues: (copy) p_u_28
        p_u_28:_appear(p31)
    end)
end
function v_u_3._watchMap(p_u_32, p33) -- name: _watchMap
    local v34 = p33:FindFirstChild("Barricades")
    if v34 then
        p_u_32:_watchFolder(v34)
    end
    p33.ChildAdded:Connect(function(p35)
        -- upvalues: (copy) p_u_32
        if p35.Name == "Barricades" then
            p_u_32:_watchFolder(p35)
        end
    end)
end
function v_u_3.run(p_u_36) -- name: run
    -- upvalues: (copy) v_u_2
    local v37 = v_u_2:FindFirstChild("Map")
    if v37 then
        p_u_36:_watchMap(v37)
    end
    v_u_2.ChildAdded:Connect(function(p38)
        -- upvalues: (copy) p_u_36
        if p38.Name == "Map" then
            p_u_36:_watchMap(p38)
        end
    end)
end
return v_u_3
