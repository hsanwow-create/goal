local v1 = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local v_u_2 = require(v1.Config)
local v_u_3 = require(v1.Heat)
local v_u_4 = {}
local v_u_5 = v_u_2.PowerTakes.A
local v_u_6 = v_u_5.Flight
local v_u_7 = v_u_5.Gloves
local v8 = v_u_2.RealFx.Images.streak
local v_u_9 = "rbxassetid://" .. tostring(v8)
local v_u_10 = nil
local v_u_11 = nil
local v_u_12 = nil
local v_u_13 = {}
local v_u_14 = {}
local v_u_15 = {
    "Boot",
    "Net",
    "Parry",
    "Pop",
    "Save"
}
local v_u_16 = {
    ["trail"] = false
}
local v_u_17 = {}
local function v_u_38(p18, p19, p20, p21, p22) -- name: ribbon
    -- upvalues: (copy) v_u_6, (copy) v_u_9
    local v23 = Instance.new("Attachment")
    v23.Parent = p18
    local v24 = Instance.new("Attachment")
    v24.Parent = p18
    local v25 = Vector3.new(0, 1, 0) * (p19 / 2)
    local v26 = Vector3.new(-0, -1, -0) * (p19 / 2)
    v23.Position = v25
    v24.Position = v26
    local v27 = Instance.new("Trail")
    v27.Enabled = false
    v27.Attachment0 = v23
    v27.Attachment1 = v24
    v27.FaceCamera = true
    v27.Lifetime = p20
    local v28 = v_u_6.MinStep
    local v29 = v_u_6.Length
    v27.MinLength = v28
    v27.MaxLength = v29
    local v30 = v_u_9
    local v31 = Enum.TextureMode.Stretch
    v27.Texture = v30
    v27.TextureMode = v31
    v27.LightEmission = p21 and 0.17 or 0.23
    v27.LightInfluence = 0.13
    v27.WidthScale = NumberSequence.new(1, v_u_6.EndScale)
    if not p21 then
        local v32 = ColorSequence.new
        local v33 = {}
        local v34 = ColorSequenceKeypoint.new(0, v_u_6.Air)
        local v35 = ColorSequenceKeypoint.new
        local v36 = 0.19
        local v37
        if p22 then
            v37 = v_u_6.Deep
        else
            v37 = v_u_6.Air
        end
        __set_list(v33, 1, {v34, v35(v36, v37), ColorSequenceKeypoint.new(0.51, v_u_6.Deep), ColorSequenceKeypoint.new(1, v_u_6.Deep)})
        v27.Color = v32(v33)
    end
    v27.Parent = p18
    return v27
