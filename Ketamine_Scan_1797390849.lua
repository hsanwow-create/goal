local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v3 = v_u_2:WaitForChild("Shared")
local v_u_4 = require(v3.Config)
local v_u_5 = require(v3.Net)
local v_u_6 = require(v3.Arena)
local v_u_7 = require(v3.Looks)
local v_u_8 = require(v3.StandInLooks)
local v_u_9 = require(script.Parent.State)
local v_u_10 = require(script.Parent.StandIn)
local v_u_11 = require(script.Parent.Anim)
local v12 = {}
local v_u_13 = {
    1.2,
    3.6,
    6,
    8.4,
    10.6
}
local v_u_14 = Color3.fromRGB(120, 235, 120)
local v_u_15 = Color3.fromRGB(255, 95, 95)
local v_u_16 = Color3.fromRGB(210, 210, 210)
local v_u_17 = nil
local v_u_18 = {}
local v_u_19 = nil
local v_u_20 = 0
local function v_u_23(p21) -- name: lookOf
    -- upvalues: (copy) v_u_2
    local v22 = v_u_2:FindFirstChild("StandInRigs")
    if v22 then
        v22 = v22:FindFirstChild(p21)
    end
    if v22 then
        v22 = v22:GetAttribute("Look")
    end
    if type(v22) == "string" then
        return v22
    else
        return string.match(p21, "^L_(.+)$")
    end
end
local function v_u_27(p24) -- name: wearer
    -- upvalues: (copy) v_u_9
    for _, v25 in v_u_9.keepers do
        local v26 = v25.guise
        if type(v26) ~= "table" or v26.rig ~= p24 then
            continue
        end
        return v26
    end
    return nil
end
local function v_u_40(p28, p29, p30) -- name: tagOn
    -- upvalues: (copy) v_u_16
    local v31 = Instance.new("Part")
    v31.Name = "TagAnchor"
    v31.Size = Vector3.new(0.2, 0.2, 0.2)
    v31.Transparency = 1
    v31.Anchored = true
    v31.CanCollide = false
    v31.CanQuery = false
    v31.CanTouch = false
    v31.CFrame = CFrame.new(p29 + Vector3.new(0, 6.6, 0))
    v31.Parent = p28
    local v_u_32 = Instance.new("BillboardGui")
    v_u_32.Size = UDim2.fromOffset(190, 46)
    v_u_32.MaxDistance = 45
    v_u_32.LightInfluence = 0
    v_u_32.Parent = v31
    local function v39(p33, p34, p35, p36, p37) -- name: line
        -- upvalues: (copy) v_u_32
        local v38 = Instance.new("TextLabel")
        v38.BackgroundTransparency = 1
        v38.Position = UDim2.fromOffset(0, p33)
        v38.Size = UDim2.new(1, 0, 0, p34)
        v38.Font = Enum.Font.GothamBold
        v38.TextSize = p37
        v38.TextColor3 = p36
        v38.TextStrokeTransparency = 0.25
        v38.TextWrapped = true
        v38.Text = p35
        v38.Parent = v_u_32
        return v38
    end
    v39(0, 20, p30, Color3.new(1, 1, 1), 17)
    return v31, v39(20, 26, "LOADING", v_u_16, 14)
