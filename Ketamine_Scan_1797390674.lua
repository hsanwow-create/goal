local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v4 = v_u_2:WaitForChild("Shared")
local v_u_5 = require(v4.Config)
local v_u_6 = require(v4.Arena)
local v_u_7 = require(v4.Shop)
local v_u_8 = require(v4.CoachMog)
local v_u_9 = require(v4.Looks)
local v_u_10 = require(v4.Dances)
local v_u_11 = require(script.Parent.State)
local v_u_12 = require(script.Parent.Camera)
local v_u_13 = require(script.Parent.View)
local v_u_14 = require(script.Parent.UIKit)
local v_u_15 = require(script.Parent.DancePlay)
local v_u_16 = require(script.Parent.StandIn)
local v_u_17 = require(script.Parent.MogLook)
local v_u_18 = require(script.Parent.GoalKnock)
local v_u_19 = v_u_5.Lineup
local v_u_20 = v_u_1.LocalPlayer
local v_u_21 = {}
local function v_u_26(p22) -- name: everyone
    local v23 = { p22.winner, p22.loser }
    for _, v24 in p22.wins or {} do
        table.insert(v23, v24)
    end
    for _, v25 in p22.loses or {} do
        table.insert(v23, v25)
    end
    return v23
end
local v_u_27 = nil
local v_u_28 = nil
local v_u_29 = nil
local function v_u_31(p30) -- name: danceReady
    -- upvalues: (copy) v_u_10
    return v_u_10.ready(p30.id)
end
local function v_u_38(p_u_32) -- name: copyOf
    if not (p_u_32 and p_u_32:FindFirstChild("HumanoidRootPart")) then
        return nil
    end
    local v33 = p_u_32:FindFirstChildOfClass("Humanoid")
    if not v33 or v33.RigType ~= Enum.HumanoidRigType.R15 then
        return nil
    end
    local v34 = p_u_32.Archivable
    p_u_32.Archivable = true
    local v35, v36 = pcall(function()
        -- upvalues: (copy) p_u_32
        return p_u_32:Clone()
    end)
    p_u_32.Archivable = v34
    if not (v35 and v36) then
        return nil
    end
    local v37 = v36:FindFirstChild("Gloves")
    if v37 then
        v37:Destroy()
    end
    return v36
end
local function v_u_56(p39) -- name: whoOf
    -- upvalues: (copy) v_u_11, (copy) v_u_5, (copy) v_u_16, (copy) v_u_7, (copy) v_u_8, (copy) v_u_17, (copy) v_u_31, (copy) v_u_1, (copy) v_u_38
    local v40 = v_u_11.keepers[p39]
    if not v40 then
        return nil
    end
    local v41 = v_u_5.Colours.Seat[v40.seat] or v_u_5.Colours.Seat[1]
    local v42 = v_u_16.of(p39)
    if v42 then
        local v43 = v42.name
        local v44
        if type(v43) == "string" then
            v44 = v42.name
        else
            v44 = v40.name or "?"
        end
        return {
            ["id"] = nil,
            ["kind"] = "bot",
            ["guise"] = true,
            ["name"] = nil,
            ["dance"] = nil,
            ["glove"] = nil,
            ["colour"] = nil,
            ["copy"] = nil,
            ["id"] = p39,
            ["name"] = v44,
            ["dance"] = v_u_7.danceOf(v_u_16.kit(v42, "dance")),
            ["glove"] = v_u_16.kit(v42, "glove"),
            ["colour"] = v41,
            ["copy"] = v_u_16.clone(v42)
        }
    end
    if v40.kind == "bot" then
        local _, v45 = v_u_7.botLook(p39)
        local v46 = not v40.mog and "Bot" or v_u_8.NAME
        local v47
        if v40.mog then
            v47 = v_u_17.clone()
        else
            v47 = nil
        end
        return {
            ["id"] = nil,
            ["kind"] = "bot",
            ["name"] = nil,
            ["dance"] = nil,
            ["glove"] = nil,
            ["colour"] = nil,
            ["copy"] = nil,
            ["id"] = p39,
            ["name"] = v46,
            ["dance"] = v_u_7.botDance(p39, v_u_31),
            ["glove"] = v45,
            ["colour"] = v41,
            ["copy"] = v47
        }
    end
    local v48
    if v40.userId then
        v48 = v_u_1:GetPlayerByUserId(v40.userId)
    else
        v48 = nil
    end
    local v49 = v_u_7.danceOf
    local v50
    if v48 then
        v50 = v48:GetAttribute("EquipDance")
    else
        v50 = v48
    end
    local v51 = v49(v50)
    local v52
    if v48 then
        v52 = v48:GetAttribute("EquipGlove")
    else
        v52 = v48
    end
    local v53 = {
        ["id"] = nil,
        ["kind"] = "human",
        ["name"] = nil,
        ["dance"] = nil,
        ["glove"] = nil,
        ["colour"] = nil,
        ["userId"] = nil,
        ["copy"] = nil,
        ["id"] = p39
    }
    local v54
    if v48 then
        v54 = v48.DisplayName
    else
        v54 = v40.name or "?"
    end
    v53.name = v54
    v53.dance = v51
    v53.glove = type(v52) ~= "string" and "" or v52
    v53.colour = v41
    v53.userId = v40.userId
    local v55 = v_u_38
    if v48 then
        v48 = v48.Character
    end
    v53.copy = v55(v48)
    return v53