end
local function v_u_59() -- name: newShot
    -- upvalues: (copy) v_u_5, (ref) v_u_11, (copy) v_u_6, (copy) v_u_9, (copy) v_u_38
    local v39 = Instance.new("Part")
    v39.Name = "Slipstream"
    v39.Size = Vector3.new(1, 1, 1) * v_u_5.Anchor
    v39.Transparency = 1
    v39.Anchored = true
    v39.CanCollide = false
    v39.CanQuery = false
    v39.CanTouch = false
    v39.CastShadow = false
    local v40 = Instance.new("Attachment")
    v40.Parent = v39
    local v41 = v_u_11.emitter(v_u_6.Cut, 0, v40)
    local v42 = v_u_11.emitter
    local v43 = v_u_6.Shade
    local v44 = Instance.new("Attachment")
    v44.Parent = v39
    local v45 = v42(v43, 0, v44)
    v45.Enabled = false
    local v46 = {
        ["part"] = nil,
        ["look"] = nil,
        ["cut"] = nil,
        ["nozzle"] = nil,
        ["shade"] = nil,
        ["history"] = nil,
        ["head"] = 0,
        ["count"] = 0,
        ["core"] = nil,
        ["a"] = nil,
        ["b"] = nil,
        ["part"] = v39,
        ["look"] = {
            ["trail"] = false
        },
        ["cut"] = v41,
        ["nozzle"] = v40,
        ["shade"] = v45
    }
    local v47 = v_u_6.History
    v46.history = table.create(v47)
    local v48 = v_u_6.CoreWidth
    local v49 = v_u_6.CoreLife
    local v50 = Instance.new("Attachment")
    v50.Parent = v39
    local v51 = Instance.new("Attachment")
    v51.Parent = v39
    local v52 = Vector3.new(0, 1, 0) * (v48 / 2)
    local v53 = Vector3.new(-0, -1, -0) * (v48 / 2)
    v50.Position = v52
    v51.Position = v53
    local v54 = Instance.new("Trail")
    v54.Enabled = false
    v54.Attachment0 = v50
    v54.Attachment1 = v51
    v54.FaceCamera = true
    v54.Lifetime = v49
    local v55 = v_u_6.MinStep
    local v56 = v_u_6.Length
    v54.MinLength = v55
    v54.MaxLength = v56
    local v57 = v_u_9
    local v58 = Enum.TextureMode.Stretch
    v54.Texture = v57
    v54.TextureMode = v58
    v54.LightEmission = 0.17
    v54.LightInfluence = 0.13
    v54.WidthScale = NumberSequence.new(1, v_u_6.EndScale)
    v54.Parent = v39
    v46.core = v54
    v46.a = v_u_38(v39, v_u_6.AirWidth, v_u_6.Life, false)
    v46.b = v_u_38(v39, v_u_6.AirWidth, v_u_6.Life, false, true)
    return v46
end
local function v_u_65(p60) -- name: stopShot
    local v61 = p60.core
    local v62 = p60.a
    local v63 = p60.b
    v61.Enabled = false
    v62.Enabled = false
    v63.Enabled = false
    p60.core:Clear()
    p60.a:Clear()
    p60.b:Clear()
    p60.shade.Enabled = false
    p60.shade:Clear()
    p60.cut:Clear()
    p60.part.Parent = nil
    local v64 = p60.look
    p60.model = nil
    p60.id = nil
    p60.last = nil
    v64.spin = nil
    p60.head = 0
    p60.count = 0
end
function v_u_4.curveEnd(p66) -- name: curveEnd
    -- upvalues: (copy) v_u_13, (copy) v_u_65
    for _, v67 in v_u_13 do
        if v67.model ~= p66 then
            continue
        end
        v_u_65(v67)
        return
    end
end
local function v_u_90(p68, p69, p70, p71, p72, p73, p74) -- name: gapFor
    -- upvalues: (copy) v_u_6
    local v75 = p68.history[p68.head][p69]
    local v76 = p71
    for v77 = 1, p68.count - 1 do
        local v78 = p68.history[(p68.head - v77 - 1) % v_u_6.History + 1]
        local v79 = (p74 - v78.t) / p70
        if v79 > 1 then
            break
        end
        local v80 = v78[p69]
        if p71 <= v79 then
            local v81 = v80 - v75
            local v82 = v81 - p73 * v81:Dot(p73)
            local v83 = v75 - p72
            local v84 = -v83:Dot(v82) / math.max(1e-8, v82:Dot(v82))
            local v85 = v83 + v81 * math.clamp(v84, 0, 1)
            local v86 = v85:Dot(p73)
            if v86 < p68.depth then
                if (v85 - p73 * v86).Magnitude > p68.radius + v_u_6.Clearance then
                    v79 = v76
                end
            else
                v79 = v76
            end
        else
            v79 = v76
        end
        v76 = v79
        v75 = v80
    end
    local v87 = v_u_6.GapSteps
    local v88 = v76 * v_u_6.GapSteps
    local v89 = math.ceil(v88)
    return math.min(v87, v89)