end
local function v_u_47() -- name: refreshSign
    -- upvalues: (ref) v_u_19, (copy) v_u_18, (copy) v_u_15, (copy) v_u_16, (copy) v_u_14
    local v41 = v_u_19
    if v41 then
        local v42 = 0
        local v43 = 0
        local v44 = 0
        for _, v45 in v_u_18 do
            if v45.result == "OK" then
                v44 = v44 + 1
            elseif v45.result then
                v42 = v42 + 1
            else
                v43 = v43 + 1
            end
        end
        v41.Text = ("%* RIGS \194\183 %* OK \194\183 %* BAD"):format(#v_u_18, v44, v42) .. (v43 <= 0 and "" or (" \194\183 %* LOADING"):format(v43))
        local v46
        if v42 > 0 then
            v46 = v_u_15
        elseif v43 > 0 then
            v46 = v_u_16
        else
            v46 = v_u_14
        end
        v41.TextColor3 = v46
    end
end
local function v_u_55(p48) -- name: place
    -- upvalues: (copy) v_u_27, (copy) v_u_10, (copy) v_u_23, (copy) v_u_7, (ref) v_u_17, (copy) v_u_11
    local v49 = v_u_27(p48.name)
    local v50 = not v49 and "" or v_u_10.kit(v49, "glove")
    local v51, v52, v53 = v_u_10.puppet({
        ["rig"] = p48.name,
        ["look"] = v_u_23(p48.name)
    })
    v51.Name = p48.name
    v_u_7.dressGloves(v51, v50)
    v51:PivotTo(CFrame.lookAt(p48.at + Vector3.new(0, v53, 0), p48.at + Vector3.new(0, v53, 1)) * v52.CFrame:Inverse() * v51:GetPivot())
    v51.Parent = v_u_17
    p48.model = v51
    p48.placedAt = os.clock()
    local v54 = v_u_11.new(v51)
    if v54 then
        v54:setActive(true)
    end
end
local function v_u_73() -- name: step
    -- upvalues: (copy) v_u_18, (copy) v_u_15, (copy) v_u_10, (copy) v_u_55, (copy) v_u_14, (copy) v_u_47
    for _, v56 in v_u_18 do
        if v56.result then
            continue
        end
        local v57 = v56.name
        if string.sub(v57, 1, 8) == "missing:" then
            v56.result = "not built on the server"
            local v58 = v_u_15
            if v56.status.Text ~= "NOT BUILT ON THE SERVER" then
                v56.status.Text = "NOT BUILT ON THE SERVER"
                v56.status.TextColor3 = v58
            end
            warn((("[RigLineup] %*: not built on the server"):format(v56.label)))
        elseif v56.model then
            if not v56.placedAt or os.clock() - v56.placedAt < 1.5 then
                continue
            end
            local v59 = v_u_10.check(v56.model, true)
            v56.result = v59 or "OK"
            if v59 then
                local v60 = string.upper(v59)
                local v61 = v_u_15
                if v56.status.Text ~= v60 then
                    v56.status.Text = v60
                    v56.status.TextColor3 = v61
                end
                warn((("[RigLineup] %*: %*"):format(v56.label, v59)))
            else
                local v62 = v_u_14
                if v56.status.Text == "OK" then
                    continue
                end
                v56.status.Text = "OK"
                v56.status.TextColor3 = v62
            end
        else
            local v63 = v_u_10.state(v56.name)
            if v63 == "ready" then
                local v64 = v_u_55
                local v65, v66 = pcall(v64, v56)
                if v65 then
                    continue
                end
                v56.result = ("couldn\'t place: %*"):format(v66)
                local v67 = string.upper(v56.result)
                local v68 = v_u_15
                if v56.status.Text ~= v67 then
                    v56.status.Text = v67
                    v56.status.TextColor3 = v68
                end
                warn((("[RigLineup] %*: %*"):format(v56.label, v56.result)))
            elseif v63 == nil or v63 == "waiting" then
                if os.clock() - v56.since <= 20 then
                    continue
                end
                local v69 = v63 == nil and "NOT ON THIS CLIENT" or "STILL NOT COPIED"
                local v70 = v_u_15
                if v56.status.Text == v69 then
                    continue
                end
                v56.status.Text = v69
                v56.status.TextColor3 = v70
            else
                v56.result = v63
                local v71 = string.upper((("copy broken: %*"):format(v63)))
                local v72 = v_u_15
                if v56.status.Text == v71 then
                    continue
                end
                v56.status.Text = v71
                v56.status.TextColor3 = v72
            end
        end
    end
    v_u_47()
end
local function v_u_124() -- name: build
    -- upvalues: (ref) v_u_20, (ref) v_u_17, (copy) v_u_18, (ref) v_u_19, (copy) v_u_8, (copy) v_u_10, (copy) v_u_27, (copy) v_u_23, (copy) v_u_4, (copy) v_u_6, (copy) v_u_13, (copy) v_u_1, (copy) v_u_40, (copy) v_u_73
    v_u_20 = v_u_20 + 1
    if v_u_17 then
        v_u_17:Destroy()
        v_u_17 = nil
    end
    local v74 = v_u_18
    table.clear(v74)
    v_u_19 = nil
    local v_u_75 = v_u_20
    local v76 = Instance.new("Folder")
    v76.Name = "RigLineup"
    v76.Parent = workspace
    v_u_17 = v76
    local v77 = {}
    local v78 = workspace:GetAttribute("RigLineupMissing")
    local v79 = {}
    if type(v78) == "string" then
        for v80 in string.gmatch(v78, "[^,]+") do
            v79[v80] = true
        end
    end
    for _, v81 in v_u_8 do
        if v79[v81.key] then
            local v82 = {
                ["name"] = ("missing:%*"):format(v81.key),
                ["label"] = v81.key
            }
            table.insert(v77, v82)
        else
            local v83 = {
                ["name"] = ("L_%*"):format(v81.key),
                ["label"] = v81.key
            }
            table.insert(v77, v83)
        end
    end
    for _, v84 in v_u_10.names() do
        if string.sub(v84, 1, 2) == "L_" then
            continue
        end
        local v85 = v_u_27(v84)
        local v86 = v_u_23(v84) or "?"
        local v87 = {
            ["name"] = v84
        }
        local v88
        if v85 then
            v88 = ("%* \194\183 %*"):format(v85.name, v86)
        else
            v88 = ("%* \194\183 %*"):format(v84, v86)
        end
        v87.label = v88
        table.insert(v77, v87)
    end
    local v89 = v_u_4.BigServer.Lobby
    local v90, v91, v92 = v_u_6.lobbyRoom()
    local v93 = #v77 / #v_u_13
    local v94 = math.ceil(v93)
    local v95 = math.max(1, v94)
    local v96 = (v89.HalfX * 2 - 6) / v95
    local v97 = math.min(6, v96)
    local v98 = RaycastParams.new()
    v98.FilterType = Enum.RaycastFilterType.Exclude
    local v99 = { v76 }
    for _, v100 in v_u_1:GetPlayers() do
        if not v100.Character then
            continue
        end
        local v101 = v100.Character
        table.insert(v99, v101)
    end
    local v102 = workspace:FindFirstChild("DuelFX")
    if v102 then
        table.insert(v99, v102)
    end
    v98.FilterDescendantsInstances = v99
    for v103, v104 in v77 do
        local v105 = (v103 - 1) // v95 + 1
        local v106 = v90 + ((v103 - 1) % v95 - (v95 - 1) / 2) * v97
        local v107 = v_u_13
        local v108 = #v_u_13
        local v109 = v91 + v107[math.min(v105, v108)]
        local v110 = workspace
        local v111 = v92 + v89.Roof - 1
        local v112 = Vector3.new(v106, v111, v109)
        local v113 = -(v89.Roof + 16)
        local v114 = v110:Raycast(v112, Vector3.new(0, v113, 0), v98)
        local v115
        if v114 then
            v115 = v114.Position
        else
            v115 = Vector3.new(v106, v92, v109)
        end
        local v116, v117 = v_u_40(v76, v115, v104.label)
        local v118 = v_u_18
        local v119 = {
            ["name"] = nil,
            ["label"] = nil,
            ["at"] = nil,
            ["anchor"] = nil,
            ["status"] = nil,
            ["model"] = nil,
            ["since"] = nil,
            ["placedAt"] = nil,
            ["result"] = nil,
            ["name"] = v104.name,
            ["label"] = v104.label,
            ["at"] = v115,
            ["anchor"] = v116,
            ["status"] = v117,
            ["since"] = os.clock()
        }
        table.insert(v118, v119)
    end
    local v120 = v_u_40
    local v121 = v92 + 2.2
    local v122 = v91 + v_u_13[1]
    local _, v123 = v120(v76, Vector3.new(v90, v121, v122), "RIG LINEUP")
    v123.TextSize = 16
    v_u_19 = v123
    task.spawn(function()
        -- upvalues: (ref) v_u_20, (copy) v_u_75, (ref) v_u_73
        while v_u_20 == v_u_75 do
            v_u_73()
            task.wait(0.25)
        end
    end)
end
function v12.start() -- name: start
    -- upvalues: (copy) v_u_5, (copy) v_u_124, (ref) v_u_20, (ref) v_u_17, (copy) v_u_18, (ref) v_u_19
    local v125 = require(script.Parent.Admin)
    if v125.on() then
        v125.add("MATCH", function()
            return ("RIG LINEUP: %*"):format(workspace:GetAttribute("RigLineup") == true and "ON" or "OFF")
        end, function()
            -- upvalues: (ref) v_u_5
            local v126 = workspace:GetAttribute("RigLineup") ~= true
            v_u_5.DuelInput:FireServer("devRigLine", {
                ["on"] = v126
            })
            return v126 and "every stand-in rig in the lobby, each checked: walk along it" or nil
        end)
        workspace:GetAttributeChangedSignal("RigLineup"):Connect(function()
            -- upvalues: (ref) v_u_124, (ref) v_u_20, (ref) v_u_17, (ref) v_u_18, (ref) v_u_19
            task.wait(0.5)
            if workspace:GetAttribute("RigLineup") == true then
                v_u_124()
            else
                v_u_20 = v_u_20 + 1
                if v_u_17 then
                    v_u_17:Destroy()
                    v_u_17 = nil
                end
                local v127 = v_u_18
                table.clear(v127)
                v_u_19 = nil
            end
        end)
        if workspace:GetAttribute("RigLineup") == true then
            v_u_124()
        else
            v_u_20 = v_u_20 + 1
            if v_u_17 then
                v_u_17:Destroy()
                v_u_17 = nil
            end
            local v128 = v_u_18
            table.clear(v128)
            v_u_19 = nil
        end
    else
        return
    end
end
return v12
