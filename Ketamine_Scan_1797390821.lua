local v_u_1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v4 = v2:WaitForChild("Shared")
local v_u_5 = require(v4.Config)
local v_u_6 = require(v4.Arena)
local v_u_7 = require(v4.Shop)
local v_u_8 = require(v4.Looks)
local v_u_9 = require(v4.Glint)
local v_u_10 = require(script.Parent.State)
local v_u_11 = require(script.Parent.View)
local v12 = {}
local v_u_13 = v_u_5.TierFx
local v_u_14 = v_u_13.Glint
local v_u_15 = {}
local function v_u_28(p16) -- name: axisOf
    local v17 = p16.Size
    local v18 = p16.CFrame
    local v19, v20, v21
    if v17.X >= v17.Y and v17.X >= v17.Z then
        v19 = v18.RightVector
        v20 = v17.X
        local v22 = v17.Y
        local v23 = v17.Z
        v21 = math.min(v22, v23)
    elseif v17.Y >= v17.Z then
        v19 = v18.UpVector
        v20 = v17.Y
        local v24 = v17.X
        local v25 = v17.Z
        v21 = math.min(v24, v25)
    else
        v19 = v18.LookVector
        v20 = v17.Z
        local v26 = v17.X
        local v27 = v17.Y
        v21 = math.min(v26, v27)
    end
    if v19.Y < -0.5 then
        v19 = -v19
    end
    return v19, v20, v21
end
local v_u_29 = v_u_13.Blade
local function v_u_37(p30, p31) -- name: seqOf
    local v32 = {}
    for _, v33 in p30 do
        local v34 = NumberSequenceKeypoint.new
        local v35 = v33[1]
        local v36 = v33[2] * p31
        table.insert(v32, v34(v35, v36))
    end
    return NumberSequence.new(v32)
