local v_u_1 = game:GetService("CollectionService")
local v2 = game:GetService("Players")
local v_u_3 = game:GetService("TweenService")
local v_u_4 = game:GetService("RunService")
local v_u_5 = {}
v_u_5.__index = v_u_5
local v_u_6 = shared.liar
local v_u_7 = v_u_6.lib("signal")
local v_u_8 = v_u_6.lib("network")
local v_u_9 = v_u_6.cfg("Doors")
local v_u_10 = v2.LocalPlayer
local v_u_11 = v_u_6.cfg("Difficulty")
function v_u_5.new() -- name: new
    -- upvalues: (copy) v_u_5, (copy) v_u_7
    local v12 = v_u_5
    local v13 = setmetatable({}, v12)
    v13._opened = setmetatable({}, {
        ["__mode"] = "k"
    })
    v13._markers = {}
    v13._labels = {}
    v13._labelBeats = {}
    v13._watched = setmetatable({}, {
        ["__mode"] = "k"
    })
    v13._pending = false
    v13.exitResult = v_u_7.new()
    return v13
end
local function v_u_17(p14) -- name: partsOf
    -- upvalues: (copy) v_u_1, (copy) v_u_9
    if p14:IsA("BasePart") then
        return { p14 }
    end
    local v15 = {}
    for _, v16 in p14:GetDescendants() do
        if not v16:IsA("BasePart") or v_u_1:HasTag(v16, v_u_9.tags.trigger) then
            continue
        end
        table.insert(v15, v16)
    end
    return v15
end
function v_u_5._markExit(p_u_18, p_u_19) -- name: _markExit
    -- upvalues: (copy) v_u_9
    if v_u_9.highlight.zone then
        if not p_u_18._markers[p_u_19] then
            local v20 = v_u_9.highlight
            local v_u_21 = Instance.new("Part")
            v_u_21.Name = "ExitMarker"
            v_u_21.Anchored = true
            v_u_21.CanCollide = false
            v_u_21.CanQuery = false
            v_u_21.CanTouch = false
            v_u_21.CastShadow = false
            v_u_21.Material = Enum.Material.Neon
            v_u_21.Color = v20.color
            v_u_21.Transparency = v20.zoneTransparency
            v_u_21.CFrame = p_u_19.CFrame
            v_u_21.Size = p_u_19.Size
            local v22 = v20.fillTransparency
            local v23 = v_u_9.highlight
            local v24 = Instance.new("Highlight")
            v24.Adornee = v_u_21
            v24.FillColor = v23.color
            v24.OutlineColor = v23.color
            v24.FillTransparency = v22
            v24.OutlineTransparency = v23.outlineTransparency
            v24.DepthMode = v23.throughWalls and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
            v24.Parent = v_u_21
            v_u_21.Parent = workspace.CurrentCamera
            p_u_18._markers[p_u_19] = v_u_21
            p_u_19.Destroying:Once(function() -- name: remove
                -- upvalues: (copy) p_u_18, (copy) p_u_19, (copy) v_u_21
                if p_u_18._markers[p_u_19] == v_u_21 then
                    v_u_21:Destroy()
                    p_u_18._markers[p_u_19] = nil
                end
            end)
            p_u_19:GetAttributeChangedSignal("Open"):Connect(function()
                -- upvalues: (copy) p_u_19, (copy) p_u_18, (copy) v_u_21
                if not p_u_19:GetAttribute("Open") then
                    if p_u_18._markers[p_u_19] ~= v_u_21 then
                        return
                    end
                    v_u_21:Destroy()
                    p_u_18._markers[p_u_19] = nil
                end
            end)
        end
    else
        return
    end