end
local function v_u_112(p91, p92, p93, p94) -- name: protectBall
    -- upvalues: (copy) v_u_6, (copy) v_u_90, (copy) v_u_17
    p91.head = p91.head % v_u_6.History + 1
    local v95 = v_u_6.History
    local v96 = p91.count + 1
    p91.count = math.min(v95, v96)
    local v97 = p91.history[p91.head]
    local v98 = p92 + p93
    local v99 = p92 - p93
    v97.t = p94
    v97.core = p92
    v97.a = v98
    v97.b = v99
    local v100 = workspace.CurrentCamera
    local v101
    if v100 then
        v101 = v100.CFrame.Position
    else
        v101 = p92
    end
    p91.depth = (p92 - v101).Magnitude
    local v102 = p91.depth <= 0.00001 and Vector3.new(0, 0, 0) or (p92 - v101).Unit
    local v103 = v_u_90(p91, "core", v_u_6.CoreLife, v_u_6.CoreGap, v101, v102, p94)
    local v104 = v_u_90(p91, "a", v_u_6.Life, v_u_6.AirGap, v101, v102, p94)
    local v105 = v_u_90(p91, "b", v_u_6.Life, v_u_6.AirGap, v101, v102, p94)
    if v103 ~= p91.coreGap then
        local v106 = p91.core
        local v107 = v_u_17[v103]
        p91.coreGap = v103
        v106.Transparency = v107
    end
    if v104 ~= p91.aGap then
        local v108 = p91.a
        local v109 = v_u_17[v104]
        p91.aGap = v104
        v108.Transparency = v109
    end
    if v105 ~= p91.bGap then
        local v110 = p91.b
        local v111 = v_u_17[v105]
        p91.bGap = v105
        v110.Transparency = v111
    end
end
function v_u_4.curve(p113, p114) -- name: curve
    -- upvalues: (copy) v_u_4, (copy) v_u_16, (copy) v_u_13, (copy) v_u_65, (copy) v_u_2, (copy) v_u_3, (copy) v_u_6, (copy) v_u_112, (ref) v_u_12
    if not p113 then
        return nil
    end
    local v115 = p114.plan
    if not p114.left or (p114.phase ~= "flight" or p114.t >= v115.t0 + v115.flight) then
        v_u_4.curveEnd(p113)
        return v_u_16
    end
    local v116 = nil
    for _, v117 in v_u_13 do
        if v117.model == p113 then
            v116 = v117
            break
        end
        if v117.model then
            continue
        end
        v116 = v117
    end
    if not v116 then
        return nil
    end
    local v118 = p114.pos
    if v116.id ~= v115.id then
        if v116.model then
            v_u_65(v116)
        end
        local v119 = v115.id
        v116.model = p113
        v116.id = v119
        v116.last = v118
        v116.look.spin = p113:GetPivot().Rotation
        v116.theta = 0
        v116.sign = 0
        v116.run = 0
        local v120 = p113.PrimaryPart
        local v121
        if v120 then
            v121 = v120.Size.X
        else
            v121 = v_u_2.Ball.Size
        end
        v116.radius = v121 / 2
        local v122 = v_u_3.colour(p114.heat)
        v116.core.Color = ColorSequence.new(v122:Lerp(Color3.new(1, 1, 1), 0.22), v122)
    end
    local v123 = v115.swing.right
    local v124 = (Vector3.new(0, 1, 0)):Cross(v123)
    local v125 = v118 - v116.last
    local v126 = v125:Dot(v123)
    local v127 = math.sign(v126)
    if v127 ~= 0 and v127 ~= v116.sign then
        if v116.run >= v_u_6.CutAfter then
            local v128 = v123 * v116.sign
            v116.nozzle.CFrame = CFrame.fromMatrix(v128 * v_u_6.CutOffset, Vector3.new(0, 1, 0), v128)
            v116.cut:Emit(v_u_6.Cut.Count)
        end
        v116.sign = v127
        v116.run = 0
    end
    v116.run = v116.run + math.abs(v126)
    local v129 = v125:Dot(v124)
    local v130 = v126 * v_u_6.Twist + v116.sign * math.abs(v129) * v_u_6.Coast
    local v131 = v124 * v130 + (Vector3.new(0, 1, 0)):Cross(v124) * (v129 * v_u_6.Roll) + Vector3.new(0, 1, 0) * (v126 * v_u_6.SideSpin)
    local v132 = v131.Magnitude
    if v132 > 0.00001 then
        local v133 = v_u_6.MaxStep
        local v134 = math.min(v132, v133)
        v116.look.spin = CFrame.fromAxisAngle(v131.Unit, v134) * v116.look.spin
        v116.theta = v116.theta + v130 * v134 / v132
    end
    v116.last = v118
    local v135 = v116.theta
    local v136 = v123 * math.sin(v135)
    local v137 = v116.theta
    local v138 = (v136 + Vector3.new(0, 1, 0) * math.cos(v137)) * v_u_6.Radius
    v116.part.CFrame = CFrame.new(v118)
    local v139 = v116.a
    local v140 = Vector3.new(0, 1, 0) * (v_u_6.AirWidth / 2)
    v139.Attachment0.Position = v138 + v140
    v139.Attachment1.Position = v138 - v140
    local v141 = v116.b
    local v142 = -v138
    local v143 = Vector3.new(0, 1, 0) * (v_u_6.AirWidth / 2)
    v141.Attachment0.Position = v142 + v143
    v141.Attachment1.Position = v142 - v143
    v_u_112(v116, v118, v138, p114.t)
    if not v116.part.Parent then
        v116.part.Parent = v_u_12
        v116.shade.Enabled = true
        v116.shade:Emit(1)
        local v144 = v116.core
        local v145 = v116.a
        local v146 = v116.b
        v144.Enabled = true
        v145.Enabled = true
        v146.Enabled = true
    end
    return v116.look