end
local function v_u_79(p38, p39, p40, p41, p42) -- name: buildBlade
    -- upvalues: (copy) v_u_29, (copy) v_u_28, (copy) v_u_37
    local v43 = p38.made
    local v44 = v_u_29.Zone
    local v45, v46 = v_u_28(p40)
    local v47 = v_u_28(p39[1])
    local v48 = v44.Depth * p42
    local v49 = {}
    for _, v50 in p39 do
        local v51, v52 = v_u_28(v50)
        local v53 = v45 * ((v50.Position - p40.Position):Dot(v45) >= 0 and 1 or -1)
        local v54 = v50.Position - v51 * (v52 / 2)
        local v55 = v44.Post.Foot * p42
        local v56 = v52 + v44.Post.Over * p42
        local v57 = v54 + v51 * ((v55 + v56) / 2) + v53 * (v44.Post.From + v44.Post.Width / 2) * p42
        local v58 = {
            ["part"] = nil,
            ["piece"] = "Post"
        }
        local v59 = v44.Post.Width * p42
        local v60 = v56 - v55
        local v61 = Vector3.new(v59, v60, v48)
        local v62 = Instance.new("Part")
        v62.Name = "TierFx"
        v62.Parent = v50
        table.insert(v43, v62)
        v62.Anchored = true
        v62.CanCollide = false
        v62.CanQuery = false
        v62.CanTouch = false
        v62.CastShadow = false
        v62.Massless = true
        v62.Transparency = 1
        v62.Size = v61
        v62.CFrame = CFrame.fromMatrix(v57, v53, v51)
        v58.part = v62
        table.insert(v49, v58)
    end
    local v63 = p40.Position + v47 * (v44.Bar.Above + v44.Bar.Height / 2) * p42
    local v64 = v46 + 2 * v44.Bar.Past * p42
    local v65 = v44.Bar.Height * p42
    local v66 = Vector3.new(v64, v65, v48)
    local v67 = {
        ["part"] = nil,
        ["piece"] = "Bar"
    }
    local v68 = Instance.new("Part")
    v68.Name = "TierFx"
    v68.Parent = p40
    table.insert(v43, v68)
    v68.Anchored = true
    v68.CanCollide = false
    v68.CanQuery = false
    v68.CanTouch = false
    v68.CastShadow = false
    v68.Massless = true
    v68.Transparency = 1
    v68.Size = v66
    v68.CFrame = CFrame.fromMatrix(v63, v45, v47)
    v67.part = v68
    table.insert(v49, v67)
    for _, v69 in v49 do
        for _, v70 in v_u_29.Kinds do
            local v71 = v69.part
            local v72 = Instance.new("ParticleEmitter")
            v72.Name = "TierFx"
            v72.Parent = v71
            table.insert(v43, v72)
            v72.Texture = v70.Texture
            if v70.Flipbook then
                v72.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
                v72.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
            end
            local v73 = ColorSequence.new
            local v74
            if v70.Colour == "core" then
                v74 = p41.core
            else
                v74 = p41.main
            end
            v72.Color = v73(v74)
            v72.LightEmission = not v70.Paints and 1 or p41.paint
            v72.LightInfluence = 0
            v72.Brightness = v70.Brightness * p41.brightness
            v72.Rate = v70.Rate[v69.piece] * p41.rate
            v72.Lifetime = NumberRange.new(v70.Life[1], v70.Life[2])
            v72.EmissionDirection = Enum.NormalId.Top
            v72.Speed = NumberRange.new(v70.Speed[1] * p42, v70.Speed[2] * p42)
            v72.Drag = v70.Drag
            v72.Acceleration = v47 * ((v70.Rise or 0) * p42)
            local v75 = v70.Spread[v69.piece]
            v72.SpreadAngle = Vector2.new(v75[1], v75[2])
            v72.Shape = Enum.ParticleEmitterShape.Box
            v72.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
            v72.Size = v_u_37(v70.Size, p42)
            v72.Transparency = v_u_37(v70.Transparency, 1)
            v72.Orientation = Enum.ParticleOrientation.FacingCamera
            local v76 = v70.Rotation or 0
            v72.Rotation = NumberRange.new(-v76, v76)
            local v77 = v70.RotSpeed or 0
            v72.RotSpeed = NumberRange.new(-v77, v77)
            v72.ZOffset = v70.ZOffset * p42
            v72.Enabled = false
            local v78 = p38.blade
            table.insert(v78, v72)
        end
    end