end
local function v_u_72(p57, p58, p59) -- name: puppet
    -- upvalues: (ref) v_u_29, (copy) v_u_2, (copy) v_u_9
    local v60 = p58.copy
    p58.copy = nil
    if not v60 then
        if not v_u_29 then
            local v61 = v_u_2:FindFirstChild("Assets")
            if v61 then
                v61 = v61:FindFirstChild("BotKeeper")
            end
            v_u_29 = v61
        end
        local v62 = v_u_29
        if not v62 then
            return nil, nil
        end
        v60 = v62:Clone()
        for _, v63 in { "Animate", "Body Colors" } do
            local v64 = v60:FindFirstChild(v63)
            if not v64 then
                continue
            end
            v64:Destroy()
        end
        for _, v65 in {
            "UpperTorso",
            "LowerTorso",
            "LeftUpperArm",
            "LeftLowerArm",
            "RightUpperArm",
            "RightLowerArm"
        } do
            local v66 = v60:FindFirstChild(v65)
            if not (v66 and v66:IsA("BasePart")) then
                continue
            end
            v66.Color = p58.colour
        end
    end
    v60.Name = "LineupKeeper"
    for _, v67 in v60:GetDescendants() do
        if v67:IsA("BaseScript") or (v67:IsA("ModuleScript") or (v67:IsA("ForceField") or v67:IsA("BillboardGui"))) then
            v67:Destroy()
        else
            if not v67:IsA("BasePart") then
                continue
            end
            v67.CanCollide = false
            v67.CanQuery = false
            v67.CanTouch = false
            v67.LocalTransparencyModifier = 0
        end
    end
    local v_u_68 = v60:FindFirstChildOfClass("Humanoid")
    local v69 = v60:FindFirstChild("HumanoidRootPart")
    if not (v_u_68 and v69) then
        v60:Destroy()
        return nil, nil
    end
    v_u_68.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    v_u_68.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
    pcall(function()
        -- upvalues: (copy) v_u_68
        v_u_68.EvaluateStateMachine = false
    end)
    v69.Anchored = true
    local v70 = v_u_68.HipHeight + v69.Size.Y / 2
    local v71 = p59 + Vector3.new(0, v70, 0)
    v60:PivotTo(v71 * v69.CFrame:Inverse() * v60:GetPivot())
    v60.Parent = p57
    v_u_9.dressGloves(v60, p58.glove)
    return v60, v71
end
local function v_u_77(p73) -- name: namesOf
    local v74 = {}
    for _, v75 in p73 do
        local v76 = v75.name
        table.insert(v74, v76)
    end
    return #v74 <= 1 and (v74[1] or "") or table.concat(v74, ", ", 1, #v74 - 1) .. " & " .. v74[#v74]