end
function v_u_4.curveStrike(p147) -- name: curveStrike
    -- upvalues: (ref) v_u_11, (copy) v_u_5
    v_u_11.play("takeABoot", p147.at - p147.dir * v_u_5.BootBack, p147.dir, 0, v_u_11.tierScale(p147.heat))
end
function v_u_4.curveHit(p148) -- name: curveHit
    -- upvalues: (ref) v_u_11
    local v149 = p148.kind == "net" and "takeANet" or "takeAParry"
    v_u_11.play(v149, p148.at, p148.dir, p148.heat, v_u_11.tierScale(p148.heat))
end
local v_u_150 = 6.283185307179586 / v_u_7.Segments
local function v_u_162() -- name: newKeeper
    -- upvalues: (copy) v_u_5, (copy) v_u_7, (ref) v_u_11
    local v151 = Instance.new("Part")
    v151.Name = "GoldBand"
    v151.Size = Vector3.new(1, 1, 1) * v_u_5.Anchor
    v151.Transparency = 1
    v151.Anchored = true
    v151.CanCollide = false
    v151.CanQuery = false
    v151.CanTouch = false
    v151.CastShadow = false
    local v152 = {}
    for v153 = 1, v_u_7.Segments do
        local v154 = Instance.new("Part")
        v154.Name = "Gold"
        v154.Size = Vector3.new(1, 1, 1) * v_u_5.Anchor
        v154.Transparency = 1
        v154.Anchored = true
        v154.CanCollide = false
        v154.CanQuery = false
        v154.CanTouch = false
        v154.CastShadow = false
        v154.Shape = Enum.PartType.Cylinder
        v154.Material = Enum.Material.SmoothPlastic
        v154.Color = v_u_7.Gold
        v154.Parent = v151
        v152[v153] = {
            ["part"] = v154
        }
    end
    local v155 = Instance.new("Part")
    v155.Name = "Fuse"
    v155.Size = Vector3.new(1, 1, 1) * v_u_5.Anchor
    v155.Transparency = 1
    v155.Anchored = true
    v155.CanCollide = false
    v155.CanQuery = false
    v155.CanTouch = false
    v155.CastShadow = false
    local v156 = Enum.PartType.Ball
    local v157 = Enum.Material.Neon
    v155.Shape = v156
    v155.Material = v157
    v155.Color = v_u_7.Hot
    v155.Transparency = 0
    v155.Parent = v151
    local v158 = v_u_11.emitter
    local v159 = v_u_7.Flakes
    local v160 = Instance.new("Attachment")
    v160.Parent = v155
    local v161 = v158(v159, 0, v160)
    v161.Enabled = false
    return {
        ["part"] = v151,
        ["links"] = v152,
        ["tip"] = v155,
        ["flakes"] = v161
    }