end
local function v_u_116(p80, p81, p82, p83) -- name: build
    -- upvalues: (copy) v_u_8, (copy) v_u_28, (copy) v_u_14, (copy) v_u_13, (copy) v_u_29, (copy) v_u_9, (copy) v_u_79
    local v84 = {}
    local v85 = nil
    for _, v86 in v_u_8.frameParts(p80) do
        if v86.Name == "Post" then
            table.insert(v84, v86)
        else
            if v86.Name ~= "Crossbar" then
                continue
            end
            v85 = v86
        end
    end
    table.sort(v84, function(p87, p88)
        -- upvalues: (ref) v_u_28
        return select(2, v_u_28(p87)) > select(2, v_u_28(p88))
    end)
    if #v84 < 2 or not v85 then
        return nil
    end
    local _, v89 = v_u_28(v85)
    local v90 = v89 / v_u_14.BarLength
    local v91 = v_u_13.Tints[p82.id] or v_u_13.Tint
    local v92 = {}
    local v93 = {
        ["goal"] = nil,
        ["key"] = nil,
        ["defender"] = nil,
        ["centre"] = nil,
        ["k"] = nil,
        ["period"] = nil,
        ["barStart"] = 0,
        ["pieces"] = nil,
        ["winks"] = nil,
        ["frame"] = nil,
        ["blade"] = nil,
        ["made"] = nil,
        ["on"] = false,
        ["t0"] = 0,
        ["lastTr"] = 0,
        ["goal"] = p80,
        ["key"] = p81,
        ["centre"] = v85.Position,
        ["k"] = v90,
        ["period"] = p83,
        ["pieces"] = {},
        ["winks"] = {},
        ["frame"] = { v84[1], v84[2], v85 },
        ["blade"] = {},
        ["made"] = v92
    }
    local v94 = v_u_29.On
    if v94 then
        v94 = v_u_9.bladeLook(v_u_29, v_u_13.Tints, v_u_13.Tint, p82.id, p82.rarity)
    end
    if v94 then
        v_u_79(v93, { v84[1], v84[2] }, v85, v94, v90)
        return v93
    end
    local v95 = 0
    for _, v96 in { v84[1], v84[2], v85 } do
        local v97, v98, v99 = v_u_28(v96)
        if v96 ~= v85 then
            v95 = math.max(v95, v98)
        end
        local v100 = Instance.new("Attachment")
        v100.Name = "TierFx"
        v100.Parent = v96
        table.insert(v92, v100)
        local v101 = Instance.new("Attachment")
        v101.Name = "TierFx"
        v101.Parent = v96
        table.insert(v92, v101)
        local v102 = Instance.new("Beam")
        v102.Name = "TierFx"
        v102.Parent = v96
        table.insert(v92, v102)
        v102.Attachment0 = v100
        v102.Attachment1 = v101
        v102.FaceCamera = true
        v102.Segments = 1
        v102.Width0 = v_u_14.Width * v99
        v102.Width1 = v_u_14.Width * v99
        v102.ZOffset = v99 / 2 + v_u_14.Lift
        v102.Color = ColorSequence.new(v91)
        local v103 = {}
        for _, v104 in v_u_9.profile(v_u_14.Peak) do
            local v105 = NumberSequenceKeypoint.new
            local v106 = v104[1]
            local v107 = v104[2]
            table.insert(v103, v105(v106, v107))
        end
        v102.Transparency = NumberSequence.new(v103)
        v102.LightEmission = 1
        v102.LightInfluence = 0
        v102.Enabled = false
        local v108 = v93.pieces
        local v109 = {
            ["part"] = nil,
            ["foot"] = nil,
            ["dir"] = nil,
            ["len"] = nil,
            ["start"] = 0,
            ["a0"] = nil,
            ["a1"] = nil,
            ["beam"] = nil,
            ["lit"] = false,
            ["part"] = v96,
            ["foot"] = v96.Position - v97 * (v98 / 2),
            ["dir"] = v97,
            ["len"] = v98,
            ["a0"] = v100,
            ["a1"] = v101,
            ["beam"] = v102
        }
        table.insert(v108, v109)
    end
    v93.barStart = v_u_9.barStart(v95, v_u_14.Speed * v90)
    v93.pieces[3].start = v93.barStart
    if p82.rarity == v_u_14.Wink.Rarity then
        local v110 = v93.pieces[3]
        local _, _, v111 = v_u_28(v85)
        for _, v112 in { 0, v110.len } do
            local v113 = Instance.new("Attachment")
            v113.Name = "TierFx"
            v113.Parent = v85
            table.insert(v92, v113)
            v113.WorldPosition = v110.foot + v110.dir * v112
            local v114 = Instance.new("ParticleEmitter")
            v114.Name = "TierFx"
            v114.Parent = v113
            table.insert(v92, v114)
            v114.Texture = v_u_14.Texture
            v114.Color = ColorSequence.new(v91)
            v114.LightEmission = 1
            v114.LightInfluence = 0
            v114.Lifetime = NumberRange.new(v_u_14.Wink.Life)
            v114.Speed = NumberRange.new(0)
            v114.Rate = 0
            v114.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.5, v_u_14.Wink.Size * v90), NumberSequenceKeypoint.new(1, 0) })
            v114.ZOffset = v111 / 2 + v_u_14.Lift
            v114.LockedToPart = true
            v114.Enabled = false
            local v115 = v93.winks
            table.insert(v115, v114)
        end
    end
    return v93