end
local function v_u_106(p78, p79, p80) -- name: nameTag
    -- upvalues: (copy) v_u_19, (copy) v_u_14, (copy) v_u_77
    local v81 = #p80 > 1
    local v_u_82 = v81 and 460 or 360
    local v83 = Color3.new()
    local v84 = Instance.new("Part")
    v84.Name = "TagAnchor"
    v84.Size = Vector3.new(0.2, 0.2, 0.2)
    v84.Color = v83
    v84.Anchored = true
    v84.CanCollide = false
    v84.CanQuery = false
    v84.CanTouch = false
    v84.CastShadow = false
    v84.Material = Enum.Material.SmoothPlastic
    v84.TopSurface = Enum.SurfaceType.Smooth
    v84.BottomSurface = Enum.SurfaceType.Smooth
    v84.Parent = p78
    v84.Transparency = 1
    v84.Position = p79
    local v85 = Instance.new("BillboardGui")
    v85.Size = UDim2.fromOffset(v_u_82, 40)
    v85.AlwaysOnTop = true
    v85.LightInfluence = 0
    v85.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    v85.Adornee = v84
    v85.Parent = v84
    local v86 = v_u_19.Tag - 2
    local v87 = v_u_14.MIN_TEXT
    local v88 = math.max(v86, v87)
    local v_u_89 = v_u_14.box(v85, UDim2.fromOffset(v_u_82, v88 + 12), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5))
    v_u_89.Name = "Tag"
    v_u_14.glassSkin(v_u_89, "chip")
    local v_u_90 = v_u_14.text(v_u_89, v81 and "Winners" or "Winner", v88, {
        ["colour"] = v_u_14.G.volt[2]
    })
    local v_u_91 = v_u_14.text(v_u_89, v_u_77(p80), v88)
    for _, v92 in { v_u_90, v_u_91 } do
        v92.AnchorPoint = Vector2.new(0, 0.5)
        v92.TextXAlignment = Enum.TextXAlignment.Left
        v92.ZIndex = 2
    end
    for _, v93 in v_u_91:GetChildren() do
        if not v93:IsA("TextLabel") then
            continue
        end
        v93.TextTruncate = Enum.TextTruncate.AtEnd
    end
    local function v105() -- name: fit
        -- upvalues: (copy) v_u_82, (copy) v_u_90, (ref) v_u_14, (copy) v_u_91, (copy) v_u_89
        local v94 = v_u_82 - 4 - 28 - 8
        local v95 = v_u_90.TextSize
        v_u_90.Size = UDim2.fromOffset(v94, v95)
        local v96 = v_u_14.textWidth(v_u_90)
        local v97 = v_u_14.textWidth(v_u_91)
        if v94 < v96 + v97 and v_u_14.MIN_TEXT < v95 then
            local v98 = v_u_90
            local v99 = v_u_91
            local v100 = v_u_14.MIN_TEXT
            local v101 = v_u_14.MIN_TEXT
            v98.TextSize = v100
            v99.TextSize = v101
        else
            local v102 = v94 - v96
            local v103 = math.min(v97, v102)
            local v104 = math.max(v103, 0)
            v_u_91.Size = UDim2.fromOffset(v104, v95)
            v_u_90.Position = UDim2.new(0, 14, 0.5, 0)
            v_u_91.Position = UDim2.new(0, 14 + v96 + 8, 0.5, 0)
            v_u_89.Size = UDim2.fromOffset(28 + v96 + 8 + v104, v95 + 12)
        end
    end
    v_u_90:GetPropertyChangedSignal("TextBounds"):Connect(v105)
    v_u_91:GetPropertyChangedSignal("TextBounds"):Connect(v105)
    v105()
    return v85