end
local function v_u_184(p163, p164) -- name: setBand
    -- upvalues: (copy) v_u_150
    p163.style = p164
    p163.tip.Size = Vector3.new(1, 1, 1) * p164.Tip
    local v165 = CFrame.new(p164.Side, p164.Up, p164.Back)
    local v166 = CFrame.Angles
    local v167 = p164.Tilt
    p163.mount = v165 * v166(math.rad(v167), 0, 0)
    local v168 = v_u_150
    local v169 = 2 * p164.Radius + p164.Width
    local v170 = v168 / 2
    local v171 = v169 * math.tan(v170)
    local v172 = p164.Width
    local v173 = p164.Width
    p163.full = Vector3.new(v171, v172, v173)
    for v174, v175 in p163.links do
        local v176 = (v174 - 0.5) * v_u_150
        local v177 = p164.Radius
        local v178 = math.sin(v176)
        local v179 = math.cos(v176)
        local v180 = Vector3.new(v178, v179, 0)
        local v181 = CFrame.fromMatrix
        local v182 = v180 * v177
        local v183 = -v178
        v175.offset = v181(v182, Vector3.new(v179, v183, 0), v180)
        v175.part.Size = p163.full
        v175.short = false
    end
end
local function v_u_216(p185, p186, p187) -- name: drawBand
    -- upvalues: (copy) v_u_150, (ref) v_u_12
    local v188 = p185.style
    local v189 = p186.CFrame * p185.mount
    local v190 = p187 * 6.283185307179586
    local v191 = p185.tip
    local v192 = v188.Radius
    local v193 = math.sin(v190)
    local v194 = math.cos(v190)
    local v195 = Vector3.new(v193, v194, 0)
    local v196 = CFrame.fromMatrix
    local v197 = v195 * v192
    local v198 = -v193
    v191.CFrame = v189 * v196(v197, Vector3.new(v194, v198, 0), v195)
    for v199, v200 in p185.links do
        local v201 = v200.part
        local v202 = v199 * v_u_150 - v190
        if v202 <= 0 then
            v201.Transparency = 1
        else
            if v202 < v_u_150 then
                v200.short = true
                local v203 = 2 * v188.Radius + v188.Width
                local v204 = v202 / 2
                local v205 = v203 * math.tan(v204)
                local v206 = v188.Width
                local v207 = v188.Width
                v201.Size = Vector3.new(v205, v206, v207)
                local v208 = v190 + v202 / 2
                local v209 = v188.Radius
                local v210 = math.sin(v208)
                local v211 = math.cos(v208)
                local v212 = Vector3.new(v210, v211, 0)
                local v213 = CFrame.fromMatrix
                local v214 = v212 * v209
                local v215 = -v210
                v201.CFrame = v189 * v213(v214, Vector3.new(v211, v215, 0), v212)
            else
                if v200.short then
                    v200.short = false
                    v201.Size = p185.full
                end
                v201.CFrame = v189 * v200.offset
            end
            v201.Transparency = 0
        end
    end
    if not p185.part.Parent then
        p185.part.Parent = v_u_12
        p185.flakes.Enabled = true
    end