end
local function v_u_129(p117, p118, p119) -- name: near
    -- upvalues: (copy) v_u_10, (copy) v_u_5, (copy) v_u_6, (copy) v_u_13
    local v120 = v_u_10.keepers[v_u_10.myId]
    local v121
    if v_u_10.role == "keeper" and (v120 and v120.pitch) then
        v121 = v120.pitch
    else
        v121 = nil
    end
    if not v121 then
        local v122
        if p118 == nil then
            v122 = false
        else
            v122 = (p117 - p118).Magnitude <= (p119 or v_u_13.Range)
        end
        return v122
    end
    local v123 = v_u_5.Pitches.Centres[v121]
    if not v123 then
        return false
    end
    local v124, v125 = v_u_6.sizeOf(v121)
    local v126 = p117.X - v123.X
    local v127
    if math.abs(v126) <= v125 / 2 + v_u_13.PitchMargin then
        local v128 = p117.Z - v123.Z
        v127 = math.abs(v128) <= v124 + v_u_13.PitchMargin
    else
        v127 = false
    end
    return v127
end
local function v_u_133(p130, p131) -- name: pitchGoal
    local v132 = workspace:FindFirstChild("Map")
    if v132 then
        v132 = v132:FindFirstChild("Pitches")
    end
    if v132 then
        v132 = v132:FindFirstChild((("Pitch%*"):format(p130)))
    end
    if v132 then
        v132 = v132:FindFirstChild((("Goal%*"):format(p131)))
    end
    return v132
end
local function v_u_148() -- name: wanted
    -- upvalues: (copy) v_u_10, (copy) v_u_13, (copy) v_u_14, (copy) v_u_5, (copy) v_u_133
    local v134 = workspace.CurrentCamera
    if v134 then
        v134 = v134.CFrame.Position
    end
    local v135 = {}
    for v136, v137 in v_u_10.keepers do
        if not v137.pitch or (not v137.seat or (v137.seat < 1 or v137.seat > 2)) then
            continue
        end
        v135[("%*:%*"):format(v137.pitch, v137.seat)] = v136
    end
    local v138 = {}
    for v139 = 1, #v_u_5.Pitches.Centres do
        local v140 = v_u_133(v139, 1)
        local v141 = v135[("%*:%*"):format(v139, 1)]
        if v140 and v134 then
            local v142
            if v140:IsA("Model") then
                v142 = v140:GetPivot().Position
            else
                v142 = nil
            end
            if not v142 or (v142 - v134).Magnitude <= v_u_13.Range + v_u_14.BarLength then
                v138[v140] = v141 or false
            end
        end
        local v143 = v_u_133(v139, 2)
        local v144 = v135[("%*:%*"):format(v139, 2)]
        if not v143 then
            continue
        end
        if not v134 then
            continue
        end
        local v145
        if v143:IsA("Model") then
            v145 = v143:GetPivot().Position
        else
            v145 = nil
        end
        if v145 and (v145 - v134).Magnitude > v_u_13.Range + v_u_14.BarLength then
            continue
        end
        v138[v143] = v144 or false
    end
    local v146 = workspace:FindFirstChild("LockerRoom")
    if v146 then
        v146 = v146:FindFirstChild("BigGoal") or v146:FindFirstChild("Goal")
    end
    if v146 then
        if not v134 then
            return v138
        end
        local v147
        if v146:IsA("Model") then
            v147 = v146:GetPivot().Position
        else
            v147 = nil
        end
        if v147 and (v147 - v134).Magnitude > v_u_13.Range + v_u_14.BarLength then
            return v138
        end
        v138[v146] = false
    end
    return v138
