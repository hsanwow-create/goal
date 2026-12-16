local v_u_1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("ContentProvider")
local v_u_3 = game:GetService("Players")
local v4 = v_u_1:WaitForChild("Shared")
local v_u_5 = require(v4.Dev)
local v6 = require(v4.StandInLooks)
local v_u_7 = require(script.Parent.State)
local v_u_8 = require(script.Parent.MogLook)
local v_u_9 = {}
local v_u_10 = {}
for _, v11 in v6 do
    v_u_9[v11.key] = v11
end
function v_u_10.of(p12) -- name: of
    -- upvalues: (copy) v_u_7
    if p12 then
        p12 = v_u_7.keepers[p12]
    end
    if p12 then
        p12 = p12.guise
    end
    if type(p12) == "table" then
        return p12
    else
        return nil
    end
end
function v_u_10.kit(p13, p14) -- name: kit
    local v15 = p13.kit
    local v16 = (type(v15) ~= "table" and {} or p13.kit)[p14]
    return type(v16) ~= "string" and "" or v16
end
local v_u_17 = {}
local v_u_18 = {}
local v_u_19 = 0
local v_u_20 = {}
function v_u_10.onRig(p21) -- name: onRig
    -- upvalues: (copy) v_u_20
    local v22 = v_u_20
    table.insert(v22, p21)
end
local v_u_23 = {
    "Head",
    "UpperTorso",
    "LowerTorso",
    "LeftUpperArm",
    "LeftLowerArm",
    "LeftHand",
    "RightUpperArm",
    "RightLowerArm",
    "RightHand",
    "LeftUpperLeg",
    "LeftLowerLeg",
    "LeftFoot",
    "RightUpperLeg",
    "RightLowerLeg",
    "RightFoot"
}
v_u_10.BODY = v_u_23
function v_u_10.check(p24, p25) -- name: check
    -- upvalues: (copy) v_u_23, (copy) v_u_2
    local v26 = p24:FindFirstChild("HumanoidRootPart")
    if v26 and v26:IsA("BasePart") then
        local v27 = p24:FindFirstChildOfClass("Humanoid")
        if v27 then
            local v28 = {}
            local v29 = {}
            for _, v30 in v_u_23 do
                local v31 = p24:FindFirstChild(v30)
                if v31 and v31:IsA("BasePart") then
                    v28[v30] = v31
                else
                    table.insert(v29, v30)
                end
            end
            if #v29 > 0 then
                return ("missing %*"):format((table.concat(v29, " ")))
            else
                local v32 = {}
                for _, v33 in p24:GetDescendants() do
                    if v33:IsA("AnimationConstraint") then
                        local v34 = v33.Attachment0
                        local v35 = v33.Attachment1
                        if not (v33.Enabled and (v34 and (v35 and (v34.Parent and (v35.Parent and (v34:IsDescendantOf(p24) and v35:IsDescendantOf(p24))))))) then
                            continue
                        end
                        v32[v35.Parent] = true
                    else
                        if not (v33:IsA("Motor6D") and (v33.Enabled and (v33.Part0 and (v33.Part1 and v33.Part0:IsDescendantOf(p24))))) then
                            continue
                        end
                        v32[v33.Part1] = true
                    end
                end
                local v36 = {}
                for _, v37 in v_u_23 do
                    if v32[v28[v37]] then
                        continue
                    end
                    table.insert(v36, v37)
                end
                if #v36 > 0 then
                    return ("not joined: %*"):format((table.concat(v36, " ")))
                elseif p25 then
                    if p24:IsDescendantOf(workspace) then
                        local v38 = v26.Position
                        local v39
                        if v38.X == v38.X and (v38.Y == v38.Y and v38.Z == v38.Z) then
                            local v40 = v38.X
                            if math.abs(v40) < 1000000 then
                                local v41 = v38.Y
                                if math.abs(v41) < 1000000 then
                                    local v42 = v38.Z
                                    v39 = math.abs(v42) < 1000000
                                else
                                    v39 = false
                                end
                            else
                                v39 = false
                            end
                        else
                            v39 = false
                        end
                        if v39 then
                            if v27.Health <= 0 then
                                return "Humanoid dead"
                            else
                                local v43 = {}
                                local v44 = {}
                                local v45 = {}
                                local v46 = {}
                                for _, v47 in v_u_23 do
                                    local v_u_48 = v28[v47]
                                    if v_u_48.Transparency >= 0.99 then
                                        table.insert(v43, v47)
                                    end
                                    if v_u_48.LocalTransparencyModifier >= 0.99 then
                                        table.insert(v44, v47)
                                    end
                                    local v49 = v_u_48.Position
                                    local v50
                                    if v49.X == v49.X and (v49.Y == v49.Y and v49.Z == v49.Z) then
                                        local v51 = v49.X
                                        if math.abs(v51) < 1000000 then
                                            local v52 = v49.Y
                                            if math.abs(v52) < 1000000 then
                                                local v53 = v49.Z
                                                v50 = math.abs(v53) < 1000000
                                            else
                                                v50 = false
                                            end
                                        else
                                            v50 = false
                                        end
                                    else
                                        v50 = false
                                    end
                                    if not v50 or (v_u_48.Position - v26.Position).Magnitude > 8 then
                                        table.insert(v46, v47)
                                    end
                                    if not v_u_48:IsA("MeshPart") or v_u_48.MeshId == "" then
                                        continue
                                    end
                                    local function v54()
                                        -- upvalues: (ref) v_u_2, (copy) v_u_48
                                        return v_u_2:GetAssetFetchStatus(v_u_48.MeshId)
                                    end
                                    local v55, v56 = pcall(v54)
                                    if not v55 or v56 ~= Enum.AssetFetchStatus.Failure then
                                        continue
                                    end
                                    table.insert(v45, v47)
                                end
                                local v57 = true
                                for _, v58 in v43 do
                                    if not v57 then
                                        continue
                                    end
                                    v57 = v58 == "LeftHand" and true or v58 == "RightHand"
                                end
                                if v57 then
                                    if #v44 > 0 then
                                        return ("hidden (modifier): %*"):format((table.concat(v44, " ")))
                                    elseif #v46 > 0 then
                                        return ("off the body: %*"):format((table.concat(v46, " ")))
                                    elseif #v45 > 0 then
                                        return ("mesh failed: %*"):format((table.concat(v45, " ")))
                                    else
                                        return nil
                                    end
                                else
                                    return ("see-through: %*"):format((table.concat(v43, " ")))
                                end
                            end
                        else
                            return "root at NaN"
                        end
                    else
                        return "not in the world"
                    end
                else
                    return nil
                end
            end
        else
            return "no Humanoid"
        end
    else
        return "no root"
    end
