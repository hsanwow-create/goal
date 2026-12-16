local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("TweenService")
local v4 = v_u_2:WaitForChild("Shared")
local v_u_5 = require(v4.Config)
local v_u_6 = require(v4.Arena)
local v_u_7 = require(script.Parent.State)
local v_u_8 = require(script.Parent.View)
local v_u_9 = require(script.Parent.Sfx)
local v_u_10 = require(script.Parent.RealFx)
local v_u_11 = v_u_5.GoalKnock
local v_u_12 = v_u_11.Boom
local function v_u_23(p13, p14) -- name: boomAt
    -- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_12
    local v15 = v_u_5.Arena
    local v16 = v15.GoalHeight / 2
    local v17
    if p14 then
        local v18, v19 = v_u_6.toLocal(p13, p14)
        local v20 = -(p13.goalHalfWidth - 1)
        local v21 = p13.goalHalfWidth - 1
        v17 = math.clamp(v18, v20, v21)
        local v22 = v15.GoalHeight - 1
        v16 = math.clamp(v19, 1, v22)
    else
        v17 = 0
    end
    return v_u_6.toWorld(p13, v17, v16, v_u_12.Front)
end
local v_u_24 = nil
local function v_u_28() -- name: getBurst
    -- upvalues: (ref) v_u_24, (copy) v_u_2
    if v_u_24 then
        return v_u_24
    end
    local v25 = v_u_2:FindFirstChild("Assets")
    if v25 then
        v25 = v25:FindFirstChild("GoalBurst")
    end
    if not v25 then
        return nil
    end
    local v26 = v25:Clone()
    v26.Name = "GoalKnockBurst"
    for _, v27 in v26:GetDescendants() do
        if not v27:IsA("ParticleEmitter") then
            continue
        end
        v27.Enabled = false
    end
    v26.Parent = workspace
    v_u_24 = v26
    return v26