end
function v_u_4.glovesOff(p217) -- name: glovesOff
    -- upvalues: (copy) v_u_14
    for _, v218 in v_u_14 do
        if v218.id ~= p217 then
            continue
        end
        if v218.part.Parent then
            v218.flakes.Enabled = false
            v218.flakes:Clear()
            v218.part.Parent = nil
            v218.style = nil
        end
        if v218.rig then
            v218.rig:destroy()
        end
        v218.id = nil
        v218.model = nil
        v218.rig = nil
        v218.from = nil
        v218.size = nil
        return
    end
end
local function v_u_228(p219, p220, p221, p222) -- name: hands
    -- upvalues: (ref) v_u_11, (copy) v_u_3
    local v223
    if p219 then
        v223 = p219:FindFirstChild("HumanoidRootPart")
    else
        v223 = p219
    end
    local v224
    if v223 and v223:IsA("BasePart") then
        v224 = v223.CFrame.RightVector
    else
        v224 = p222:Cross(Vector3.new(0, 1, 0))
    end
    local v225 = v224.Magnitude < 0.00001 and Vector3.new(1, 0, 0) or v224
    local v226
    if p219 then
        v226 = p219:FindFirstChild("LeftHand")
    else
        v226 = p219
    end
    if p219 then
        p219 = p219:FindFirstChild("RightHand")
    end
    local v227
    if v226 and v226:IsA("BasePart") then
        v227 = v226.Position
    else
        v227 = p221
    end
    if p219 and p219:IsA("BasePart") then
        p221 = p219.Position
    end
    if v227 then
        v_u_11.play(p220, v227, -v225, v_u_3.cap() / 2)
    end
    if p221 then
        v_u_11.play(p220, p221, v225, v_u_3.cap() / 2)
    end
end
function v_u_4.glovesSave(p229) -- name: glovesSave
    -- upvalues: (copy) v_u_228
    v_u_228(p229.model, "takeASave", p229.at, p229.dir)
end
local function v_u_238(p230, p231) -- name: scaleAt
    -- upvalues: (copy) v_u_7
    local v232 = p230 / v_u_7.Grow
    local v233 = math.min(v232, 1)
    local v234 = (p230 - v_u_7.Grow) / v_u_7.Settle
    local v235 = math.clamp(v234, 0, 1)
    local v236 = p231 / v_u_7.Shrink
    local v237 = math.min(v236, 1)
    return 1 + ((v_u_7.Peak - 1) * (1 - (1 - v233) ^ 3) - (v_u_7.Peak - v_u_7.Size) * (v235 * v235 * (3 - v235 * 2))) * (v237 * v237 * (3 - v237 * 2))
end
function v_u_4.gloves(p239, p240, p241) -- name: gloves
    -- upvalues: (copy) v_u_4, (copy) v_u_14, (copy) v_u_7, (copy) v_u_184, (copy) v_u_216, (ref) v_u_10, (copy) v_u_238, (copy) v_u_228
    local v242 = p241.t - p241.from
    local v243 = p241.to - p241.t
    if not p240 or (not p240.Parent or (v242 < 0 or v243 <= 0)) then
        v_u_4.glovesOff(p239)
        return
    end
    local v244 = nil
    for _, v245 in v_u_14 do
        if v245.id == p239 then
            v244 = v245
            break
        end
        if v245.id then
            continue
        end
        v244 = v245
    end
    if v244 then
        if v244.model ~= p240 or v244.rig and not v244.rig:alive() then
            if v244.part.Parent then
                v244.flakes.Enabled = false
                v244.flakes:Clear()
                v244.part.Parent = nil
                v244.style = nil
            end
            if v244.rig then
                v244.rig:destroy()
            end
            v244.id = nil
            v244.model = nil
            v244.rig = nil
            v244.from = nil
            v244.size = nil
            v244.id = p239
            v244.model = p240
        end
        local v246 = p240:FindFirstChild("HumanoidRootPart") or p240.PrimaryPart
        if v246 and v246:IsA("BasePart") then
            local v247 = workspace.CurrentCamera
            local v248 = p241.mine
            if v248 then
                v248 = not v247 or (v247.CFrame.Position - v246.Position).Magnitude < v_u_7.Close
            end
            local v249
            if v248 then
                v249 = v_u_7.Own
            else
                v249 = v_u_7.Far
            end
            if v244.style ~= v249 then
                v_u_184(v244, v249)
            end
            v_u_216(v244, v246, v242 / (p241.to - p241.from))
        elseif v244.part.Parent then
            v244.flakes.Enabled = false
            v244.flakes:Clear()
            v244.part.Parent = nil
            v244.style = nil
        end
        if not v244.rig then
            v244.rig = v_u_10.gloveRig(p240)
            if not v244.rig then
                return
            end
        end
        local v250 = v_u_238(v242, v243)
        if v250 ~= v244.size then
            v244.rig:set(v250)
            v244.size = v250
        end
        if v244.from ~= p241.from then
            v244.from = p241.from
            if v242 < v_u_7.Grow then
                v_u_228(p240, "takeAPop", nil, Vector3.new(0, 0, 1))
            end
        end
    end