end
local function v_u_62(p59) -- name: complete
    local v60 = p59:GetAttribute("Pieces")
    if type(v60) == "number" and #p59:GetDescendants() < v60 then
        return false
    end
    local v61
    if p59:FindFirstChild("HumanoidRootPart") == nil or p59:FindFirstChildOfClass("Humanoid") == nil then
        v61 = false
    else
        v61 = p59:FindFirstChild("Head") ~= nil
    end
    return v61
end
local v_u_63 = {}
local v_u_64 = {}
local function v_u_68(p65) -- name: used
    -- upvalues: (copy) v_u_7
    for _, v66 in v_u_7.keepers do
        local v67 = v66.guise
        if type(v67) ~= "table" or v67.rig ~= p65 then
            continue
        end
        return true
    end
    return false
end
local function v_u_87(p_u_69) -- name: added
    -- upvalues: (copy) v_u_5, (copy) v_u_3, (ref) v_u_19, (copy) v_u_18, (copy) v_u_63, (copy) v_u_64, (copy) v_u_17, (copy) v_u_20, (copy) v_u_62, (copy) v_u_10, (copy) v_u_2
    if p_u_69:IsA("Model") then
        local v_u_70 = p_u_69.Name
        if string.sub(v_u_70, 1, 2) ~= "L_" or v_u_5.allowed(v_u_3.LocalPlayer) then
            v_u_19 = v_u_19 + 1
            local v_u_71 = v_u_19
            v_u_18[v_u_70] = v_u_71
            v_u_63[v_u_70] = nil
            v_u_64[v_u_70] = nil
            local v72 = v_u_17[v_u_70]
            if v72 then
                v_u_17[v_u_70] = nil
                v72.model:Destroy()
                for _, v73 in v_u_20 do
                    task.spawn(v73)
                end
            end
            task.spawn(function()
                -- upvalues: (copy) p_u_69, (ref) v_u_18, (copy) v_u_70, (copy) v_u_71, (ref) v_u_62, (ref) v_u_10, (ref) v_u_63, (ref) v_u_64, (ref) v_u_20, (ref) v_u_2, (ref) v_u_17
                local v74 = os.clock()
                local v75 = nil
                local v76 = "never arrived whole"
                while true do
                    local v_u_77
                    if p_u_69.Parent == nil or (v_u_18[v_u_70] ~= v_u_71 or os.clock() - v74 >= 15) then
                        v_u_77 = v75
                        break
                    end
                    if v_u_62(p_u_69) then
                        local function v78()
                            -- upvalues: (ref) p_u_69
                            return p_u_69:Clone()
                        end
                        local v79
                        v79, v_u_77 = pcall(v78)
                        if v79 and v_u_77 then
                            local v80 = v_u_10.check(v_u_77, false)
                            if not v80 then
                                break
                            end
                            v76 = ("copy: %*"):format(v80)
                            v_u_77:Destroy()
                        else
                            v76 = "it can\'t be copied"
                        end
                    end
                    task.wait(0.25)
                end
                if v_u_77 then
                    if p_u_69.Parent == nil or v_u_18[v_u_70] ~= v_u_71 then
                        v_u_77:Destroy()
                        return
                    else
                        local function v81()
                            -- upvalues: (ref) v_u_2, (ref) v_u_77
                            v_u_2:PreloadAsync({ v_u_77 })
                        end
                        pcall(v81)
                        if v_u_18[v_u_70] == v_u_71 then
                            v_u_17[v_u_70] = {
                                ["model"] = v_u_77,
                                ["v"] = v_u_71
                            }
                            for _, v82 in v_u_20 do
                                task.spawn(v82)
                            end
                        else
                            v_u_77:Destroy()
                        end
                    end
                else
                    if p_u_69.Parent ~= nil and v_u_18[v_u_70] == v_u_71 then
                        v_u_63[v_u_70] = v76
                        local v83 = v_u_70
                        local v84 = p_u_69:GetAttribute("Look")
                        local v85 = ("%* (the fallback body shows)"):format(v76)
                        if not v_u_64[v83] then
                            v_u_64[v83] = true
                            warn((("[StandIn] rig %* (look %*): %*"):format(v83, tostring(v84), v85)))
                        end
                        for _, v86 in v_u_20 do
                            task.spawn(v86)
                        end
                    end
                    return
                end
            end)
        end
    else
        return
    end