end
local v_u_29 = {
    ["Fireball"] = {
        ["texture"] = "rbxasset://textures/particles/explosion01_core_main.dds",
        ["size"] = nil,
        ["life"] = nil,
        ["speed"] = nil,
        ["drag"] = 4,
        ["light"] = 1,
        ["alpha"] = nil,
        ["heat"] = true,
        ["spin"] = 90,
        ["size"] = { 5, 13 },
        ["life"] = { 0.35, 0.55 },
        ["speed"] = { 3, 9 },
        ["alpha"] = { 0, 1 }
    },
    ["Fire"] = {
        ["texture"] = "rbxasset://textures/particles/fire_main.dds",
        ["size"] = nil,
        ["life"] = nil,
        ["speed"] = nil,
        ["drag"] = 6,
        ["light"] = 0.8,
        ["alpha"] = nil,
        ["heat"] = true,
        ["spin"] = 120,
        ["size"] = { 3, 8 },
        ["life"] = { 0.4, 0.7 },
        ["speed"] = { 18, 34 },
        ["alpha"] = { 0, 1 }
    },
    ["Smoke"] = {
        ["texture"] = "rbxasset://textures/particles/explosion01_smoke_main.dds",
        ["size"] = nil,
        ["life"] = nil,
        ["speed"] = nil,
        ["drag"] = 3,
        ["light"] = 0,
        ["alpha"] = nil,
        ["colour"] = nil,
        ["spin"] = 40,
        ["size"] = { 5, 13 },
        ["life"] = { 0.8, 1.3 },
        ["speed"] = { 6, 14 },
        ["alpha"] = { 0.25, 1 },
        ["colour"] = Color3.fromRGB(60, 56, 62)
    },
    ["Shock"] = {
        ["texture"] = "rbxasset://textures/particles/explosion01_shockwave_main.dds",
        ["size"] = nil,
        ["life"] = nil,
        ["speed"] = nil,
        ["drag"] = 0,
        ["light"] = 1,
        ["alpha"] = nil,
        ["colour"] = nil,
        ["flat"] = true,
        ["size"] = { 3, 26 },
        ["life"] = { 0.3, 0.3 },
        ["speed"] = { 0, 0 },
        ["alpha"] = { 0, 1 },
        ["colour"] = Color3.new(1, 1, 1)
    },
    ["Sparks"] = {
        ["texture"] = "rbxasset://textures/particles/fire_sparks_main.dds",
        ["size"] = nil,
        ["life"] = nil,
        ["speed"] = nil,
        ["drag"] = 2,
        ["light"] = 1,
        ["alpha"] = nil,
        ["heat"] = true,
        ["size"] = { 1.2, 0.3 },
        ["life"] = { 0.4, 0.8 },
        ["speed"] = { 30, 55 },
        ["alpha"] = { 0, 1 }
    }
}
local v_u_30 = nil
local v_u_31 = {}
local function v_u_36() -- name: fxHolder
    -- upvalues: (ref) v_u_30, (copy) v_u_29, (copy) v_u_31
    if v_u_30 then
        return v_u_30
    end
    local v32 = Instance.new("Part")
    v32.Name = "GoalKnockFx"
    v32.Size = Vector3.new(1, 1, 1)
    v32.Transparency = 1
    v32.Anchored = true
    v32.CanCollide = false
    v32.CanQuery = false
    v32.CanTouch = false
    v32.CastShadow = false
    for v33, v34 in v_u_29 do
        local v35 = Instance.new("ParticleEmitter")
        v35.Name = v33
        v35.Enabled = false
        v35.Texture = v34.texture
        v35.Size = NumberSequence.new(v34.size[1], v34.size[2])
        v35.Lifetime = NumberRange.new(v34.life[1], v34.life[2])
        v35.Speed = NumberRange.new(v34.speed[1], v34.speed[2])
        v35.Drag = v34.drag
        v35.LightEmission = v34.light
        v35.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, v34.alpha[1]), NumberSequenceKeypoint.new(0.6, v34.alpha[1] + (v34.alpha[2] - v34.alpha[1]) * 0.4), NumberSequenceKeypoint.new(1, v34.alpha[2]) })
        v35.SpreadAngle = Vector2.new(180, 180)
        v35.Rotation = NumberRange.new(0, 360)
        v35.RotSpeed = NumberRange.new(-(v34.spin or 0), v34.spin or 0)
        v35.Color = ColorSequence.new(v34.colour or Color3.new(1, 1, 1))
        if v34.flat then
            v35.Orientation = Enum.ParticleOrientation.FacingCamera
            v35.Rotation = NumberRange.new(0, 0)
        end
        v35.Parent = v32
        v_u_31[v33] = v35
    end
    v32.Parent = workspace
    v_u_30 = v32
    return v32
end
local function v_u_40(p37) -- name: ember
    local v38 = p37:Lerp(Color3.new(1, 0.95, 0.8), 0.45)
    local v39 = p37:Lerp(Color3.new(0.12, 0.04, 0.02), 0.75)
    return ColorSequence.new({ ColorSequenceKeypoint.new(0, v38), ColorSequenceKeypoint.new(0.5, p37), ColorSequenceKeypoint.new(1, v39) })
end
local function v_u_50(p41, p42, p43) -- name: fireBoom
    -- upvalues: (copy) v_u_36, (copy) v_u_31, (copy) v_u_29, (copy) v_u_40, (copy) v_u_12, (copy) v_u_28
    v_u_36().CFrame = CFrame.new(p41)
    for v44, v45 in v_u_31 do
        if v_u_29[v44].heat then
            v45.Color = v_u_40(p43)
        end
        local v46 = v_u_12.FireCount[v44]
        if not v46 or v46 <= 0 then
            continue
        end
        v45:Emit(v46)
    end
    local v47 = v_u_28()
    if v47 and v47.PrimaryPart then
        v47:PivotTo(CFrame.fromMatrix(p41, -p42.look, Vector3.new(0, 1, 0)))
        for _, v48 in v47:GetDescendants() do
            local v49 = v48:IsA("ParticleEmitter")
            if v49 then
                v49 = v_u_12.FireCount[v48.Name]
            end
            if not v49 then
                continue
            end
            if v48:GetAttribute("Heat") == true then
                v48.Color = ColorSequence.new(p43)
            end
            v48:Emit(v49)
        end
    end