end
local function v_u_164() -- name: scan
    -- upvalues: (copy) v_u_148, (copy) v_u_15, (copy) v_u_8, (copy) v_u_7, (copy) v_u_29, (copy) v_u_14, (copy) v_u_116
    local v149 = v_u_148()
    for v150 in v_u_15 do
        if v149[v150] ~= nil and v150.Parent then
            continue
        end
        local v151 = v_u_15[v150]
        if not v151 then
            continue
        end
        for _, v152 in v151.made do
            v152:Destroy()
        end
        v_u_15[v150] = nil
    end
    for v153, v154 in v149 do
        local v155 = v_u_8.skinOf(v153) or ""
        local v156 = ("%*/%*"):format(v155, v153:GetAttribute("SkinRoll") or "")
        local v157 = v_u_15[v153]
        if v157 then
            local v158 = false
            for _, v159 in v157.frame do
                if v159.Parent and v159.Transparency < 1 then
                    continue
                end
                v158 = true
            end
            if v158 or v157.key ~= v156 then
                local v160 = v_u_15[v153]
                if v160 then
                    for _, v161 in v160.made do
                        v161:Destroy()
                    end
                    v_u_15[v153] = nil
                end
                v157 = nil
            end
        end
        if not (v157 or v153:GetAttribute(v_u_8.LIT)) then
            local v162 = v_u_7.item(v155)
            local v163
            if v162 then
                if v162.kind == "goal" then
                    if v_u_29.On then
                        v163 = v_u_29.Rarities[v162.rarity] and 0 or nil
                    else
                        v163 = v_u_14.Period[v162.rarity]
                    end
                else
                    v163 = false
                end
            else
                v163 = v162
            end
            if v162 and v163 then
                v157 = v_u_116(v153, v156, v162, v163)
                v_u_15[v153] = v157
            end
        end
        if not v157 then
            continue
        end
        v157.defender = v154 or nil
    end
end
local function v_u_167(p165) -- name: incoming
    -- upvalues: (copy) v_u_10
    for _, v166 in v_u_10.balls do
        if v166.target ~= p165 or v166.phase ~= "windup" and v166.phase ~= "flight" then
            continue
        end
        return true
    end
    return false
end
local function v_u_175(p168, p169) -- name: shows
    -- upvalues: (copy) v_u_8, (copy) v_u_129, (copy) v_u_29, (copy) v_u_11, (copy) v_u_10, (copy) v_u_167
    if not p168.goal.Parent or p168.goal:GetAttribute(v_u_8.LIT) then
        return false
    end
    local v170 = v_u_129
    local v171 = p168.centre
    local v172
    if #p168.blade > 0 then
        v172 = v_u_29.Range
    else
        v172 = nil
    end
    if not v170(v171, p169, v172) then
        return false
    end
    local v173 = p168.defender
    if v173 then
        local v174 = v_u_11.ownGoalShown or v_u_11.lineupOn
        if v_u_10.isMine(v173) and not v174 or v_u_167(v173) then
            return false
        end
    end
    return true
end
local function v_u_181(p176, p177) -- name: hide
    for _, v178 in p176.blade do
        v178.Enabled = false
        if not p177 then
            continue
        end
        v178:Clear()
    end
    for _, v179 in p176.pieces do
        if not v179.lit then
            continue
        end
        v179.beam.Enabled = false
        v179.lit = false
    end
    for _, v180 in p176.winks do
        v180:Clear()
    end
end
local function v_u_196() -- name: step
    -- upvalues: (copy) v_u_15, (copy) v_u_175, (copy) v_u_181, (copy) v_u_10, (copy) v_u_14, (copy) v_u_9
    local v182 = os.clock()
    local v183 = workspace.CurrentCamera
    if v183 then
        v183 = v183.CFrame.Position
    end
    for _, v184 in v_u_15 do
        if v_u_175(v184, v183) then
            if not v184.on then
                v184.on = true
                v184.t0 = v182
                v184.lastTr = 0
                for _, v185 in v184.blade do
                    v185.Enabled = true
                end
            end
            if #v184.blade > 0 then
                continue
            end
            local v186 = (v182 - v184.t0) % v184.period
            local v187 = v_u_14.Speed * v184.k
            local v188 = v_u_14.Length * v184.k
            for _, v189 in v184.pieces do
                local v190, v191 = v_u_9.dash(v186, v189.start, v187, v188, v189.len)
                if v190 and v191 then
                    v189.a0.WorldPosition = v189.foot + v189.dir * v190
                    v189.a1.WorldPosition = v189.foot + v189.dir * v191
                    if v189.lit then
                        continue
                    end
                    v189.beam.Enabled = true
                    v189.lit = true
                else
                    if not v189.lit then
                        continue
                    end
                    v189.beam.Enabled = false
                    v189.lit = false
                end
            end
            local v192 = v184.barStart - v_u_14.Wink.Lead
            if #v184.winks > 0 and (v184.lastTr < v192 and v192 <= v186) then
                for _, v193 in v184.winks do
                    v193:Emit(1)
                end
            end
            v184.lastTr = v186 < v184.lastTr and 0 or v186
        else
            if not v184.on then
                continue
            end
            local v194 = v_u_181
            local v195
            if v184.defender == nil then
                v195 = false
            else
                v195 = v_u_10.isMine(v184.defender)
            end
            v194(v184, v195)
            v184.on = false
        end
    end