end
function v_u_5._labelDoor(p_u_25, p_u_26) -- name: _labelDoor
    -- upvalues: (copy) v_u_9, (copy) v_u_4, (copy) v_u_10
    local v_u_27 = v_u_9.highlight
    if v_u_27.label and not p_u_25._labels[p_u_26] then
        local v28, v29 = p_u_26:GetBoundingBox()
        local v_u_30 = Instance.new("Part")
        v_u_30.Name = "ExitLabelAnchor"
        v_u_30.Anchored = true
        v_u_30.CanCollide = false
        v_u_30.CanQuery = false
        v_u_30.CanTouch = false
        v_u_30.Transparency = 1
        v_u_30.Size = Vector3.new(1, 1, 1)
        local v31 = v28.Position
        local v32 = v29.Y / 2 + v_u_27.label.offsetY
        v_u_30.Position = v31 + Vector3.new(0, v32, 0)
        local v33 = Instance.new("BillboardGui")
        v33.Name = "ExitLabel"
        v33.AlwaysOnTop = true
        v33.LightInfluence = 0
        v33.MaxDistance = (1 / 0)
        v33.Size = v_u_27.label.size
        v33.Adornee = v_u_30
        local v_u_34 = Instance.new("TextLabel")
        v_u_34.BackgroundTransparency = 1
        v_u_34.Size = UDim2.fromScale(1, 1)
        v_u_34.Font = Enum.Font.Code
        v_u_34.TextScaled = true
        v_u_34.TextColor3 = v_u_27.color
        v_u_34.TextStrokeTransparency = 0.4
        v_u_34.Text = v_u_27.label.text
        v_u_34.Parent = v33
        v33.Parent = v_u_30
        v_u_30.Parent = workspace.CurrentCamera
        p_u_25._labels[p_u_26] = v_u_30
        local v_u_35 = 0.5
        p_u_25._labelBeats[p_u_26] = v_u_4.Heartbeat:Connect(function(p36)
            -- upvalues: (ref) v_u_35, (copy) p_u_26, (copy) p_u_25, (ref) v_u_10, (copy) v_u_34, (copy) v_u_27, (copy) v_u_30
            v_u_35 = v_u_35 + p36
            if v_u_35 < 0.5 then
                return
            else
                v_u_35 = 0
                if p_u_26.Parent then
                    local v37 = v_u_10.Character
                    if v37 then
                        v37 = v37:FindFirstChild("HumanoidRootPart")
                    end
                    if v37 then
                        local v38 = v_u_34
                        local v39 = v_u_27.label.text
                        local v40 = (v37.Position - v_u_30.Position).Magnitude / 3.57
                        v38.Text = ("%s \194\183 %dm"):format(v39, (math.floor(v40)))
                    end
                else
                    p_u_25:_unlabelDoor(p_u_26)
                end
            end
        end)
    end
end
function v_u_5._unlabelDoor(p41, p42) -- name: _unlabelDoor
    local v43 = p41._labelBeats[p42]
    if v43 then
        v43:Disconnect()
    end
    p41._labelBeats[p42] = nil
    local v44 = p41._labels[p42]
    if v44 then
        v44:Destroy()
    end
    p41._labels[p42] = nil
end
function v_u_5._close(p45, p46) -- name: _close
    p45:_unlabelDoor(p46)
    local v47 = p45._opened[p46]
    if v47 then
        p45._opened[p46] = nil
        local v48 = p46:FindFirstChild("ExitHighlight")
        if v48 then
            v48:Destroy()
        end
        if v47.tween then
            v47.tween:Cancel()
        end
        for v49, v50 in v47.leaves or {} do
            if not v49.Parent then
                continue
            end
            v49:PivotTo(v50)
        end
        for v51, v52 in v47.collision do
            if not v51.Parent then
                continue
            end
            v51.CanCollide = v52
        end
    end