end
local v_u_51 = nil
local function v_u_55() -- name: screenFlash
    -- upvalues: (copy) v_u_12, (ref) v_u_51, (copy) v_u_1, (copy) v_u_3
    if v_u_12.Flash > 0 then
        if not v_u_51 then
            local v52 = Instance.new("ScreenGui")
            v52.Name = "GoalKnockFlash"
            v52.IgnoreGuiInset = true
            v52.ResetOnSpawn = false
            v52.DisplayOrder = 40
            local v53 = Instance.new("Frame")
            v53.Name = "White"
            v53.Size = UDim2.fromScale(1, 1)
            v53.BackgroundColor3 = Color3.new(1, 1, 1)
            v53.BackgroundTransparency = 1
            v53.BorderSizePixel = 0
            v53.Parent = v52
            v52.Parent = v_u_1.LocalPlayer:WaitForChild("PlayerGui")
            v_u_51 = v52
        end
        local v54 = v_u_51:FindFirstChild("White")
        v54.BackgroundTransparency = 1 - v_u_12.Flash
        v_u_3:Create(v54, TweenInfo.new(v_u_12.FlashTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ["BackgroundTransparency"] = 1
        }):Play()
    end
end
local function v_u_68(p56, p57) -- name: trail
    -- upvalues: (copy) v_u_12
    if v_u_12.Trail <= 0 then
        return
    else
        local v_u_58 = p56:FindFirstChild("UpperTorso") or (p56:FindFirstChild("Torso") or p56:FindFirstChild("HumanoidRootPart"))
        if v_u_58 then
            local function v67(p59, p60, p61) -- name: ribbon
                -- upvalues: (copy) v_u_58, (ref) v_u_12
                local v62 = Instance.new("Attachment")
                local v63 = p59 / 2
                v62.Position = Vector3.new(0, v63, 0)
                v62.Parent = v_u_58
                local v64 = Instance.new("Attachment")
                local v65 = -p59 / 2
                v64.Position = Vector3.new(0, v65, 0)
                v64.Parent = v_u_58
                local v66 = Instance.new("Trail")
                v66.Attachment0 = v62
                v66.Attachment1 = v64
                v66.Lifetime = v_u_12.Trail
                v66.Color = ColorSequence.new(p60)
                v66.Transparency = NumberSequence.new(p61, 1)
                v66.LightEmission = 1
                v66.FaceCamera = true
                v66.WidthScale = NumberSequence.new(1, 0.2)
                v66.Parent = v_u_58
            end
            v67(v_u_12.TrailWidth, p57, 0.1)
            v67(v_u_12.TrailWidth / 3, Color3.new(1, 1, 1), 0)
        end
    end
end
local v_u_69 = {}
local v_u_70 = {}
local function v_u_74(p71, p72) -- name: hide
    -- upvalues: (copy) v_u_8
    if p71.userId == nil then
        v_u_8.blown[p71.id] = true
    else
        for _, v73 in p72:GetDescendants() do
            if not (v73:IsA("BasePart") or v73:IsA("Decal")) then
                continue
            end
            if p71.saved[v73] == nil then
                p71.saved[v73] = v73:GetAttribute("BigGlovesHid") and 0 or v73.LocalTransparencyModifier
            end
            v73.LocalTransparencyModifier = 1
        end
    end
end
local function v_u_79(p75) -- name: unhide
    -- upvalues: (copy) v_u_8
    for v76, v77 in p75.saved do
        v76.LocalTransparencyModifier = v76:GetAttribute("BigGlovesHid") and 1 or v77
    end
    local v78 = p75.saved
    table.clear(v78)
    v_u_8.blown[p75.id] = nil