end
local v_u_197 = v_u_13.Gloves
local v_u_198 = { "Left", "Right" }
local v_u_199 = {}
local v_u_200 = {}
local function v_u_207(p201) -- name: nums
    local v202 = {}
    for _, v203 in p201 do
        local v204 = NumberSequenceKeypoint.new
        local v205 = v203[1]
        local v206 = v203[2]
        table.insert(v202, v204(v205, v206))
    end
    return NumberSequence.new(v202)
end
local function v_u_218(p208, p209, p210, p211) -- name: auraAs
    -- upvalues: (copy) v_u_197, (copy) v_u_207
    local v212 = v_u_197.Aura
    p208.Texture = v212.Texture
    p208.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
    p208.FlipbookMode = Enum.ParticleFlipbookMode.Loop
    p208.FlipbookFramerate = NumberRange.new(v212.Flipbook)
    p208.FlipbookStartRandom = true
    local v213 = p209.aura
    p208.Color = ColorSequence.new(v213[1], v213[2] or v213[1])
    p208.LightEmission = v212.LightEmission
    p208.Rate = v212.Rate * (not p211 and 1 or v_u_197.OwnDim.Rate)
    p208.Lifetime = NumberRange.new(v212.Life[1], v212.Life[2])
    p208.Speed = NumberRange.new(v212.Speed[1] * p210, v212.Speed[2] * p210)
    p208.SpreadAngle = Vector2.new(180, 180)
    local v214 = v212.Rise * p210
    p208.Acceleration = Vector3.new(0, v214, 0)
    p208.Drag = v212.Drag
    p208.Rotation = NumberRange.new(-v212.Rotation, v212.Rotation)
    local v215 = {}
    for _, v216 in v212.Size do
        local v217 = { v216[1], v216[2] * p210 }
        table.insert(v215, v217)
    end
    p208.Size = v_u_207(v215)
    p208.Transparency = v_u_207(v212.Transparency)
    p208.Brightness = not p211 and 1 or v_u_197.OwnDim.Brightness
end
local function v_u_229(p219, p220, p221) -- name: flareAs
    -- upvalues: (copy) v_u_197, (copy) v_u_207
    local v222 = v_u_197.Aura
    local v223 = v_u_197.Burst
    p219.Texture = v222.Texture
    p219.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
    p219.FlipbookMode = Enum.ParticleFlipbookMode.Loop
    p219.FlipbookFramerate = NumberRange.new(v222.Flipbook)
    p219.FlipbookStartRandom = true
    local v224 = p220.aura
    p219.Color = ColorSequence.new(v224[1], v224[2] or v224[1])
    p219.LightEmission = v222.LightEmission
    p219.Rate = 0
    p219.Lifetime = NumberRange.new(v223.Life[1], v223.Life[2])
    p219.Speed = NumberRange.new(v223.Speed[1] * p221, v223.Speed[2] * p221)
    p219.SpreadAngle = Vector2.new(v223.Spread, v223.Spread)
    local v225 = v223.Rise * p221
    p219.Acceleration = Vector3.new(0, v225, 0)
    p219.Drag = v223.Drag
    p219.Rotation = NumberRange.new(-v222.Rotation, v222.Rotation)
    local v226 = {}
    for _, v227 in v223.Size do
        local v228 = { v227[1], v227[2] * p221 }
        table.insert(v226, v228)
    end
    p219.Size = v_u_207(v226)
    p219.Transparency = v_u_207(v223.Transparency)