end
local function v_u_91(p_u_88) -- name: prune
    -- upvalues: (copy) v_u_17, (copy) v_u_1, (copy) v_u_68, (copy) v_u_91
    task.delay(60, function()
        -- upvalues: (ref) v_u_17, (copy) p_u_88, (ref) v_u_1, (ref) v_u_68, (ref) v_u_91
        local v89 = v_u_17[p_u_88]
        local v90 = v_u_1:FindFirstChild("StandInRigs")
        if v89 and not (v90 and v90:FindFirstChild(p_u_88)) then
            if v_u_68(p_u_88) then
                v_u_91(p_u_88)
            else
                v_u_17[p_u_88] = nil
                v89.model:Destroy()
            end
        else
            return
        end
    end)
end
local function v_u_98(p92) -- name: watch
    -- upvalues: (copy) v_u_87, (copy) v_u_17, (copy) v_u_1, (copy) v_u_68, (copy) v_u_91
    p92.ChildAdded:Connect(v_u_87)
    p92.ChildRemoved:Connect(function(p93)
        -- upvalues: (ref) v_u_17, (ref) v_u_1, (ref) v_u_68, (ref) v_u_91
        local v_u_94 = p93.Name
        task.delay(60, function()
            -- upvalues: (ref) v_u_17, (copy) v_u_94, (ref) v_u_1, (ref) v_u_68, (ref) v_u_91
            local v95 = v_u_17[v_u_94]
            local v96 = v_u_1:FindFirstChild("StandInRigs")
            if v95 and not (v96 and v96:FindFirstChild(v_u_94)) then
                if v_u_68(v_u_94) then
                    v_u_91(v_u_94)
                else
                    v_u_17[v_u_94] = nil
                    v95.model:Destroy()
                end
            else
                return
            end
        end)
    end)
    for _, v97 in p92:GetChildren() do
        v_u_87(v97)
    end
end
local v99 = v_u_1:FindFirstChild("StandInRigs")
if v99 then
    v_u_98(v99)
else
    local v_u_100 = nil
    v_u_100 = v_u_1.ChildAdded:Connect(function(p101)
        -- upvalues: (ref) v_u_100, (copy) v_u_98
        if p101.Name == "StandInRigs" and v_u_100 then
            v_u_100:Disconnect()
            v_u_100 = nil
            v_u_98(p101)
        end
    end)