end
function v_u_5._open(p_u_53, p_u_54, p55) -- name: _open
    -- upvalues: (copy) v_u_17, (copy) v_u_9, (copy) v_u_1, (copy) v_u_3
    if p_u_53._opened[p_u_54] then
        return
    else
        local v56 = {}
        for _, v57 in v_u_17(p_u_54) do
            v56[v57] = v57.CanCollide
        end
        p_u_53._opened[p_u_54] = {
            ["pivot"] = p_u_54:GetPivot(),
            ["collision"] = v56
        }
        p_u_53:_labelDoor(p_u_54)
        local v58 = v_u_9.highlight.doorFillTransparency
        local v59 = v_u_9.highlight
        local v60 = Instance.new("Highlight")
        v60.Adornee = p_u_54
        v60.FillColor = v59.color
        v60.OutlineColor = v59.color
        v60.FillTransparency = v58
        v60.OutlineTransparency = v59.outlineTransparency
        v60.DepthMode = v59.throughWalls and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
        v60.Name = "ExitHighlight"
        v60.Parent = p_u_54
        local v61 = {}
        for _, v62 in p_u_54:GetChildren() do
            if v62.Name ~= "Left" and v62.Name ~= "Right" or not (v62:IsA("BasePart") or v62:IsA("Model")) then
                continue
            end
            table.insert(v61, v62)
        end
        if #v61 == 0 then
            warn("[DoorController] \209\131 \208\180\208\178\208\181\209\128\208\184 \208\178\209\139\209\133\208\190\208\180\208\176 \208\189\208\181\209\130 \209\129\209\130\208\178\208\190\209\128\208\190\208\186 Left/Right: " .. p_u_54:GetFullName())
            return
        else
            local v63 = p_u_54:GetBoundingBox().Position
            local v64 = nil
            for _, v65 in v_u_1:GetTagged(v_u_9.tags.trigger) do
                if not v65:IsA("BasePart") or v65:GetAttribute("ExitId") ~= p_u_54:GetAttribute("ExitId") then
                    continue
                end
                v64 = v65.Position - v63
            end
            local v_u_66 = {}
            for _, v67 in v61 do
                local v68 = v67:GetPivot()
                local v69 = v68:PointToObjectSpace(v67:IsA("Model") and v67:GetBoundingBox().Position or v67.Position)
                local v70 = v67.Name == "Left" and 90 or -90
                local v71 = math.rad(v70)
                if v64 then
                    local v72 = ((v68 * CFrame.Angles(0, 1.5707963267948966, 0)):PointToWorldSpace(v69) - v63):Dot(v64) >= 0 and 90 or -90
                    v71 = math.rad(v72)
                end
                v_u_66[v67] = {
                    ["from"] = v68,
                    ["to"] = v68 * CFrame.Angles(0, v71, 0)
                }
            end
            local v73 = {}
            for v74, v75 in v_u_66 do
                v73[v74] = v75.from
            end
            p_u_53._opened[p_u_54].leaves = v73
            local function v_u_79() -- name: finish
                -- upvalues: (copy) p_u_54, (copy) v_u_66, (ref) v_u_17
                if p_u_54.Parent then
                    for v76, v77 in v_u_66 do
                        v76:PivotTo(v77.to)
                        for _, v78 in v_u_17(v76) do
                            v78.CanCollide = false
                        end
                    end
                end
            end
            if p55 then
                v_u_79()
            else
                local v_u_80 = Instance.new("NumberValue")
                v_u_80.Value = 0
                local v_u_84 = v_u_80.Changed:Connect(function(p81)
                    -- upvalues: (copy) p_u_54, (copy) v_u_66
                    if p_u_54.Parent then
                        for v82, v83 in v_u_66 do
                            v82:PivotTo(v83.from:Lerp(v83.to, p81))
                        end
                    end
                end)
                local v85 = v_u_3:Create(v_u_80, TweenInfo.new(v_u_9.openTime, v_u_9.easingStyle, v_u_9.easingDirection), {
                    ["Value"] = 1
                })
                v85.Completed:Once(function()
                    -- upvalues: (copy) v_u_84, (copy) v_u_80, (copy) p_u_53, (copy) p_u_54, (copy) v_u_79
                    v_u_84:Disconnect()
                    v_u_80:Destroy()
                    if p_u_53._opened[p_u_54] then
                        v_u_79()
                    end
                end)
                p_u_53._opened[p_u_54].tween = v85
                v85:Play()
            end
        end
    end
end
function v_u_5._watchDoor(p_u_86, p_u_87) -- name: _watchDoor
    if not p_u_86._watched[p_u_87] then
        p_u_86._watched[p_u_87] = true
        p_u_87.Destroying:Once(function()
            -- upvalues: (copy) p_u_86, (copy) p_u_87
            p_u_86:_unlabelDoor(p_u_87)
        end)
        if p_u_87:GetAttribute("Open") then
            p_u_86:_open(p_u_87, true)
        end
        p_u_87:GetAttributeChangedSignal("Open"):Connect(function()
            -- upvalues: (copy) p_u_87, (copy) p_u_86
            if p_u_87:GetAttribute("Open") then
                p_u_86:_open(p_u_87, false)
            else
                p_u_86:_close(p_u_87)
            end
        end)
    end
end
function v_u_5._requestExit(p_u_88, p89) -- name: _requestExit
    -- upvalues: (copy) v_u_8
    if p_u_88._pending then
        return
    elseif p_u_88._state.life:get() == "playing" then
        p_u_88._pending = true
        local v90, v91 = v_u_8:request("round/exit"):invoke(p89:GetAttribute("ExitId"))
        p_u_88.exitResult:fire(v90 == true, v91)
        task.delay(0.5, function()
            -- upvalues: (copy) p_u_88
            p_u_88._pending = false
        end)
    end
end
function v_u_5._watchTrigger(p_u_92, p_u_93) -- name: _watchTrigger
    -- upvalues: (copy) v_u_10
    if not p_u_92._watched[p_u_93] then
        p_u_92._watched[p_u_93] = true
        if p_u_93:GetAttribute("Open") then
            p_u_92:_markExit(p_u_93)
        end
        p_u_93:GetAttributeChangedSignal("Open"):Connect(function()
            -- upvalues: (copy) p_u_93, (copy) p_u_92
            if p_u_93:GetAttribute("Open") then
                p_u_92:_markExit(p_u_93)
            end
        end)
        p_u_93.Touched:Connect(function(p94)
            -- upvalues: (ref) v_u_10, (copy) p_u_93, (copy) p_u_92
            local v95 = v_u_10.Character
            if v95 and p94:IsDescendantOf(v95) then
                if p_u_93:GetAttribute("Open") then
                    p_u_92:_requestExit(p_u_93)
                end
            else
                return
            end
        end)
    end