end
local function v_u_251(p_u_230) -- name: dress
    -- upvalues: (copy) v_u_199, (copy) v_u_7, (copy) v_u_9, (copy) v_u_197, (copy) v_u_198, (copy) v_u_218, (copy) v_u_229
    local v231 = p_u_230.Parent
    if v_u_199[p_u_230] then
        return true
    end
    if not v231 then
        return false
    end
    local v232 = v_u_7.item((v231:GetAttribute("Gloves")))
    if not v232 or v232.kind ~= "glove" then
        return false
    end
    local v233 = v_u_9.gloveLook(v_u_197, v232.id, v232.rarity)
    if not v233 then
        return true
    end
    local v234 = {}
    for _, v235 in v_u_198 do
        local v236 = p_u_230:FindFirstChild((("GloveBody%*"):format(v235)))
        if not (v236 and v236:IsA("BasePart")) then
            return false
        end
        table.insert(v234, v236)
    end
    local v237 = 0
    for _, v238 in v234 do
        local v239 = v238.Size.X
        local v240 = v238.Size.Y
        local v241 = v238.Size.Z
        v237 = math.max(v237, v239, v240, v241)
    end
    local v242 = {}
    local v243 = {}
    for _, v244 in v234 do
        local v245 = Instance.new("ParticleEmitter")
        v245.Name = "TierFx"
        v245.Parent = v244
        table.insert(v242, v245)
        v245.LightInfluence = 0
        v245.Enabled = false
        v_u_218(v245, v233, v237, false)
        table.insert(v243, v245)
    end
    local v246 = {}
    local v247 = {}
    for _, v248 in v234 do
        local v249 = Instance.new("Attachment")
        v249.Name = "TierFx"
        v249.Parent = v248
        table.insert(v242, v249)
        local v250 = Instance.new("ParticleEmitter")
        v250.Name = "TierFx"
        v250.Parent = v249
        table.insert(v242, v250)
        v250.LightInfluence = 0
        v250.Enabled = false
        v_u_229(v250, v233, v237)
        table.insert(v246, v249)
        table.insert(v247, v250)
    end
    v_u_199[p_u_230] = {
        ["folder"] = nil,
        ["model"] = nil,
        ["bodies"] = nil,
        ["auras"] = nil,
        ["look"] = nil,
        ["dim"] = false,
        ["burstAt"] = nil,
        ["flares"] = nil,
        ["size"] = nil,
        ["on"] = false,
        ["folder"] = p_u_230,
        ["model"] = v231,
        ["bodies"] = v234,
        ["auras"] = v243,
        ["look"] = v233,
        ["burstAt"] = v246,
        ["flares"] = v247,
        ["size"] = v237
    }
    p_u_230.AncestryChanged:Connect(function()
        -- upvalues: (copy) p_u_230, (ref) v_u_199
        if not p_u_230:IsDescendantOf(workspace) then
            v_u_199[p_u_230] = nil
        end
    end)
    return true
end
local function v_u_255() -- name: watchGloves
    -- upvalues: (copy) v_u_200
    local function v253(p252) -- name: maybe
        -- upvalues: (ref) v_u_200
        if p252.Name == "Gloves" and p252:IsA("Folder") then
            v_u_200[p252] = true
        end
    end
    workspace.DescendantAdded:Connect(v253)
    for _, v254 in workspace:GetDescendants() do
        if v254.Name ~= "Gloves" or not v254:IsA("Folder") then
            continue
        end
        v_u_200[v254] = true
    end