end
function v_u_10.bad(p102, p103) -- name: bad
    -- upvalues: (copy) v_u_64, (copy) v_u_63, (copy) v_u_17, (copy) v_u_20
    local v104 = ("on screen: %* (the fallback body shows)"):format(p103)
    if not v_u_64[p102] then
        v_u_64[p102] = true
        warn((("[StandIn] rig %* (look %*): %*"):format(p102, tostring(nil), v104)))
    end
    v_u_63[p102] = p103
    local v105 = v_u_17[p102]
    if v105 then
        v_u_17[p102] = nil
        v105.model:Destroy()
    end
    for _, v106 in v_u_20 do
        task.spawn(v106)
    end
end
function v_u_10.state(p107) -- name: state
    -- upvalues: (copy) v_u_63, (copy) v_u_17, (copy) v_u_1
    if v_u_63[p107] then
        return v_u_63[p107]
    end
    if v_u_17[p107] then
        return "ready"
    end
    local v108 = v_u_1:FindFirstChild("StandInRigs")
    return v108 and v108:FindFirstChild(p107) and "waiting" or nil
end
function v_u_10.names() -- name: names
    -- upvalues: (copy) v_u_1
    local v109 = {}
    local v110 = v_u_1:FindFirstChild("StandInRigs")
    if v110 then
        for _, v111 in v110:GetChildren() do
            local v112 = v111.Name
            table.insert(v109, v112)
        end
    end
    table.sort(v109)
    return v109
end
function v_u_10.key(p113) -- name: key
    -- upvalues: (copy) v_u_8, (copy) v_u_17
    if p113.mog and v_u_8.ready() then
        return "mog"
    end
    local v114 = p113.rig
    local v115
    if type(v114) == "string" then
        v115 = v_u_17[p113.rig]
    else
        v115 = nil
    end
    if v115 then
        return ("rig:%*:%*"):format(p113.rig, v115.v)
    end
    local v116 = p113.look
    return ("look:%*"):format((tostring(v116)))
end
local v_u_117 = {
    ["head"] = { "Head" },
    ["torso"] = { "UpperTorso", "LowerTorso" },
    ["leftArm"] = { "LeftUpperArm", "LeftLowerArm", "LeftHand" },
    ["rightArm"] = { "RightUpperArm", "RightLowerArm", "RightHand" },
    ["leftLeg"] = { "LeftUpperLeg", "LeftLowerLeg", "LeftFoot" },
    ["rightLeg"] = { "RightUpperLeg", "RightLowerLeg", "RightFoot" }
}
local function v_u_133(p118) -- name: painted
    -- upvalues: (copy) v_u_1, (copy) v_u_9, (copy) v_u_117
    local v119 = v_u_1:WaitForChild("Assets"):WaitForChild("BotKeeper"):Clone()
    local v120 = v119:FindFirstChild("Body Colors")
    if v120 then
        v120:Destroy()
    end
    local v121
    if p118 then
        v121 = v_u_9[p118]
    else
        v121 = nil
    end
    if v121 then
        for v122, v123 in v_u_117 do
            local v124 = v121.colours[v122]
            local v125 = Color3.fromHex
            local v126, v127 = pcall(v125, v124)
            if not v126 then
                continue
            end
            for _, v128 in v123 do
                local v129 = v119:FindFirstChild(v128)
                if not (v129 and v129:IsA("BasePart")) then
                    continue
                end
                v129.Color = v127
            end
        end
    end
    local v130 = v119:FindFirstChild("Head")
    local v131 = v130 ~= nil and v130:IsA("MeshPart")
    if v131 then
        v131 = v130.TextureID ~= ""
    end
    if v130 and not (v131 or v130:FindFirstChildOfClass("Decal")) then
        local v132 = Instance.new("Decal")
        v132.Name = "face"
        v132.Face = Enum.NormalId.Front
        v132.Texture = "rbxasset://textures/face.png"
        v132.Parent = v130
    end
    return v119
end
function v_u_10.clone(p134) -- name: clone
    -- upvalues: (copy) v_u_17, (copy) v_u_133
    local v135 = p134.rig
    local v136
    if type(v135) == "string" then
        v136 = v_u_17[p134.rig]
    else
        v136 = nil
    end
    if v136 then
        return v136.model:Clone()
    else
        return v_u_133(p134.look)
    end