end
local v_u_107 = {
    v_u_14.C.volt,
    v_u_14.C.frame,
    Color3.fromRGB(255, 138, 42),
    Color3.fromRGB(45, 212, 191),
    Color3.fromRGB(255, 77, 77)
}
local function v_u_141(p_u_108, p109, p_u_110) -- name: confetti
    -- upvalues: (copy) v_u_107, (copy) v_u_19
    local v_u_111 = Random.new(7)
    local v112 = p109.camera.RightVector * Vector3.new(1, 0, 1)
    local v113 = v112.Magnitude <= 0 and Vector3.new(1, 0, 0) or v112.Unit
    local v114 = ((p109.camera.Position - p109.winner.Position) * Vector3.new(1, 0, 1)).Unit
    local v115
    if #p109.winners > 0 then
        v115 = p109.winners[#p109.winners]
    else
        v115 = p109.winner
    end
    local v116
    if #p109.losers > 0 then
        v116 = p109.losers[#p109.losers]
    else
        v116 = p109.loser
    end
    local v117 = v115.Position * Vector3.new(1, 0, 1) - v113 * 4.5 + v114 * 1.5
    local v118 = v116.Position * Vector3.new(1, 0, 1) + v113 * 4 + v114 * 1.5
    local v_u_119 = {}
    local function v131(p120, p121, p122) -- name: add
        -- upvalues: (copy) p_u_108, (ref) v_u_107, (copy) v_u_111, (copy) v_u_119, (copy) p_u_110
        local v123 = p_u_108
        local v124 = v_u_107[v_u_111:NextInteger(1, #v_u_107)]
        local v125 = Instance.new("Part")
        v125.Name = "Confetti"
        v125.Size = Vector3.new(0.22, 0.22, 0.03)
        v125.Color = v124
        v125.Anchored = true
        v125.CanCollide = false
        v125.CanQuery = false
        v125.CanTouch = false
        v125.CastShadow = false
        v125.Material = Enum.Material.SmoothPlastic
        v125.TopSurface = Enum.SurfaceType.Smooth
        v125.BottomSurface = Enum.SurfaceType.Smooth
        v125.Parent = v123
        v125.Material = Enum.Material.Neon
        v125.CFrame = CFrame.new(p120 + Vector3.new(0, -50, 0))
        local v126 = v_u_119
        local v127 = {
            ["p"] = v125,
            ["o"] = p120,
            ["v"] = p121,
            ["t0"] = p_u_110 + p122
        }
        local v128 = v_u_111:NextNumber(-8, 8)
        local v129 = v_u_111:NextNumber(-8, 8)
        local v130 = v_u_111
        v127.spin = Vector3.new(v128, v129, v130:NextNumber(-8, 8))
        v127.sway = v_u_111:NextNumber(0, 6.283185307179586)
        table.insert(v126, v127)
    end
    for v132 = 1, v_u_19.Confetti do
        local v133 = v113 * (4 + 6 * v_u_111:NextNumber())
        local v134 = 14 + 6 * v_u_111:NextNumber()
        v131(v117, v133 + Vector3.new(0, v134, 0) + v114 * v_u_111:NextNumber(-1.5, 1.5), v132 * 0.002 + 0.1)
        local v135 = -v113 * (4 + 6 * v_u_111:NextNumber())
        local v136 = 14 + 6 * v_u_111:NextNumber()
        v131(v118, v135 + Vector3.new(0, v136, 0) + v114 * v_u_111:NextNumber(-1.5, 1.5), v132 * 0.002 + 0.1)
    end
    local v137 = (v115.Position + v116.Position) / 2 * Vector3.new(1, 0, 1)
    local v138 = ((v116.Position - v115.Position) * Vector3.new(1, 0, 1)).Magnitude / 2 + 3.5
    for _ = 1, v_u_19.Rain do
        local v139 = v137 + v113 * v_u_111:NextNumber(-v138 - 0.5, v138 - 0.5) + v114 * v_u_111:NextNumber(-2, 2)
        local v140 = v_u_111:NextNumber(10, 14)
        v131(v139 + Vector3.new(0, v140, 0), Vector3.new(0, 0, 0), 0.3 + v_u_111:NextNumber() * 2.5)
    end
    return v_u_119
end
local function v_u_160(p142, p143) -- name: moveCards
    local v144 = {}
    local v145 = {}
    for _, v146 in p142 do
        local v147 = p143 - v146.t0
        if v147 < 0 then
            continue
        end
        local v148 = v147 * -2.4
        local v149 = math.exp(v148)
        local v150 = v146.o + Vector3.new(0, -3.2, 0) * v147 + (v146.v - Vector3.new(0, -3.2, 0)) * (1 - v149) / 2.4
        local v151 = v146.sway + v147 * 3
        local v152 = math.sin(v151) * 0.4
        local v153 = v146.sway + v147 * 2.3
        local v154 = math.cos(v153) * 0.4
        local v155 = v150 + Vector3.new(v152, 0, v154)
        if v155.Y < -1 then
            local v156 = v155.X
            local v157 = v155.Z
            v155 = Vector3.new(v156, -50, v157)
        end
        local v158 = v146.p
        table.insert(v144, v158)
        local v159 = CFrame.new(v155) * CFrame.Angles(v146.spin.X * v147, v146.spin.Y * v147, v146.spin.Z * v147)
        table.insert(v145, v159)
    end
    if #v144 > 0 then
        workspace:BulkMoveTo(v144, v145, Enum.BulkMoveMode.FireCFrameChanged)
    end
end
local v_u_161 = {}
local function v_u_165(p162) -- name: hideCharacter
    -- upvalues: (copy) v_u_1, (copy) v_u_161
    local v163
    if p162 then
        v163 = v_u_1:GetPlayerByUserId(p162)
    else
        v163 = nil
    end
    if v163 then
        v163 = v163.Character
    end
    if v163 then
        for _, v164 in v163:GetDescendants() do
            if not (v164:IsA("BasePart") or v164:IsA("Decal")) then
                continue
            end
            if v_u_161[v164] == nil then
                v_u_161[v164] = v164:GetAttribute("BigGlovesHid") and 0 or v164.LocalTransparencyModifier
            end
            v164.LocalTransparencyModifier = 1
        end
    end
end
local function v_u_169() -- name: showCharacters
    -- upvalues: (copy) v_u_161
    for v166, v167 in v_u_161 do
        v166.LocalTransparencyModifier = v166:GetAttribute("BigGlovesHid") and 1 or v167
    end
    local v168 = v_u_161
    table.clear(v168)
end
local function v_u_172() -- name: dropSnap
    -- upvalues: (ref) v_u_27, (copy) v_u_26
    local v170 = v_u_27
    v_u_27 = nil
    if v170 then
        for _, v171 in v_u_26(v170) do
            if not v171.copy then
                continue
            end
            v171.copy:Destroy()
            v171.copy = nil
        end
    end
end
function v_u_21.active() -- name: active
    -- upvalues: (ref) v_u_28
    return v_u_28 ~= nil
end
function v_u_21.stop() -- name: stop
    -- upvalues: (ref) v_u_28, (copy) v_u_13, (copy) v_u_169, (copy) v_u_12
    local v173 = v_u_28
    if v173 then
        v_u_28 = nil
        if v173.conn then
            v173.conn:Disconnect()
        end
        for _, v174 in v173.dances do
            v174.stop()
        end
        for _, v175 in v173.all do
            v_u_13.hidden[v175.id] = nil
        end
        v_u_169()
        v_u_13.lineupOn = false
        v_u_12.release("lineup")
        v173.folder:Destroy()
    end
end
local function v_u_220(p176, p_u_177) -- name: show
    -- upvalues: (copy) v_u_21, (copy) v_u_18, (copy) v_u_6, (copy) v_u_19, (copy) v_u_72, (copy) v_u_15, (copy) v_u_106, (copy) v_u_141, (copy) v_u_26, (copy) v_u_13, (copy) v_u_12, (copy) v_u_20, (ref) v_u_28, (copy) v_u_3, (copy) v_u_11, (copy) v_u_160, (copy) v_u_165
    v_u_21.stop()
    v_u_18.stop()
    local v178 = v_u_6.lineup(p176.pitch)
    local v179 = Instance.new("Folder")
    v179.Name = "Lineup"
    v179.Parent = workspace
    local v180 = v178.podiumSize
    local v181 = v_u_19.PodiumColour
    local v182 = Instance.new("Part")
    v182.Name = "Podium"
    v182.Size = v180
    v182.Color = v181
    v182.Anchored = true
    v182.CanCollide = false
    v182.CanQuery = false
    v182.CanTouch = false
    v182.CastShadow = false
    v182.Material = Enum.Material.SmoothPlastic
    v182.TopSurface = Enum.SurfaceType.Smooth
    v182.BottomSurface = Enum.SurfaceType.Smooth
    v182.Parent = v179
    v182.CFrame = v178.podium
    v182.CastShadow = true
    local v183, v184 = v_u_72(v179, p176.winner, v178.winner)
    local v185, v186 = v_u_72(v179, p176.loser, v178.loser)
    local v_u_187 = {}
    if v183 then
        local v188 = v_u_15.play
        local v189 = p176.winner.dance
        table.insert(v_u_187, v188(v183, v189, v184, true))
    end
    if v185 then
        local v190 = v_u_15.play
        table.insert(v_u_187, v190(v185, "clap", v186, true))
    end
    for v191, v192 in p176.wins or {} do
        local v193 = v178.winners[v191]
        local v194, v195
        if v193 then
            v194, v195 = v_u_72(v179, v192, v193)
        else
            v194 = nil
            v195 = nil
        end
        if not v194 then
            continue
        end
        local v196 = v_u_15.play
        local v197 = v192.dance
        table.insert(v_u_187, v196(v194, v197, v195, true))
    end
    for v198, v199 in p176.loses or {} do
        local v200 = v178.losers[v198]
        local v201, v202
        if v200 then
            v201, v202 = v_u_72(v179, v199, v200)
        else
            v201 = nil
            v202 = nil
        end
        if not v201 then
            continue
        end
        local v203 = v_u_15.play
        table.insert(v_u_187, v203(v201, "clap", v202, true))
    end
    local v204 = ((v178.camera.Position - v178.podium.Position) * Vector3.new(1, 0, 1)).Unit
    local v205 = v178.podium.Position + v204 * (v178.podiumSize.Z / 2 + 0.3) - Vector3.new(0, 0.1, 0)
    local v206 = { p176.winner }
    for _, v207 in p176.wins or {} do
        table.insert(v206, v207)
    end
    v_u_106(v179, v205, v206)
    local v_u_208 = v_u_141(v179, v178, os.clock())
    local v_u_209 = v_u_26(p176)
    for _, v210 in v_u_209 do
        v_u_13.hidden[v210.id] = true
    end
    v_u_13.lineupOn = true
    local v211 = v_u_12.fixed
    local v212 = {
        ["cframe"] = v178.camera,
        ["fov"] = v178.fov
    }
    local v213 = v_u_20:GetAttribute("LineupCut")
    v212.cut = v213 ~= "hard" and v213 ~= "black" and (v_u_19.Cut == "black" and "black" or "hard") or v213
    v211("lineup", v212)
    local v_u_214 = p176.key
    v_u_28 = {
        ["folder"] = nil,
        ["dances"] = nil,
        ["all"] = nil,
        ["conn"] = nil,
        ["folder"] = v179,
        ["dances"] = v_u_187,
        ["all"] = v_u_209
    }
    local v_u_215 = v_u_28
    v_u_28.conn = v_u_3.RenderStepped:Connect(function()
        -- upvalues: (ref) v_u_28, (copy) v_u_215, (copy) p_u_177, (ref) v_u_11, (copy) v_u_214, (ref) v_u_21, (copy) v_u_187, (ref) v_u_160, (copy) v_u_208, (copy) v_u_209, (ref) v_u_165
        if v_u_28 == v_u_215 then
            local v216
            if p_u_177 then
                v216 = p_u_177()
            elseif v_u_11.myKey == v_u_214 then
                v216 = v_u_11.phase == "over"
            else
                v216 = false
            end
            if v216 then
                local v217 = os.clock()
                for _, v218 in v_u_187 do
                    v218.step(v217)
                end
                v_u_160(v_u_208, v217)
                for _, v219 in v_u_209 do
                    if v219.kind ~= "human" then
                        continue
                    end
                    v_u_165(v219.userId)
                end
            else
                v_u_21.stop()
            end
        else
            return
        end
    end)
    return true
end
function v_u_21.cut(p221) -- name: cut
    -- upvalues: (ref) v_u_27, (copy) v_u_19, (copy) v_u_11, (copy) v_u_172, (copy) v_u_220
    local v222 = v_u_27
    if v_u_19.On and (v222 and v222.key == v_u_11.myKey) then
        v_u_27 = nil
        return v_u_220(v222, p221)
    else
        v_u_172()
        return false
    end
end
function v_u_21.preview(p223, p224, p225) -- name: preview
    -- upvalues: (copy) v_u_20, (copy) v_u_7, (copy) v_u_5, (copy) v_u_38, (copy) v_u_31, (copy) v_u_11, (copy) v_u_220
    local v226 = {
        ["id"] = -1,
        ["kind"] = "human",
        ["name"] = nil,
        ["dance"] = nil,
        ["glove"] = nil,
        ["colour"] = nil,
        ["userId"] = nil,
        ["copy"] = nil,
        ["name"] = v_u_20.DisplayName,
        ["dance"] = p225 or v_u_7.danceOf(v_u_20:GetAttribute("EquipDance")),
        ["glove"] = v_u_20:GetAttribute("EquipGlove") or "",
        ["colour"] = v_u_5.Colours.Seat[1],
        ["copy"] = v_u_38(v_u_20.Character)
    }
    local v227 = {
        ["id"] = -2,
        ["kind"] = "bot",
        ["name"] = "Bot",
        ["dance"] = nil,
        ["glove"] = nil,
        ["colour"] = nil,
        ["dance"] = p225 or v_u_7.botDance(3, v_u_31),
        ["glove"] = select(2, v_u_7.botLook(3)),
        ["colour"] = v_u_5.Colours.Seat[2]
    }
    local v228 = v_u_220
    local v229 = {
        ["key"] = "preview",
        ["pitch"] = nil,
        ["winner"] = nil,
        ["loser"] = nil,
        ["pitch"] = (not v_u_11.myPitch or v_u_11.myPitch <= 0) and 1 or v_u_11.myPitch
    }
    local v230
    if p223 then
        v230 = v226
    else
        v230 = v227
    end
    v229.winner = v230
    if p223 then
        v226 = v227
    end
    v229.loser = v226
    return v228(v229, p224)
end
function v_u_21.start() -- name: start
    -- upvalues: (copy) v_u_20, (copy) v_u_19, (copy) v_u_7, (copy) v_u_11, (copy) v_u_21, (copy) v_u_172, (copy) v_u_56, (ref) v_u_27
    local v_u_231 = require(script.Parent.Admin)
    if v_u_231.on() then
        v_u_231.add("MATCH", function()
            -- upvalues: (ref) v_u_20, (ref) v_u_19
            local v232 = string.upper
            local v233 = v_u_20:GetAttribute("LineupCut")
            return ("LINE-UP CUT: %*"):format((v232(v233 ~= "hard" and v233 ~= "black" and (v_u_19.Cut == "black" and "black" or "hard") or v233)))
        end, function()
            -- upvalues: (ref) v_u_20, (ref) v_u_19
            local v234 = v_u_20
            local v235 = v_u_20:GetAttribute("LineupCut")
            v234:SetAttribute("LineupCut", (v235 ~= "hard" and v235 ~= "black" and (v_u_19.Cut == "black" and "black" or "hard") or v235) == "hard" and "black" or "hard")
            return nil
        end)
        for _, v_u_236 in v_u_7.Dances do
            v_u_231.add("PREVIEWS", ("DANCE: %*"):format((string.upper(v_u_236.name))), function()
                -- upvalues: (ref) v_u_11, (copy) v_u_231, (ref) v_u_21, (copy) v_u_236
                if v_u_11.myKey ~= nil then
                    return "Go up to the box first"
                end
                v_u_231.close()
                local v_u_237 = os.clock() + 8
                v_u_21.preview(true, function()
                    -- upvalues: (copy) v_u_237
                    return os.clock() < v_u_237
                end, v_u_236.id)
                return nil
            end)
        end
    end
    v_u_11.on("over", function(p238, p239)
        -- upvalues: (ref) v_u_11, (ref) v_u_172, (ref) v_u_56, (ref) v_u_27
        if v_u_11.isMyMatch(p239) then
            local v240 = v_u_11.matches[p239]
            v_u_172()
            if v240 and (not v240.tutorial and v240.practice == 0) then
                local v241 = p238.winner
                if type(v241) == "number" and p238.winner ~= 0 then
                    local v242 = v_u_11.keepers[p238.winner]
                    local v243 = v242 and v242.seat or 0
                    local v244 = {}
                    local v245 = {}
                    for _, v246 in v240.ring do
                        local v247 = v_u_11.keepers[v246]
                        if v247 and v247.seat == v243 then
                            local v248 = v246 == v_u_11.myId and 1 or #v244 + 1
                            table.insert(v244, v248, v246)
                        else
                            if not v247 then
                                continue
                            end
                            local v249 = v246 == v_u_11.myId and 1 or #v245 + 1
                            table.insert(v245, v249, v246)
                        end
                    end
                    local v250 = v_u_56(v244[1] or 0)
                    local v251 = v_u_56(v245[1] or 0)
                    if v250 and v251 then
                        local v252 = {}
                        local v253 = {}
                        for v254 = 2, #v244 do
                            local v255 = v_u_56(v244[v254])
                            if not v255 then
                                continue
                            end
                            table.insert(v252, v255)
                        end
                        for v256 = 2, #v245 do
                            local v257 = v_u_56(v245[v256])
                            if not v257 then
                                continue
                            end
                            table.insert(v253, v257)
                        end
                        v_u_27 = {
                            ["key"] = p239,
                            ["pitch"] = v240.pitch,
                            ["winner"] = v250,
                            ["loser"] = v251,
                            ["wins"] = v252,
                            ["loses"] = v253
                        }
                    end
                    return
                end
            end
        end
    end)
end
return v_u_21