end
local function v_u_91(p_u_80) -- name: ragdollOf
    -- upvalues: (copy) v_u_11
    local v81 = p_u_80.Archivable
    p_u_80.Archivable = true
    local v82, v83 = pcall(function()
        -- upvalues: (copy) p_u_80
        return p_u_80:Clone()
    end)
    p_u_80.Archivable = v81
    if not (v82 and v83) then
        return nil
    end
    v83.Name = "GoalKnock"
    for _, v84 in v83:GetDescendants() do
        if v84:IsA("BaseScript") or (v84:IsA("ModuleScript") or (v84:IsA("ForceField") or (v84:IsA("BillboardGui") or (v84:IsA("Sound") or v84:IsA("Animator"))))) then
            v84:Destroy()
        else
            if not v84:IsA("BasePart") then
                continue
            end
            v84.Anchored = false
            v84.CanCollide = false
            v84.CanQuery = false
            v84.CanTouch = false
            v84.LocalTransparencyModifier = 0
        end
    end
    for _, v85 in v83:GetDescendants() do
        if v85:IsA("Motor6D") and (v85.Name ~= "Root" and (v85.Part0 and v85.Part1)) then
            local v86 = Instance.new("Attachment")
            v86.Name = "KnockA"
            v86.CFrame = v85.C0
            v86.Parent = v85.Part0
            local v87 = Instance.new("Attachment")
            v87.Name = "KnockB"
            v87.CFrame = v85.C1
            v87.Parent = v85.Part1
            local v88 = Instance.new("BallSocketConstraint")
            v88.Attachment0 = v86
            v88.Attachment1 = v87
            v88.LimitsEnabled = true
            v88.UpperAngle = v_u_11.Limp
            v88.TwistLimitsEnabled = true
            v88.TwistLowerAngle = -v_u_11.Limp / 2
            v88.TwistUpperAngle = v_u_11.Limp / 2
            v88.Parent = v85.Part1
            v85:Destroy()
        else
            if not (v85:IsA("AnimationConstraint") and (v85.Attachment0 and v85.Attachment1)) then
                continue
            end
            local v89 = Instance.new("BallSocketConstraint")
            v89.Attachment0 = v85.Attachment0
            v89.Attachment1 = v85.Attachment1
            v89.LimitsEnabled = true
            v89.UpperAngle = v_u_11.Limp
            v89.Parent = v85.Parent
            v85.Enabled = false
        end
    end
    local v_u_90 = v83:FindFirstChildOfClass("Humanoid")
    if v_u_90 then
        v_u_90.RequiresNeck = false
        v_u_90.BreakJointsOnDeath = false
        v_u_90.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        v_u_90.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
        pcall(function()
            -- upvalues: (copy) v_u_90
            v_u_90.EvaluateStateMachine = false
        end)
        v_u_90.PlatformStand = true
    end
    return v83
end
local function v_u_107(p92, p93, p94, p95, p96) -- name: launch
    -- upvalues: (copy) v_u_6, (copy) v_u_11
    local v97 = p92:FindFirstChild("HumanoidRootPart")
    local v98
    if v97 then
        v98 = v97.Position
    else
        v98 = p92:GetPivot().Position
    end
    if not p95 then
        local v99 = v_u_6.toLocal(p93, v98) - v_u_6.toLocal(p93, p94)
        if math.abs(v99) > 1 then
            p95 = math.sign(v99)
        else
            p95 = math.random() < 0.5 and -1 or 1
        end
    end
    local v100 = p93.look * v_u_11.Out + Vector3.new(0, 1, 0) * (v_u_11.Up * (p96 or 1)) + p93.right * (p95 * v_u_11.Side)
    local v101 = (p93.right * -1 + p93.look * p95 * 0.6).Unit * v_u_11.Spin
    local v102 = workspace.Gravity * (1 - v_u_11.Gravity)
    for _, v103 in p92:GetDescendants() do
        if not v103:IsA("BasePart") then
            continue
        end
        v103.AssemblyLinearVelocity = v100 + v101:Cross(v103.Position - v98)
        v103.AssemblyAngularVelocity = v101
    end
    if v102 > 0 then
        for _, v104 in p92:GetDescendants() do
            if not v104:IsA("BasePart") or v104.AssemblyRootPart ~= v104 then
                continue
            end
            local v105 = Instance.new("Attachment")
            v105.Name = "KnockLift"
            v105.Parent = v104
            local v106 = Instance.new("VectorForce")
            v106.Attachment0 = v105
            v106.RelativeTo = Enum.ActuatorRelativeTo.World
            v106.ApplyAtCenterOfMass = true
            v106.Force = Vector3.new(0, 1, 0) * (v104.AssemblyMass * v102)
            v106.Parent = v104
        end
    end