end
function v_u_4.start(p251) -- name: start
    -- upvalues: (ref) v_u_10, (ref) v_u_11, (ref) v_u_12, (copy) v_u_15, (copy) v_u_5, (copy) v_u_6, (copy) v_u_17, (copy) v_u_13, (copy) v_u_59, (copy) v_u_14, (copy) v_u_162
    local v252 = p251.RealFx
    local v253 = p251.folder("TakeA")
    v_u_10 = p251
    v_u_11 = v252
    v_u_12 = v253
    local v254 = {}
    for _, v255 in v_u_15 do
        local v256 = v_u_5[v255]
        local v257 = "takeA" .. v255
        local v258
        if v255 == "Pop" then
            v258 = v_u_5.Keepers * 2
        elseif v255 == "Save" then
            v258 = v_u_5.Balls * 2
        else
            v258 = v_u_5.Balls
        end
        v_u_11.define(v257, v256.Pieces, {
            ["Width"] = v256.Width,
            ["Cap"] = v256.Cap,
            ["Pool"] = v258
        })
        table.insert(v254, v257)
    end
    v_u_11.preload(v254)
    for v259 = 1, v_u_6.GapSteps do
        local v260 = v259 / v_u_6.GapSteps
        local v261 = v_u_17
        local v262
        if v260 + v_u_6.FadeIn >= 1 then
            v262 = NumberSequence.new(1)
        else
            v262 = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(v260, 1),
                NumberSequenceKeypoint.new(v260 + v_u_6.FadeIn, 0.04),
                NumberSequenceKeypoint.new(1, 1)
            })
        end
        v261[v259] = v262
    end
    for v263 = 1, v_u_5.Balls do
        v_u_13[v263] = v_u_59()
        for v264 = 1, v_u_6.History do
            v_u_13[v263].history[v264] = {
                ["t"] = 0,
                ["core"] = Vector3.new(0, 0, 0),
                ["a"] = Vector3.new(0, 0, 0),
                ["b"] = Vector3.new(0, 0, 0)
            }
        end
    end
    for v265 = 1, v_u_5.Keepers do
        v_u_14[v265] = v_u_162()
    end
end
function v_u_4.clear() -- name: clear
    -- upvalues: (copy) v_u_13, (copy) v_u_65, (copy) v_u_14, (copy) v_u_15, (ref) v_u_11
    for _, v266 in v_u_13 do
        v_u_65(v266)
    end
    for _, v267 in v_u_14 do
        if v267.part.Parent then
            v267.flakes.Enabled = false
            v267.flakes:Clear()
            v267.part.Parent = nil
            v267.style = nil
        end
        if v267.rig then
            v267.rig:destroy()
        end
        v267.id = nil
        v267.model = nil
        v267.rig = nil
        v267.from = nil
        v267.size = nil
    end
    for _, v268 in v_u_15 do
        v_u_11.stop("takeA" .. v268)
    end
end
return v_u_4