end
function v_u_10.puppet(p137) -- name: puppet
    -- upvalues: (copy) v_u_10
    local v138 = v_u_10.clone(p137)
    local v139 = v138:WaitForChild("HumanoidRootPart")
    local v_u_140 = v138:WaitForChild("Humanoid")
    local v141 = v138:FindFirstChild("Animate")
    if v141 then
        v141:Destroy()
    end
    for _, v142 in v138:GetDescendants() do
        if v142:IsA("BasePart") then
            v142.CanCollide = false
            v142.CanQuery = false
            v142.CanTouch = false
        else
            if not (v142:IsA("BaseScript") or v142:IsA("ForceField")) then
                continue
            end
            v142:Destroy()
        end
    end
    v139.Anchored = true
    v_u_140.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    v_u_140.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
    pcall(function()
        -- upvalues: (copy) v_u_140
        v_u_140.EvaluateStateMachine = false
    end)
    if not v_u_140:FindFirstChildOfClass("Animator") then
        Instance.new("Animator").Parent = v_u_140
    end
    return v138, v139, v_u_140.HipHeight + v139.Size.Y / 2
end
function v_u_10.viewport(p143, p144) -- name: viewport
    local v145 = Instance.new("ViewportFrame")
    v145.Name = "StandInFace"
    v145.BackgroundTransparency = 1
    v145.Size = UDim2.fromScale(1, 1)
    v145.ZIndex = p144 or p143.ZIndex
    v145.Ambient = Color3.fromRGB(170, 170, 170)
    v145.LightColor = Color3.new(1, 1, 1)
    v145.LightDirection = Vector3.new(0.3, -0.4, 1)
    v145.Visible = false
    local v146 = p143:FindFirstChildOfClass("UICorner")
    if v146 then
        v146:Clone().Parent = v145
    end
    v145.Parent = p143
    return v145
end
local function v_u_149(p147) -- name: strip
    for _, v148 in p147:GetDescendants() do
        if not (v148:IsA("JointInstance") or (v148:IsA("Constraint") or (v148:IsA("BaseScript") or v148:IsA("ModuleScript")))) then
            continue
        end
        v148:Destroy()
    end
    if p147:IsA("BasePart") then
        p147.Anchored = true
        p147.LocalTransparencyModifier = 0
    end
end
function v_u_10.face(p150, p151) -- name: face
    -- upvalues: (copy) v_u_10, (copy) v_u_17, (copy) v_u_8, (copy) v_u_133, (copy) v_u_149
    local v152 = not p151 and "" or v_u_10.key(p151)
    if p150:GetAttribute("Face") == v152 then
        return
    else
        p150:SetAttribute("Face", v152)
        local v153 = p150:FindFirstChild("Face")
        if v153 then
            v153:Destroy()
        end
        p150.Visible = p151 ~= nil
        if p151 then
            local v154 = p151.rig
            local v155
            if type(v154) == "string" then
                v155 = v_u_17[p151.rig]
            else
                v155 = nil
            end
            local v156
            if p151.mog then
                v156 = v_u_8.clone()
            else
                v156 = nil
            end
            local v157
            if v155 then
                v157 = v155.model
            else
                v157 = v156 or v_u_133(p151.look)
            end
            local v158 = v157:FindFirstChild("Head")
            if v158 and v158:IsA("BasePart") then
                local v159 = Instance.new("Model")
                v159.Name = "Face"
                local v160 = v158:Clone()
                v_u_149(v160)
                v160.CFrame = CFrame.new()
                v160.Parent = v159
                local v161 = {}
                for _, v162 in v158:GetChildren() do
                    if not v162:IsA("Attachment") then
                        continue
                    end
                    v161[v162.Name] = v162
                end
                for _, v163 in v157:GetChildren() do
                    local v164
                    if v163:IsA("Accoutrement") then
                        v164 = v163:FindFirstChild("Handle")
                    else
                        v164 = nil
                    end
                    if not (v164 and v164:IsA("BasePart")) then
                        continue
                    end
                    for _, v165 in v164:GetChildren() do
                        local v166
                        if v165:IsA("Attachment") then
                            v166 = v161[v165.Name]
                        else
                            v166 = nil
                        end
                        if not v166 then
                            continue
                        end
                        local v167 = v164:Clone()
                        v_u_149(v167)
                        v167.CFrame = v166.CFrame * v165.CFrame:Inverse()
                        v167.Parent = v159
                    end
                end
                local v168 = p150:FindFirstChildOfClass("Camera") or Instance.new("Camera")
                v168.FieldOfView = 30
                local v169 = v158.Size.Y
                local v170 = math.max(v169, 1) * 3.6
                local v171 = CFrame.lookAt
                local v172 = -v170
                v168.CFrame = v171(Vector3.new(0, 0.25, v172), Vector3.new(0, 0.15, 0))
                v168.Parent = p150
                p150.CurrentCamera = v168
                v159.Parent = p150
            end
            if not v155 then
                v157:Destroy()
            end
        end
    end
end
return v_u_10