end
local function v_u_112(p96, p97) -- name: distanceToZone
    local v98 = p96.CFrame:PointToObjectSpace(p97)
    local v99 = p96.Size / 2
    local v100 = v98.X
    local v101 = -v99.X
    local v102 = v99.X
    local v103 = math.clamp(v100, v101, v102)
    local v104 = v98.Y
    local v105 = -v99.Y
    local v106 = v99.Y
    local v107 = math.clamp(v104, v105, v106)
    local v108 = v98.Z
    local v109 = -v99.Z
    local v110 = v99.Z
    local v111 = math.clamp(v108, v109, v110)
    return (v98 - Vector3.new(v103, v107, v111)).Magnitude
end
function v_u_5._nearOpenExit(_, p113, p114) -- name: _nearOpenExit
    -- upvalues: (copy) v_u_1, (copy) v_u_9, (copy) v_u_112
    for _, v115 in v_u_1:GetTagged(v_u_9.tags.trigger) do
        if not v115:IsA("BasePart") or (not v115:GetAttribute("Open") or v_u_112(v115, p113) > p114) then
            continue
        end
        return true
    end
    return false
end
function v_u_5._watchCamping(p_u_116) -- name: _watchCamping
    -- upvalues: (copy) v_u_11, (copy) v_u_10, (copy) v_u_8, (copy) v_u_4
    local v_u_117 = v_u_11.camping
    if v_u_117.enabled then
        local v_u_118 = 0
        local v_u_119 = false
        local v_u_120 = 0
        local v_u_121 = nil
        v_u_10:GetAttributeChangedSignal("Camper"):Connect(function()
            -- upvalues: (ref) v_u_10
            v_u_10:GetAttribute("Camper")
        end)
        local function v_u_125(p122) -- name: step
            -- upvalues: (ref) v_u_120, (ref) v_u_10, (copy) p_u_116, (copy) v_u_117, (ref) v_u_118, (ref) v_u_119, (ref) v_u_8
            v_u_120 = v_u_120 + p122
            if v_u_120 >= 0.5 then
                local v123 = v_u_120
                v_u_120 = 0
                local v124 = v_u_10.Character
                if v124 then
                    v124 = v124:FindFirstChild("HumanoidRootPart")
                end
                if p_u_116._state.life:get() == "playing" and (v124 and p_u_116:_nearOpenExit(v124.Position, v_u_117.radius)) then
                    v_u_118 = v_u_118 + v123
                    if v_u_118 >= v_u_117.time and not v_u_119 then
                        v_u_119 = true
                        v_u_8:channel("round/camping"):send()
                        return
                    end
                else
                    v_u_118 = 0
                    v_u_119 = false
                end
            end
        end
        p_u_116._state.round:connect(function(p126)
            -- upvalues: (ref) v_u_121, (ref) v_u_118, (ref) v_u_119, (ref) v_u_120, (ref) v_u_4, (copy) v_u_125
            local v127
            if p126 == nil then
                v127 = false
            else
                v127 = p126.phase == "escape"
            end
            if v127 and not v_u_121 then
                v_u_118 = 0
                v_u_119 = false
                v_u_120 = 0
                v_u_121 = v_u_4.Heartbeat:Connect(v_u_125)
            elseif not v127 and v_u_121 then
                v_u_121:Disconnect()
                v_u_121 = nil
            end
        end)
    end
end
function v_u_5.init(p128) -- name: init
    -- upvalues: (copy) v_u_6
    p128._state = v_u_6.controller("StateController")
end
function v_u_5.run(p_u_129) -- name: run
    -- upvalues: (copy) v_u_1, (copy) v_u_9
    for _, v130 in v_u_1:GetTagged(v_u_9.tags.door) do
        p_u_129:_watchDoor(v130)
    end
    v_u_1:GetInstanceAddedSignal(v_u_9.tags.door):Connect(function(p131)
        -- upvalues: (copy) p_u_129
        p_u_129:_watchDoor(p131)
    end)
    for _, v132 in v_u_1:GetTagged(v_u_9.tags.trigger) do
        p_u_129:_watchTrigger(v132)
    end
    v_u_1:GetInstanceAddedSignal(v_u_9.tags.trigger):Connect(function(p133)
        -- upvalues: (copy) p_u_129
        p_u_129:_watchTrigger(p133)
    end)
    p_u_129:_watchCamping()
end
return v_u_5
