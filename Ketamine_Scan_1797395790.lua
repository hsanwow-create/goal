game:GetService("ReplicatedStorage")
local v_u_1 = game:GetService("RunService")
local v_u_2 = {}
v_u_2.__index = v_u_2
local v_u_3 = v_u_1:IsStudio()
local v_u_4 = {
    ["distance"] = 0,
    ["quantity"] = 1
}
function v_u_2.new() -- name: new
    -- upvalues: (copy) v_u_2
    local v5 = v_u_2
    return setmetatable({}, v5)
end
function v_u_2._isCharacter(_, p6) -- name: _isCharacter
    if p6 then
        if p6.Parent then
            local v7 = p6:FindFirstAncestorOfClass("Model")
            if v7 then
                return v7:FindFirstChildOfClass("Humanoid") and true or false
            end
        end
    else
        return
    end
end
function v_u_2._createRay(_, ...) -- name: _createRay
    return workspace:Raycast(...)
end
function v_u_2._createParams(_, p8) -- name: _createParams
    local v9 = RaycastParams.new()
    v9.FilterType = Enum.RaycastFilterType.Exclude
    v9.IgnoreWater = true
    v9.FilterDescendantsInstances = p8 or {}
    return v9
end
function v_u_2._format(_, p10) -- name: _format
    local v11 = {}
    for _, v12 in next, p10 do
        if not v12 then
            continue
        end
        local v13 = {
            ["position"] = v12.Position,
            ["normal"] = v12.Normal,
            ["material"] = v12.Material,
            ["instance"] = v12.Instance
        }
        table.insert(v11, v13)
    end
    return v11
end
function v_u_2._validate(p14, p15, p16) -- name: _validate
    local v17 = p14:_createRay(p15, p16.direction)
    if v17 then
        local v18 = p14:_createRay(v17.Position, -p16.direction)
        if v18 then
            if (v18.Position - p15).Magnitude <= p16.penetration.distance then
                return v17, v18
            end
        end
    else
        return
    end
end
function v_u_2._attempt(p19, p20) -- name: _attempt
    local v21 = p19:_createParams(p20.exclude)
    if v21 then
        local v22 = p19:_createRay(p20.origin, p20.direction, v21)
        if v22 then
            if p19:_isCharacter(v22.Instance) then
                return false, v22
            else
                local v23, v24 = p19:_validate(v22.Position, p20)
                if v23 then
                    return p19:_isCharacter(v23.Instance), v23, v22, v24
                else
                    return false, v22
                end
            end
        else
            return false
        end
    else
        return
    end
end
function v_u_2.cast(p25, p26) -- name: cast
    -- upvalues: (copy) v_u_4
    if not p26 then
        return
    end
    if not (p26.origin and p26.direction) then
        return
    end
    if not p26.penetration then
        p26.penetration = v_u_4
    end
    local v27 = nil
    local v28 = 0
    local v29 = {}
    for _ = 1, p26.penetration.quantity do
        local v30, v31, v32 = p25:_attempt(p26)
        if not (v31 and v31.Instance) then
            break
        end
        p26.origin = v31.Position
        p26.exclude = { v31.Instance }
        v27 = v31
        for _, v33 in next, p25:_format({ v32, v31 }) or {} do
            table.insert(v29, v33)
        end
        if p25:_isCharacter(v31.Instance) then
            table.remove(v29, #v29)
            break
        end
        if not v30 then
            break
        end
        if v31.Instance.Transparency then
            break
        end
        v28 = v28 + 1
    end
    local v34 = {}
    local v35
    if v27 then
        v35 = v27.Position
    else
        v35 = v27
    end
    v34.position = v35
    local v36
    if v27 then
        v36 = v27.Normal
    else
        v36 = v27
    end
    v34.normal = v36
    local v37
    if v27 then
        v37 = v27.Instance
    else
        v37 = v27
    end
    v34.instance = v37
    if v27 then
        v27 = v27.Material
    end
    v34.material = v27
    v34.penetrations = v28
    return v34, v29
end
function v_u_2.visualize(_, p38, p39) -- name: visualize
    -- upvalues: (copy) v_u_3, (copy) v_u_1
    if v_u_3 then
        if p38 then
            if p39 then
                local v_u_40 = (v_u_1:IsClient() and script:FindFirstChild("Client") or script:FindFirstChild("Server")):Clone()
                v_u_40.Name = "__RAYCAST"
                v_u_40.Part1:PivotTo(CFrame.new(p38))
                v_u_40.Part2:PivotTo(CFrame.new(p39))
                v_u_40.Parent = workspace
                task.delay(3, function()
                    -- upvalues: (copy) v_u_40
                    if v_u_40 then
                        v_u_40:Destroy()
                    end
                end)
            end
        else
            return
        end
    else
        return
    end
end
return v_u_2