end
local function v_u_268() -- name: handsStep
    -- upvalues: (copy) v_u_200, (copy) v_u_251, (copy) v_u_199, (copy) v_u_1, (copy) v_u_10, (copy) v_u_129, (copy) v_u_197, (copy) v_u_218
    for v256 in v_u_200 do
        if v256:IsDescendantOf(workspace) and not v_u_251(v256) then
            continue
        end
        v_u_200[v256] = nil
    end
    local v257 = workspace.CurrentCamera
    if v257 then
        v257 = v257.CFrame.Position
    end
    for v258, v259 in v_u_199 do
        if v258.Parent then
            local v260 = v259.bodies[1]
            local v261
            if v260.LocalTransparencyModifier < 0.99 then
                v261 = v260.Transparency < 1
            else
                v261 = false
            end
            local v262 = v_u_1.LocalPlayer
            local v263
            if v_u_10.role == "keeper" and v262 ~= nil then
                v263 = v259.model == v262.Character
            else
                v263 = false
            end
            local v264 = v261 and v_u_129(v260.Position, v257)
            if v264 then
                local v265
                if v263 then
                    v265 = v_u_197.OwnInMatch == "off"
                else
                    v265 = v263
                end
                v264 = not v265
            end
            if v263 then
                v263 = v_u_197.OwnInMatch == "dim"
            end
            if v259.dim ~= v263 then
                v259.dim = v263
                for _, v266 in v259.auras do
                    v_u_218(v266, v259.look, v259.size, v263)
                end
            end
            if v264 == v259.on then
                continue
            end
            v259.on = v264
            for _, v267 in v259.auras do
                v267.Enabled = v264
            end
        else
            v_u_199[v258] = nil
        end
    end
end
local function v_u_279(p269) -- name: onCatch
    -- upvalues: (copy) v_u_197, (copy) v_u_199, (copy) v_u_1, (copy) v_u_10
    local v270 = v_u_197.Burst.Reach
    local v271 = nil
    for _, v272 in v_u_199 do
        local v273 = ((v272.bodies[1].Position + v272.bodies[2].Position) / 2 - p269).Magnitude
        if v273 >= v270 then
            continue
        end
        v271 = v272
        v270 = v273
    end
    if v271 then
        local v274 = v_u_1.LocalPlayer
        local v275
        if v_u_10.role == "keeper" and v274 ~= nil then
            v275 = v271.model == v274.Character
        else
            v275 = false
        end
        for v276, v277 in v271.flares do
            v271.burstAt[v276].WorldCFrame = CFrame.new(v271.bodies[v276].Position)
            v277.Brightness = not v275 and 1 or v_u_197.OwnDim.Brightness
            local v278
            if v275 then
                v278 = v_u_197.Burst.OwnCount
            else
                v278 = v_u_197.Burst.Count
            end
            v277:Emit(v278)
        end
    end
end
function v12.start() -- name: start
    -- upvalues: (copy) v_u_255, (copy) v_u_279, (copy) v_u_10, (copy) v_u_199, (copy) v_u_164, (copy) v_u_3, (copy) v_u_196, (copy) v_u_268
    v_u_255()
    require(script.Parent.CatchFx).onCatch(v_u_279)
    v_u_10.on("windup", function()
        -- upvalues: (ref) v_u_199
        for _, v280 in v_u_199 do
            for _, v281 in v280.flares do
                v281:Clear()
            end
        end
    end)
    task.spawn(function()
        -- upvalues: (ref) v_u_164
        while true do
            local v282 = v_u_164
            local v283, v284 = pcall(v282)
            if not v283 then
                warn("[TierFx]", v284)
            end
            task.wait(0.3)
        end
    end)
    v_u_3.RenderStepped:Connect(function()
        -- upvalues: (ref) v_u_196, (ref) v_u_268
        local v285 = v_u_196
        local v286, v287 = pcall(v285)
        if not v286 then
            warn("[TierFx]", v287)
        end
        local v288 = v_u_268
        local v289, v290 = pcall(v288)
        if not v289 then
            warn("[TierFx]", v290)
        end
    end)
end
return v12