end
function v_u_69.stop() -- name: stop
    -- upvalues: (ref) v_u_70, (copy) v_u_79
    local v108 = v_u_70
    if #v108 ~= 0 then
        v_u_70 = {}
        for _, v109 in v108 do
            v109.gone = true
            if v109.model then
                v109.model:Destroy()
            end
            v_u_79(v109)
        end
    end
end
local function v_u_115(p110) -- name: sideOf
    -- upvalues: (copy) v_u_7
    local v111 = { p110 }
    local v112 = v_u_7.keepers[p110]
    if not v112 or (not v112.match or (not v112.seat or v112.seat < 1)) then
        return v111
    end
    for v113, v114 in v_u_7.keepers do
        if v113 == p110 or (v114.match ~= v112.match or v114.seat ~= v112.seat) then
            continue
        end
        table.insert(v111, v113)
    end
    return v111
end
function v_u_69.blow(p116, p_u_117, p118, p_u_119) -- name: blow
    -- upvalues: (copy) v_u_69, (copy) v_u_11, (copy) v_u_5, (copy) v_u_115, (ref) v_u_70, (copy) v_u_23, (copy) v_u_6, (copy) v_u_7, (copy) v_u_1, (copy) v_u_8, (copy) v_u_9, (copy) v_u_55, (copy) v_u_50, (copy) v_u_10, (copy) v_u_91, (copy) v_u_74, (copy) v_u_68, (copy) v_u_107
    v_u_69.stop()
    if v_u_11.On and (p116 and p116 ~= 0) then
        local v_u_120 = p118 or v_u_5.Heat.Colours[2]
        local v_u_121 = {}
        for _, v122 in v_u_115(p116) do
            table.insert(v_u_121, {
                ["id"] = nil,
                ["model"] = nil,
                ["userId"] = nil,
                ["saved"] = nil,
                ["gone"] = false,
                ["id"] = v122,
                ["saved"] = {}
            })
        end
        v_u_70 = v_u_121
        task.delay(v_u_11.At, function()
            -- upvalues: (ref) v_u_70, (copy) v_u_121, (ref) v_u_23, (copy) p_u_117, (copy) p_u_119, (ref) v_u_6, (ref) v_u_7, (ref) v_u_1, (ref) v_u_8, (copy) v_u_120, (ref) v_u_9, (ref) v_u_55, (ref) v_u_50, (ref) v_u_10, (ref) v_u_91, (ref) v_u_74, (ref) v_u_68, (ref) v_u_107, (ref) v_u_11, (ref) v_u_69
            if v_u_70 == v_u_121 then
                local v123 = v_u_23(p_u_117, p_u_119)
                local v_u_124 = v_u_6.toLocal(p_u_117, v123)
                local v125 = {}
                for _, v126 in v_u_121 do
                    local v127 = v126.id
                    local v128 = v_u_7.keepers[v127]
                    local v129, v130
                    if v128 then
                        if v128.kind == "bot" or not v128.userId then
                            v129 = v_u_8.rigOf(v127)
                            v130 = nil
                        else
                            v129 = v_u_1:GetPlayerByUserId(v128.userId)
                            if v129 then
                                v129 = v129.Character
                            end
                            v130 = v128.userId
                        end
                    else
                        v129 = nil
                        v130 = nil
                    end
                    local v131
                    if v129 then
                        v131 = v129:FindFirstChild("HumanoidRootPart")
                    else
                        v131 = v129
                    end
                    if not (v129 and v129.Parent) then
                        continue
                    end
                    local v132
                    if v131 then
                        v132 = v131.Position
                    else
                        v132 = v129:GetPivot().Position
                    end
                    local v133 = {
                        ["f"] = v126,
                        ["body"] = v129,
                        ["userId"] = v130,
                        ["x"] = v_u_6.toLocal(p_u_117, v132),
                        ["root"] = v131
                    }
                    table.insert(v125, v133)
                end
                table.sort(v125, function(p134, p135)
                    -- upvalues: (copy) v_u_124
                    local v136 = p134.x - v_u_124
                    local v137 = math.abs(v136)
                    local v138 = p135.x - v_u_124
                    return v137 < math.abs(v138)
                end)
                local v139 = v125[1]
                if v139 then
                    v139 = v125[1].root
                end
                local v140
                if v139 then
                    v140 = v139.Position
                else
                    v140 = v_u_6.homePosition(p_u_117, 3)
                end
                local v141 = p_u_117
                local v142 = v_u_120
                v_u_9.play("knockout")
                v_u_55()
                v_u_50(v140, v141, v142)
                v_u_10.play("goal", v123, v141.look, v_u_10.heatOf(v142))
                local v143 = #v_u_121 > 1
                local v144 = 0
                for _, v145 in v125 do
                    v144 = v144 + v145.x / #v125
                end
                for v146, v147 in v125 do
                    local v148 = v_u_91(v147.body)
                    if not v148 then
                        continue
                    end
                    local v149 = v147.f
                    v149.userId = v147.userId
                    v149.model = v148
                    v_u_74(v149, v147.body)
                    v_u_68(v148, v_u_120)
                    v148.Parent = workspace
                    if v143 then
                        local v150 = v147.x - v_u_124
                        local v151
                        if math.abs(v150) > 1 then
                            local v152 = v147.x - v_u_124
                            v151 = math.sign(v152)
                        else
                            local v153 = v147.x - v144
                            if math.abs(v153) > 1 then
                                local v154 = v147.x - v144
                                v151 = math.sign(v154)
                            else
                                v151 = nil
                            end
                        end
                        v_u_107(v148, p_u_117, v123, v151, 1 - v_u_11.TeamUpStep * (v146 - 1))
                    else
                        v_u_107(v148, p_u_117, v123)
                    end
                end
                task.delay(v_u_11.Life, function()
                    -- upvalues: (ref) v_u_70, (ref) v_u_121, (ref) v_u_69
                    if v_u_70 == v_u_121 then
                        v_u_69.stop()
                    end
                end)
            end
        end)
    end
end
function v_u_69.preload() -- name: preload
    -- upvalues: (copy) v_u_36, (copy) v_u_2, (copy) v_u_28
    local v_u_155 = v_u_36()
    task.spawn(function()
        -- upvalues: (copy) v_u_155, (ref) v_u_2, (ref) v_u_28
        local v_u_156 = v_u_155:GetDescendants()
        local v157 = v_u_2:WaitForChild("Assets", 30)
        if v157 then
            v157 = v157:WaitForChild("GoalBurst", 30)
        end
        if v157 then
            v157 = v_u_28()
        end
        if v157 then
            for _, v158 in v157:GetDescendants() do
                table.insert(v_u_156, v158)
            end
        end
        pcall(function()
            -- upvalues: (copy) v_u_156
            game:GetService("ContentProvider"):PreloadAsync(v_u_156)
        end)
    end)
end
return v_u_69
