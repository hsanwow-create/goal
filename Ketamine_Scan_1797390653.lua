local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v3 = game:GetService("ReplicatedStorage")
local v4 = v3:WaitForChild("Shared")
local v_u_5 = require(v4.Config)
local v_u_6 = require(v4.Heat)
local v_u_7 = require(v4.BallPath)
local v_u_8 = require(v4.Arena)
local v_u_9 = require(v4.Shot)
local v_u_10 = require(v4.KeeperAnims)
local v_u_11 = require(v4.Reach)
local v_u_12 = require(v4.Shop)
local v_u_13 = require(v4.Looks)
local v_u_14 = require(v4.Dances)
local v_u_15 = require(v4.PitchWatch)
local v_u_16 = require(v4.Powers)
local v_u_17 = require(v4.Nameplate)
local v_u_18 = require(script.Parent.State)
local v_u_19 = require(script.Parent.Anim)
local v_u_20 = require(script.Parent.DancePlay)
local v_u_21 = require(script.Parent.Camera)
local v_u_22 = require(script.Parent.MissFx)
local v_u_23 = require(script.Parent.PowerFx)
local v_u_24 = require(script.Parent.PowerTakes)
local v_u_25 = require(script.Parent.UIKit)
local v_u_26 = require(script.Parent.StandIn)
local v_u_27 = require(script.Parent.MogLook)
local v_u_28 = v_u_5.Arena
local v_u_29 = v_u_5.StrikeFx
local v_u_30 = v_u_5.Shot.ShowLineAt ~= "release"
local v_u_31 = v_u_5.BigServer.QuietOthers == true
local v_u_32 = v_u_5.Ball
local v_u_33 = {}
local v_u_34 = {}
local v_u_35 = 0
local v_u_36 = {}
for v37 = 1, #v_u_5.Pitches.Centres do
    v_u_33[v37] = ("pitch%*"):format(v37)
end
local v_u_38 = Instance.new("Folder")
v_u_38.Name = "DuelFX"
v_u_38.Parent = workspace
v_u_34.aimInfo = nil
v_u_34.reticleOn = nil
v_u_34.reticlePoint = nil
v_u_34.shotState = nil
v_u_34.finishAt = nil
v_u_34.finishColour = nil
v_u_34.finishGround = nil
v_u_34.hidden = {}
v_u_34.lineupOn = false
v_u_34.ownGoalShown = false
v_u_34.blown = {}
local v_u_39 = v_u_5.Line
local v_u_40 = CFrame.new(0, -300, 0)
local function v_u_58() -- name: makeLine
    -- upvalues: (copy) v_u_39, (copy) v_u_40
    local v41 = Instance.new("Folder")
    v41.Name = "Trajectory"
    local v42, v43 = Color3.new(1, 1, 1)
    local v44 = Instance.new("Part")
    v44.Name = "TrajectoryHolder"
    v44.Anchored = true
    v44.CanCollide = false
    v44.CanQuery = false
    v44.CanTouch = false
    v44.CastShadow = false
    v44.Size = Vector3.new(0.2, 0.2, 0.2)
    v44.Color = v42
    v44.Material = v43 or Enum.Material.SmoothPlastic
    v44.TopSurface = Enum.SurfaceType.Smooth
    v44.BottomSurface = Enum.SurfaceType.Smooth
    v44.Transparency = 1
    v44.CFrame = CFrame.identity
    v44.Parent = v41
    local v45 = Instance.new("Attachment")
    v45.Parent = v44
    local v46 = Instance.new("Attachment")
    v46.Parent = v44
    local v47 = Instance.new("Beam")
    v47.Attachment0 = v45
    v47.Attachment1 = v46
    v47.Width0 = v_u_39.Width[1]
    v47.Width1 = v_u_39.Width[2]
    v47.FaceCamera = true
    v47.LightEmission = v_u_39.Emission
    v47.LightInfluence = 0
    v47.Segments = 16
    v47.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(v_u_39.FadeTo, v_u_39.Transparency), NumberSequenceKeypoint.new(1, v_u_39.Transparency) })
    v47.Parent = v44
    local v48 = {}
    local v49 = {}
    for v50 = 1, v_u_39.MaxTicks do
        local v51 = v_u_39.TickWidth
        local v52 = v_u_39.TickWidth
        local v53 = v_u_39.TickLength
        local v54 = Vector3.new(v51, v52, v53)
        local v55, v56 = Color3.new(1, 1, 1)
        local v57 = Instance.new("Part")
        v57.Name = "Tick"
        v57.Anchored = true
        v57.CanCollide = false
        v57.CanQuery = false
        v57.CanTouch = false
        v57.CastShadow = false
        v57.Size = v54
        v57.Color = v55
        v57.Material = v56 or Enum.Material.SmoothPlastic
        v57.TopSurface = Enum.SurfaceType.Smooth
        v57.BottomSurface = Enum.SurfaceType.Smooth
        v57.CFrame = v_u_40
        v57.Parent = v41
        v48[v50] = v57
        v49[v50] = false
    end
    return {
        ["group"] = nil,
        ["ticks"] = nil,
        ["lit"] = nil,
        ["a0"] = nil,
        ["a1"] = nil,
        ["rail"] = nil,
        ["colour"] = nil,
        ["on"] = false,
        ["group"] = v41,
        ["ticks"] = v48,
        ["lit"] = v49,
        ["a0"] = v45,
        ["a1"] = v46,
        ["rail"] = v47
    }
end
local v_u_59 = {}
local v_u_60 = {}
local function v_u_109(p61, p62, p63, p64, p65, p66, p67, p68) -- name: drawLineFx
    -- upvalues: (copy) v_u_38, (copy) v_u_32, (copy) v_u_39, (copy) v_u_59, (copy) v_u_60, (copy) v_u_40
    if p65 - p64 < 0.001 then
        if p61.on then
            p61.on = false
            p61.group.Parent = nil
        end
    else
        if not p61.on then
            p61.on = true
            p61.group.Parent = v_u_38
        end
        local v69 = Vector3.new(0, 1, 0) * (4 * v_u_32.KickArc) + (p68 or Vector3.new(0, 0, 0))
        local v70 = p62:Lerp(p63, p64) + v69 * (p64 * (1 - p64))
        local v71 = p62:Lerp(p63, p65) + v69 * (p65 * (1 - p65))
        local v72 = v70 + (p63 - p62 + v69 * (1 - p64 * 2)) * ((p65 - p64) / 2)
        local v73 = v70 + (v72 - v70) * 0.6666666666666666
        local v74 = v71 + (v72 - v71) * 0.6666666666666666
        local v75 = p61.a0
        local v76 = v73 - v70
        local v77 = v76.Magnitude <= 0.0001 and Vector3.new(1, 0, 0) or v76.Unit
        local v78 = Vector3.new(0, 1, 0) - v77 * v77:Dot(Vector3.new(0, 1, 0))
        local v79 = v78.Magnitude < 0.001 and Vector3.new(0, 0, 1) or v78
        v75.CFrame = CFrame.fromMatrix(v70, v77, v79.Unit)
        local v80 = p61.a1
        local v81 = v71 - v74
        local v82 = v81.Magnitude <= 0.0001 and Vector3.new(1, 0, 0) or v81.Unit
        local v83 = Vector3.new(0, 1, 0) - v82 * v82:Dot(Vector3.new(0, 1, 0))
        local v84 = v83.Magnitude < 0.001 and Vector3.new(0, 0, 1) or v83
        v80.CFrame = CFrame.fromMatrix(v71, v82, v84.Unit)
        p61.rail.CurveSize0 = (v73 - v70).Magnitude
        p61.rail.CurveSize1 = (v71 - v74).Magnitude
        if p61.colour ~= p66 then
            p61.colour = p66
            p61.rail.Color = ColorSequence.new(p66:Lerp(Color3.new(1, 1, 1), v_u_39.White))
            local v85 = p66:Lerp(Color3.new(1, 1, 1), v_u_39.TickWhite)
            for _, v86 in p61.ticks do
                v86.Color = v85
            end
        end
        local v87 = v_u_59
        local v88 = v_u_60
        table.clear(v87)
        table.clear(v88)
        local v89 = (p63 - p62).Magnitude
        local v90 = v89 * p64
        local v91 = v89 * p65
        local v92 = v90 + (v91 - v90) * v_u_39.TickFrom
        local v93 = v_u_39.TickLength + v_u_39.TickGap
        local v94 = p67 % v93
        local v95 = (v92 - v94) / v93
        local v96 = math.ceil(v95)
        for v97, v98 in p61.ticks do
            local v99 = (v96 + v97 - 1) * v93 + v94
            local v100 = v99 + v_u_39.TickLength
            local v101
            if v89 > 0.001 and v92 <= v99 then
                v101 = v100 <= v91
            else
                v101 = false
            end
            if v101 then
                local v102 = v99 / v89
                local v103 = p62:Lerp(p63, v102) + v69 * (v102 * (1 - v102))
                local v104 = v100 / v89
                local v105 = p62:Lerp(p63, v104) + v69 * (v104 * (1 - v104))
                table.insert(v87, v98)
                local v106 = CFrame.lookAt
                local v107 = (v103 + v105) / 2
                table.insert(v88, v106(v107, v105))
            elseif p61.lit[v97] then
                table.insert(v87, v98)
                local v108 = v_u_40
                table.insert(v88, v108)
            end
            p61.lit[v97] = v101
        end
        if #v87 > 0 then
            workspace:BulkMoveTo(v87, v88, Enum.BulkMoveMode.FireCFrameChanged)
        end
    end
end
local v_u_110 = Color3.fromRGB(255, 90, 90)
local v_u_111 = Color3.new(1, 1, 1)
local v_u_112 = v_u_5.Shot.HoldClockDisc
local v_u_113 = v_u_5.Shot.HoldClockSize
local v_u_114 = {}
local v_u_115 = {}
local v_u_116 = v3:WaitForChild("Assets"):WaitForChild("Ball")
local v_u_117 = v_u_5.BallTrail
local function v_u_146(p118, p119) -- name: gapSequence
    -- upvalues: (copy) v_u_117
    local v_u_120 = {
        { 0, 0 }
    }
    for _, v121 in p119 do
        table.insert(v_u_120, v121)
    end
    local function v129(p122) -- name: at
        -- upvalues: (copy) v_u_120
        for v123 = 2, #v_u_120 do
            if p122 > v_u_120[v123][1] then
                continue
            end
            local v124 = v_u_120[v123 - 1][1]
            local v125 = v_u_120[v123 - 1][2]
            local v126 = v_u_120[v123][1]
            local v127 = (v_u_120[v123][2] - v125) * (p122 - v124)
            local v128 = v126 - v124
            return v125 + v127 / math.max(v128, 1e-6)
        end
        return v_u_120[#v_u_120][2]
    end
    local v130 = math.clamp(p118, 0, 0.4)
    local v131 = v130 * (1 + v_u_117.GapRamp)
    local v132 = math.min(v131, 0.6)
    local v133 = { NumberSequenceKeypoint.new(0, 1) }
    if v130 > 0.001 then
        local v134 = NumberSequenceKeypoint.new
        table.insert(v133, v134(v130, 1))
        local v135 = NumberSequenceKeypoint.new
        local v136 = v130 + 0.001
        local v137 = math.max(v132, v136)
        local v138 = v129(v132)
        table.insert(v133, v135(v137, v138))
    end
    local v139 = v133[#v133].Time
    for _, v140 in p119 do
        if v140[1] <= v139 + 0.001 or v140[1] >= 1 then
            continue
        end
        local v141 = NumberSequenceKeypoint.new
        local v142 = v140[1]
        local v143 = v140[2]
        table.insert(v133, v141(v142, v143))
        v139 = v140[1]
    end
    local v144 = NumberSequenceKeypoint.new
    local v145 = v129(1)
    table.insert(v133, v144(1, v145))
    return NumberSequence.new(v133)
end
local function v_u_153(p147) -- name: trailRamp
    local v148 = {}
    for _, v149 in p147 do
        local v150 = ColorSequenceKeypoint.new
        local v151 = v149[1]
        local v152 = v149[2]
        table.insert(v148, v150(v151, v152))
    end
    return ColorSequence.new(v148)
end
local function v_u_160(p154) -- name: taperSequence
    -- upvalues: (copy) v_u_117
    local v155 = {}
    for _, v156 in v_u_117.WidthScale do
        local v157 = NumberSequenceKeypoint.new
        local v158 = v156[1]
        local v159 = v156[2] * p154
        table.insert(v155, v157(v158, v159))
    end
    return NumberSequence.new(v155)
end
local function v_u_196(p161, p162) -- name: setTrails
    -- upvalues: (copy) v_u_117, (copy) v_u_160, (copy) v_u_146, (copy) v_u_6, (copy) v_u_29
    local v163 = p162.plan
    local v164 = v163.lead
    local v165
    if v164 then
        v165 = v164.from
    else
        v165 = v163.from
    end
    local v166
    if v164 then
        v166 = v163.t0 + v163.flight - v164.t0
    else
        v166 = v163.flight
    end
    local v167 = (v163.to - v165).Magnitude / math.max(v166, 0.05)
    if p161.trailPower then
        local v168 = v_u_117.Power
        local v169 = v168.Life
        p161.trail.Lifetime = v169
        p161.trail.LightEmission = v168.Fire.Emission
        local v170 = p161.trail
        local v171 = v168.Fire.Image
        v170.Texture = "rbxassetid://" .. tostring(v171)
        p161.trail.WidthScale = v_u_160(1)
        local v172 = p161.trail
        local v173 = v_u_146
        local v174 = v168.Gap
        local v175 = v167 * v169
        v172.Transparency = v173(v174 / math.max(v175, 0.001), v168.Fire.Transparency)
        p161.mid.Lifetime = v169 * v168.Blade.LifeScale
        p161.mid.WidthScale = v_u_160(1)
        local v176 = p161.mid
        local v177 = v_u_146
        local v178 = v168.Gap
        local v179 = v167 * p161.mid.Lifetime
        v176.Transparency = v177(v178 / math.max(v179, 0.001), v_u_117.Core.Transparency)
        p161.core.Lifetime = v169 * v168.Core.LifeScale
        p161.core.WidthScale = v_u_160(v168.Core.Width / v_u_117.Core.Width)
        local v180 = p161.core
        local v181 = v_u_146
        local v182 = v168.Gap
        local v183 = v167 * p161.core.Lifetime
        v180.Transparency = v181(v182 / math.max(v183, 0.001), v_u_117.Core.Transparency)
    else
        local v184 = 0.5 * (p162.power or 1) + 0.25 * (v_u_6.tier(p162.heat) - 1)
        local v185 = v_u_29.Trail[1] + (v_u_29.Trail[2] - v_u_29.Trail[1]) * v184
        p161.trail.Lifetime = v185 * v_u_117.Blade.LifeScale
        p161.trail.LightEmission = v_u_117.Blade.Emission
        local v186 = p161.trail
        local v187 = v_u_117.Blade.Image
        v186.Texture = "rbxassetid://" .. tostring(v187)
        p161.trail.WidthScale = v_u_160(v_u_117.Blade.Width / v_u_117.Power.Fire.Width)
        local v188 = p161.trail
        local v189 = v_u_146
        local v190 = v_u_117.Gap
        local v191 = v167 * p161.trail.Lifetime
        v188.Transparency = v189(v190 / math.max(v191, 0.001), v_u_117.Blade.Transparency)
        p161.core.Lifetime = v185 * v_u_117.Core.LifeScale
        p161.core.WidthScale = v_u_160(1)
        local v192 = p161.core
        local v193 = v_u_146
        local v194 = v_u_117.Gap
        local v195 = v167 * p161.core.Lifetime
        v192.Transparency = v193(v194 / math.max(v195, 0.001), v_u_117.Core.Transparency)
    end
end
local function v_u_224() -- name: makeBallFx
    -- upvalues: (copy) v_u_116, (copy) v_u_117, (copy) v_u_5, (copy) v_u_25, (copy) v_u_112, (copy) v_u_113, (copy) v_u_111, (copy) v_u_58
    local v197 = v_u_116:Clone()
    local v_u_198 = v197.PrimaryPart
    local v_u_199 = {}
    local function v212(p200, p201, p202, p203) -- name: ribbon
        -- upvalues: (copy) v_u_198, (copy) v_u_199
        local v204 = Instance.new("Attachment")
        v204.Position = Vector3.new(0, p200, 0)
        v204.Parent = v_u_198
        local v205 = Instance.new("Attachment")
        local v206 = -p200
        v205.Position = Vector3.new(0, v206, 0)
        v205.Parent = v_u_198
        local v207 = v_u_199
        local v208 = {
            ["a"] = v204,
            ["up"] = v204.Position
        }
        table.insert(v207, v208)
        local v209 = v_u_199
        local v210 = {
            ["a"] = v205,
            ["up"] = v205.Position
        }
        table.insert(v209, v210)
        local v211 = Instance.new("Trail")
        v211.Attachment0 = v204
        v211.Attachment1 = v205
        v211.Lifetime = 0.18
        v211.LightEmission = p202
        v211.FaceCamera = true
        v211.Transparency = p201
        v211.Texture = "rbxassetid://" .. tostring(p203)
        v211.TextureMode = Enum.TextureMode.Stretch
        v211.Enabled = false
        v211.Parent = v_u_198
        return v211
    end
    local v213 = v212(v_u_117.Power.Fire.Width / 2, NumberSequence.new(0, 1), v_u_117.Blade.Emission, v_u_117.Blade.Image)
    local v214 = v212(v_u_117.Core.Width / 2, NumberSequence.new(0, 1), v_u_117.Core.Emission, v_u_117.Core.Image)
    v214.Color = ColorSequence.new(Color3.new(1, 1, 1))
    local v215 = v212(v_u_117.Power.Blade.Width / 2, NumberSequence.new(0, 1), v_u_117.Power.Blade.Emission, v_u_117.Blade.Image)
    v215.Color = ColorSequence.new(v_u_117.Power.Blade.Colour)
    local v216 = Instance.new("BillboardGui")
    v216.Size = UDim2.fromOffset(60, 46)
    v216.StudsOffset = v_u_5.Shot.HoldClockOther
    v216.AlwaysOnTop = true
    v216.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    v216.ClipsDescendants = false
    v216.Enabled = false
    v216.Parent = v_u_198
    local v217 = v_u_25.box(v216, UDim2.fromOffset(v_u_112, v_u_112), UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5))
    v_u_25.glassSkin(v217, "button")
    local v218 = v_u_25.text(v217, "", v_u_113, {
        ["font"] = v_u_25.BODY,
        ["colour"] = v_u_111
    })
    v218.Size = UDim2.fromScale(1, 1)
    local v219 = v_u_58()
    local v220, v221 = Color3.new(1, 1, 1)
    local v222 = Instance.new("Part")
    v222.Name = "TargetRing"
    v222.Anchored = true
    v222.CanCollide = false
    v222.CanQuery = false
    v222.CanTouch = false
    v222.CastShadow = false
    v222.Size = Vector3.new(0.2, 0.2, 0.2)
    v222.Color = v220
    v222.Material = v221 or Enum.Material.SmoothPlastic
    v222.TopSurface = Enum.SurfaceType.Smooth
    v222.BottomSurface = Enum.SurfaceType.Smooth
    v222.Transparency = 1
    local v223 = Instance.new("CylinderHandleAdornment")
    v223.Adornee = v222
    v223.Height = 0.06
    v223.Transparency = 0.1
    v223.Parent = v222
    return {
        ["model"] = nil,
        ["ball"] = nil,
        ["trail"] = nil,
        ["core"] = nil,
        ["mid"] = nil,
        ["clockGui"] = nil,
        ["clockText"] = nil,
        ["line"] = nil,
        ["volleyLine"] = nil,
        ["volleyFlow"] = 0,
        ["plate"] = nil,
        ["target"] = nil,
        ["flow"] = 0,
        ["trailAtts"] = nil,
        ["model"] = v197,
        ["ball"] = v_u_198,
        ["trail"] = v213,
        ["core"] = v214,
        ["mid"] = v215,
        ["clockGui"] = v216,
        ["clockText"] = v218,
        ["line"] = v219,
        ["volleyLine"] = v_u_58(),
        ["plate"] = v222,
        ["target"] = v223,
        ["trailAtts"] = v_u_199
    }
end
local function v_u_230(p225) -- name: park
    -- upvalues: (copy) v_u_115, (copy) v_u_22, (copy) v_u_24, (copy) v_u_114
    local v226 = v_u_115[p225]
    if v226 then
        v_u_115[p225] = nil
        v_u_22.forget(p225)
        v_u_24.ballGone(v226.model)
        v226.model.Parent = nil
        local v227 = v226.line
        if v227.on then
            v227.on = false
            v227.group.Parent = nil
        end
        local v228 = v226.volleyLine
        if v228.on then
            v228.on = false
            v228.group.Parent = nil
        end
        v226.plate.Parent = nil
        v226.clockGui.Enabled = false
        v226.trail.Enabled = false
        v226.core.Enabled = false
        v226.mid.Enabled = false
        v226.trailKick = nil
        v226.trailPower = nil
        local v229 = v_u_114
        table.insert(v229, v226)
    end
end
local v231, v232 = Color3.new(1, 1, 1)
local v_u_233 = Instance.new("Part")
v_u_233.Name = "AimRing"
v_u_233.Anchored = true
v_u_233.CanCollide = false
v_u_233.CanQuery = false
v_u_233.CanTouch = false
v_u_233.CastShadow = false
v_u_233.Size = Vector3.new(0.2, 0.2, 0.2)
v_u_233.Color = v231
v_u_233.Material = v232 or Enum.Material.SmoothPlastic
v_u_233.TopSurface = Enum.SurfaceType.Smooth
v_u_233.BottomSurface = Enum.SurfaceType.Smooth
v_u_233.Transparency = 1
v_u_233.Parent = v_u_38
local v_u_234 = Instance.new("CylinderHandleAdornment")
v_u_234.Adornee = v_u_233
v_u_234.Radius = 0.95
v_u_234.InnerRadius = 0.72
v_u_234.Height = 0.04
v_u_234.AlwaysOnTop = true
v_u_234.ZIndex = 1
v_u_234.Visible = false
v_u_234.Parent = v_u_233
local v_u_235 = Instance.new("Attachment")
v_u_235.Name = "HussReticleAnchor"
v_u_235.Parent = workspace.Terrain
local v_u_236 = Instance.new("BillboardGui")
v_u_236.Name = "HussReticle"
v_u_236.Adornee = v_u_235
v_u_236.AlwaysOnTop = true
v_u_236.LightInfluence = 0
v_u_236.Size = UDim2.fromOffset(240, 240)
v_u_236.ClipsDescendants = false
v_u_236.ResetOnSpawn = false
v_u_236.Enabled = false
local v_u_237 = Instance.new("Frame")
v_u_237.Size = UDim2.fromOffset(0, 0)
v_u_237.Position = UDim2.fromScale(0.5, 0.5)
v_u_237.BackgroundTransparency = 1
v_u_237.Active = false
v_u_237.Parent = v_u_236
local v238 = Color3.new(0, 0, 0)
local function v246(p239, p240, p241) -- name: circle
    -- upvalues: (copy) v_u_237
    local v242 = Instance.new("Frame")
    v242.AnchorPoint = Vector2.new(0.5, 0.5)
    v242.BackgroundTransparency = 1
    v242.Active = false
    v242.ZIndex = p239
    local v243 = Instance.new("UICorner")
    v243.CornerRadius = UDim.new(0.5, 0)
    v243.Parent = v242
    local v244 = Instance.new("UIStroke")
    v244.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    v244.Color = p240
    v244.Transparency = p241
    v244.Parent = v242
    local v245 = Instance.new("UIGradient")
    v245.Parent = v244
    v242.Parent = v_u_237
    return v242, v244, v245
end
local v_u_247, v_u_248, v_u_249 = v246(1, v238, 0.55)
local v_u_250, v_u_251, v_u_252 = v246(2, Color3.new(1, 1, 1), 0)
local v_u_253, v_u_254, v_u_255 = v246(3, v238, 0.55)
local v_u_256, v_u_257, v_u_258 = v246(4, Color3.new(1, 1, 1), 0)
v_u_255.Rotation = 90
v_u_258.Rotation = 90
local v_u_259 = Instance.new("Frame")
v_u_259.AnchorPoint = Vector2.new(0.5, 0.5)
v_u_259.BackgroundColor3 = Color3.new(1, 1, 1)
v_u_259.BorderSizePixel = 0
v_u_259.ZIndex = 5
v_u_259.Active = false
local v260 = Instance.new("UICorner")
v260.CornerRadius = UDim.new(0.5, 0)
v260.Parent = v_u_259
local v_u_261 = Instance.new("UIStroke")
v_u_261.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
v_u_261.Color = v238
v_u_261.Thickness = 1.3
v_u_261.Parent = v_u_259
v_u_259.Parent = v_u_237
v_u_236.Parent = v_u_1.LocalPlayer:WaitForChild("PlayerGui")
local v_u_262 = {
    ["close"] = 0,
    ["spread"] = 1,
    ["spreadV"] = 0,
    ["dx"] = 0,
    ["dy"] = 0,
    ["pulseAt"] = (-1 / 0),
    ["pulsePow"] = 1,
    ["wasClosed"] = false
}
local v_u_263 = NumberSequence.new(0)
local v_u_264 = {}
local function v_u_284(p265, p266) -- name: bracketCut
    -- upvalues: (copy) v_u_264, (copy) v_u_263
    local v267 = v_u_264[p265]
    local v268, v269, v270, v271, v272, v273, v274, v275, v276, v277, v278, v279, v280, v281, v282
    if v267 then
        local v283 = v267 - p266
        if math.abs(v283) < 0.0001 then
            v268 = true
            if v268 then
                return
            else
                v269 = math.rad(p266)
                v270 = math.cos(v269)
                if v270 < 0.01 then
                    p265.Transparency = v_u_263
                else
                    v271 = 0.5 - v270 * 0.5
                    v272 = v270 * 0.5 + 0.5
                    v273 = NumberSequence.new
                    v274 = {}
                    v275 = NumberSequenceKeypoint.new(0, 0)
                    v276 = NumberSequenceKeypoint.new
                    v277 = v271 - 0.002
                    v278 = v276(math.max(v277, 0.002), 0)
                    v279 = NumberSequenceKeypoint.new(v271, 1)
                    v280 = NumberSequenceKeypoint.new(v272, 1)
                    v281 = NumberSequenceKeypoint.new
                    v282 = v272 + 0.002
                    __set_list(v274, 1, {v275, v278, v279, v280, v281(math.min(v282, 0.998), 0), NumberSequenceKeypoint.new(1, 0)})
                    p265.Transparency = v273(v274)
                end
            end
        else
            v_u_264[p265] = p266
            v268 = false
            if v268 then
                return
            else
                v269 = math.rad(p266)
                v270 = math.cos(v269)
                if v270 < 0.01 then
                    p265.Transparency = v_u_263
                else
                    v271 = 0.5 - v270 * 0.5
                    v272 = v270 * 0.5 + 0.5
                    v273 = NumberSequence.new
                    v274 = {}
                    v275 = NumberSequenceKeypoint.new(0, 0)
                    v276 = NumberSequenceKeypoint.new
                    v277 = v271 - 0.002
                    v278 = v276(math.max(v277, 0.002), 0)
                    v279 = NumberSequenceKeypoint.new(v271, 1)
                    v280 = NumberSequenceKeypoint.new(v272, 1)
                    v281 = NumberSequenceKeypoint.new
                    v282 = v272 + 0.002
                    __set_list(v274, 1, {v275, v278, v279, v280, v281(math.min(v282, 0.998), 0), NumberSequenceKeypoint.new(1, 0)})
                    p265.Transparency = v273(v274)
                end
            end
        end
    else
        v_u_264[p265] = p266
        v268 = false
        if v268 then
            return
        else
            v269 = math.rad(p266)
            v270 = math.cos(v269)
            if v270 < 0.01 then
                p265.Transparency = v_u_263
            else
                v271 = 0.5 - v270 * 0.5
                v272 = v270 * 0.5 + 0.5
                v273 = NumberSequence.new
                v274 = {}
                v275 = NumberSequenceKeypoint.new(0, 0)
                v276 = NumberSequenceKeypoint.new
                v277 = v271 - 0.002
                v278 = v276(math.max(v277, 0.002), 0)
                v279 = NumberSequenceKeypoint.new(v271, 1)
                v280 = NumberSequenceKeypoint.new(v272, 1)
                v281 = NumberSequenceKeypoint.new
                v282 = v272 + 0.002
                __set_list(v274, 1, {v275, v278, v279, v280, v281(math.min(v282, 0.998), 0), NumberSequenceKeypoint.new(1, 0)})
                p265.Transparency = v273(v274)
            end
        end
    end
end
local function v_u_294(p285, p286) -- name: powerCut
    -- upvalues: (copy) v_u_264, (copy) v_u_263
    local v287 = v_u_264[p285]
    local v288, v289, v290, v291, v292
    if v287 then
        local v293 = v287 - p286
        if math.abs(v293) < 0.0001 then
            v288 = true
            if v288 then
                return
            elseif p286 >= 0.999 then
                p285.Transparency = v_u_263
            else
                v289 = p286 * 180
                v290 = math.rad(v289)
                v291 = 0.5 - math.cos(v290) * 0.5
                v292 = math.clamp(v291, 0.004, 0.994)
                p285.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(v292, 1),
                    NumberSequenceKeypoint.new(v292 + 0.002, 0),
                    NumberSequenceKeypoint.new(1, 0)
                })
            end
        else
            v_u_264[p285] = p286
            v288 = false
            if v288 then
                return
            elseif p286 >= 0.999 then
                p285.Transparency = v_u_263
            else
                v289 = p286 * 180
                v290 = math.rad(v289)
                v291 = 0.5 - math.cos(v290) * 0.5
                v292 = math.clamp(v291, 0.004, 0.994)
                p285.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(v292, 1),
                    NumberSequenceKeypoint.new(v292 + 0.002, 0),
                    NumberSequenceKeypoint.new(1, 0)
                })
            end
        end
    else
        v_u_264[p285] = p286
        v288 = false
        if v288 then
            return
        elseif p286 >= 0.999 then
            p285.Transparency = v_u_263
        else
            v289 = p286 * 180
            v290 = math.rad(v289)
            v291 = 0.5 - math.cos(v290) * 0.5
            v292 = math.clamp(v291, 0.004, 0.994)
            p285.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(v292, 1),
                NumberSequenceKeypoint.new(v292 + 0.002, 0),
                NumberSequenceKeypoint.new(1, 0)
            })
        end
    end
end
local function v_u_366(p295, p296, p297, p298, p299) -- name: drawReticle
    -- upvalues: (copy) v_u_262, (copy) v_u_9, (copy) v_u_6, (copy) v_u_5, (copy) v_u_247, (copy) v_u_248, (copy) v_u_250, (copy) v_u_251, (copy) v_u_284, (copy) v_u_249, (copy) v_u_252, (copy) v_u_256, (copy) v_u_253, (copy) v_u_254, (copy) v_u_257, (copy) v_u_294, (copy) v_u_255, (copy) v_u_258, (copy) v_u_259, (copy) v_u_261, (copy) v_u_234
    local v300 = false
    local v301 = 0
    local v302 = Vector2.zero
    local v303 = false
    if p296 then
        local v304 = p296.kickAt
        if p296.cancelled or p296.fake and (v304 ~= nil and v304 <= p298) then
            v300 = false
        elseif p296.done or v304 ~= nil and p298 >= v304 then
            if v304 and (p296.seen and (p296.kicked or not p296.done)) and p298 < v304 + 0.35 then
                v300 = true
                v301 = p296.power
                v302 = p296.n
                if v_u_262.pulseAt < v304 - 0.001 then
                    local v305 = v_u_262
                    local v306 = v_u_262
                    local v307 = p296.power
                    v305.pulseAt = v304
                    v306.pulsePow = v307
                end
            elseif v304 and p298 < v304 + 0.35 or p296.kicked then
                v303 = true
            end
        else
            v301 = p296.power
            v302 = p296.n
            v300 = true
        end
    end
    if v_u_262.wasClosed and not v300 then
        local v308 = v_u_262
        v308.spreadV = v308.spreadV + 7
    end
    v_u_262.wasClosed = v300
    local v309 = v_u_262
    local v310 = v309.close
    local v311 = (v300 and 1 or 0) - v_u_262.close
    local v312 = -p299 / 0.035
    v309.close = v310 + v311 * (1 - math.exp(v312))
    local v313
    if p295 and not v303 then
        if v_u_9.scores(p295.ending) then
            v313 = p295.ending == "woodIn" and "wood" or "on"
        else
            v313 = (p295.ending == "post" or p295.ending == "bar") and "wood" or "off"
        end
    else
        v313 = "none"
    end
    local v314 = v313 == "on"
    local v315 = v313 == "wood"
    local v316 = p299
    local v317 = (v300 or not (v314 or v315)) and 1 or 0.8
    while p299 > 0 do
        local v318 = math.min(0.004, p299)
        local v319 = v_u_262
        v319.spreadV = v319.spreadV + (260 * (v317 - v_u_262.spread) - 13.544593017141562 * v_u_262.spreadV) * v318
        local v320 = v_u_262
        v320.spread = v320.spread + v_u_262.spreadV * v318
        p299 = p299 - v318
    end
    local v321 = -v316 / 0.03
    local v322 = 1 - math.exp(v321)
    local v323 = v_u_262
    v323.dx = v323.dx + (v302.X - v_u_262.dx) * v322
    local v324 = v_u_262
    v324.dy = v324.dy + (v302.Y - v_u_262.dy) * v322
    local v325 = p298 - v_u_262.pulseAt
    local v326 = 0.35 + 0.65 * v_u_262.pulsePow
    local v327
    if v325 >= 0 and v325 < 0.13333333333333333 then
        local v328 = 1 + 0.8 * v326
        local v329 = 1 - 0.4 * v326
        if v325 < 0.03333333333333333 then
            v327 = 1 + (v328 - 1) * v325 / 0.03333333333333333
        elseif v325 < 0.08333333333333333 then
            v327 = v328 + (v329 - v328) * (v325 - 0.03333333333333333) / 0.05
        else
            local v330 = (v325 - 0.08333333333333333) / 0.05
            v327 = v329 + (1 - v329) * (1 - (1 - v330) * (1 - v330))
        end
    else
        v327 = 1
    end
    local v331 = v327 - 1
    local v332 = math.max(v331, 0) / 0.8
    local v333 = v_u_262.dx * v_u_262.dx + v_u_262.dy * v_u_262.dy
    local v334 = math.sqrt(v333)
    local v335 = math.min(1, v334)
    local v336 = Color3.new(1, 1, 1)
    if v314 then
        v336 = v_u_6.colour(p297)
    elseif v315 then
        v336 = v_u_5.Colours.Woodwork
    end
    local v337
    if v_u_262.close > 0.5 then
        v337 = Color3.new(1, 1, 1)
    else
        v337 = v336
    end
    local v338 = v303 and 0.35 or ((v314 or (v315 or v_u_262.close > 0.5)) and 1 or 0.8)
    local v339 = workspace.CurrentCamera.ViewportSize.X * 0.016
    local v340 = math.clamp(v339, 12, 19) * v_u_262.spread * v327
    local v341 = (v332 * 0.6 + 1) * 2
    local v342 = (v332 * 0.4 + 1) * 4.4
    local v343 = 24 + 66 * v_u_262.close
    local v344 = v_u_247
    local v345 = v_u_248
    local v346 = v341 + 2.5
    local v347 = v340 * 2 - v346
    local v348 = math.max(v347, 0)
    v344.Size = UDim2.fromOffset(v348, v348)
    v345.Thickness = v346
    local v349 = v_u_250
    local v350 = v_u_251
    local v351 = v340 * 2 - v341
    local v352 = math.max(v351, 0)
    v349.Size = UDim2.fromOffset(v352, v352)
    v350.Thickness = v341
    v_u_284(v_u_249, v343)
    v_u_284(v_u_252, v343)
    v_u_251.Color = v337
    v_u_251.Transparency = 1 - v338
    v_u_248.Transparency = 1 - v338 * 0.45
    local v353
    if v_u_262.close > 0.5 then
        v353 = v301 > 0
    else
        v353 = false
    end
    v_u_256.Visible = v353
    v_u_253.Visible = v353
    if v353 then
        local v354 = v_u_253
        local v355 = v_u_254
        local v356 = v342 + 2.5
        local v357 = v340 * 2 - v356
        local v358 = math.max(v357, 0)
        v354.Size = UDim2.fromOffset(v358, v358)
        v355.Thickness = v356
        local v359 = v_u_256
        local v360 = v_u_257
        local v361 = v340 * 2 - v342
        local v362 = math.max(v361, 0)
        v359.Size = UDim2.fromOffset(v362, v362)
        v360.Thickness = v342
        v_u_294(v_u_255, v301)
        v_u_294(v_u_258, v301)
        v_u_257.Color = v336
        v_u_257.Transparency = 1 - v338
        v_u_254.Transparency = 1 - v338 * 0.45
    end
    local v363 = (v_u_262.close - 0.4) / 0.4
    local v364 = math.clamp(v363, 0, 1)
    v_u_259.Visible = v364 > 0.01
    if v_u_259.Visible then
        local v365 = (v335 * 1.4 + 2.3) * (v332 * 0.3 + 1)
        v_u_259.Size = UDim2.fromOffset(v365 * 2, v365 * 2)
        v_u_259.Position = UDim2.fromOffset(v_u_262.dx * v340, -v_u_262.dy * v340)
        v_u_259.BackgroundTransparency = 1 - v364
        v_u_261.Transparency = 1 - v364 * 0.5
    end
    v_u_234.Color3 = v336
    v_u_234.Transparency = (v313 == "off" or v313 == "none") and 0.5 or 0.05
end
local v367 = v_u_28.BoxHalfWidth * 2
local v368 = Vector3.new(v367, 0.03, 4)
local v369 = Color3.new(1, 1, 1)
local v370 = Enum.Material.Neon
local v_u_371 = Instance.new("Part")
v_u_371.Name = "BoxGlow"
v_u_371.Anchored = true
v_u_371.CanCollide = false
v_u_371.CanQuery = false
v_u_371.CanTouch = false
v_u_371.CastShadow = false
v_u_371.Size = v368
v_u_371.Color = v369
v_u_371.Material = v370 or Enum.Material.SmoothPlastic
v_u_371.TopSurface = Enum.SurfaceType.Smooth
v_u_371.BottomSurface = Enum.SurfaceType.Smooth
v_u_371.Transparency = 0.65
local v372, v373 = Color3.new(1, 1, 1)
local v_u_374 = Instance.new("Part")
v_u_374.Name = "EntryRing"
v_u_374.Anchored = true
v_u_374.CanCollide = false
v_u_374.CanQuery = false
v_u_374.CanTouch = false
v_u_374.CastShadow = false
v_u_374.Size = Vector3.new(0.2, 0.2, 0.2)
v_u_374.Color = v372
v_u_374.Material = v373 or Enum.Material.SmoothPlastic
v_u_374.TopSurface = Enum.SurfaceType.Smooth
v_u_374.BottomSurface = Enum.SurfaceType.Smooth
v_u_374.Transparency = 1
v_u_374.Parent = v_u_38
local v_u_375 = Instance.new("CylinderHandleAdornment")
v_u_375.Adornee = v_u_374
v_u_375.Radius = 1.4
v_u_375.InnerRadius = 1
v_u_375.Height = 0.05
v_u_375.CFrame = CFrame.Angles(1.5707963267948966, 0, 0)
v_u_375.Transparency = 0.1
v_u_375.Visible = false
v_u_375.Parent = v_u_374
local _ = v_u_5.Pitches
local v_u_376 = {}
local v_u_377 = {}
local v_u_378 = v3:WaitForChild("Assets"):WaitForChild("BotKeeper")
local v_u_379 = {
    "UpperTorso",
    "LowerTorso",
    "LeftUpperArm",
    "LeftLowerArm",
    "RightUpperArm",
    "RightLowerArm"
}
local v_u_380 = Color3.fromRGB(245, 245, 245)
local function v_u_399(p381, p382) -- name: makeBot
    -- upvalues: (copy) v_u_26, (copy) v_u_17, (copy) v_u_378, (copy) v_u_380
    if p381 then
        local v383, v384, v385 = v_u_26.puppet(p381)
        local v386 = v_u_17.of(p381)
        v_u_17.apply(v383:FindFirstChildOfClass("Humanoid"), v386)
        return {
            ["model"] = nil,
            ["root"] = nil,
            ["hip"] = nil,
            ["driver"] = nil,
            ["tag"] = nil,
            ["built"] = nil,
            ["colour"] = nil,
            ["seg"] = nil,
            ["liftSeg"] = nil,
            ["settle"] = nil,
            ["at"] = nil,
            ["plate"] = nil,
            ["model"] = v383,
            ["root"] = v384,
            ["hip"] = v385,
            ["built"] = v_u_26.key(p381),
            ["plate"] = v386
        }
    end
    local v387 = p382 or v_u_378:Clone()
    local v388 = p382 ~= nil
    local v389 = v387:WaitForChild("HumanoidRootPart")
    local v_u_390 = v387:WaitForChild("Humanoid")
    for _, v391 in v388 and { "Animate" } or { "Animate", "Body Colors" } do
        local v392 = v387:FindFirstChild(v391)
        if not v392 then
            continue
        end
        v392:Destroy()
    end
    for _, v393 in v387:GetDescendants() do
        if v393:IsA("BasePart") then
            v393.CanCollide = false
            v393.CanQuery = false
            v393.CanTouch = false
        else
            if not (v388 and (v393:IsA("BaseScript") or v393:IsA("ForceField"))) then
                continue
            end
            v393:Destroy()
        end
    end
    v389.Anchored = true
    v_u_390.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    v_u_390.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
    pcall(function()
        -- upvalues: (copy) v_u_390
        v_u_390.EvaluateStateMachine = false
    end)
    if v388 then
        if not v_u_390:FindFirstChildOfClass("Animator") then
            Instance.new("Animator").Parent = v_u_390
        end
        return {
            ["model"] = nil,
            ["root"] = nil,
            ["hip"] = nil,
            ["driver"] = nil,
            ["tag"] = nil,
            ["built"] = "mog",
            ["colour"] = nil,
            ["seg"] = nil,
            ["liftSeg"] = nil,
            ["settle"] = nil,
            ["at"] = nil,
            ["model"] = v387,
            ["root"] = v389,
            ["hip"] = v_u_390.HipHeight + v389.Size.Y / 2
        }
    end
    for _, v394 in { "LeftHand", "RightHand" } do
        local v395 = v387:FindFirstChild(v394)
        if not (v395 and v395:IsA("BasePart")) then
            continue
        end
        v395.Color = v_u_380
    end
    local v396 = Instance.new("BillboardGui")
    v396.Size = UDim2.fromOffset(150, 34)
    v396.StudsOffsetWorldSpace = Vector3.new(0, 3.6, 0)
    v396.AlwaysOnTop = true
    v396.Parent = v389
    local v397 = Instance.new("TextLabel")
    v397.Size = UDim2.fromScale(1, 1)
    v397.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    v397.BackgroundTransparency = 0.25
    v397.Font = Enum.Font.FredokaOne
    v397.TextScaled = true
    v397.TextColor3 = Color3.new(1, 1, 1)
    v397.Parent = v396
    local v398 = Instance.new("UICorner")
    v398.CornerRadius = UDim.new(0.3, 0)
    v398.Parent = v397
    return {
        ["model"] = nil,
        ["root"] = nil,
        ["hip"] = nil,
        ["driver"] = nil,
        ["tag"] = nil,
        ["built"] = "",
        ["colour"] = nil,
        ["seg"] = nil,
        ["liftSeg"] = nil,
        ["settle"] = nil,
        ["at"] = nil,
        ["model"] = v387,
        ["root"] = v389,
        ["hip"] = v_u_390.HipHeight + v389.Size.Y / 2,
        ["tag"] = v397
    }
end
local function v_u_402(p400) -- name: parkBot
    -- upvalues: (copy) v_u_377
    if p400.driver then
        p400.driver:setActive(false)
    end
    p400.seg = nil
    p400.liftSeg = nil
    p400.settle = nil
    p400.at = nil
    if p400.dance then
        p400.dance.stop()
        p400.dance = nil
    end
    if p400.built == "" then
        p400.model.Parent = nil
        local v401 = v_u_377
        table.insert(v401, p400)
    else
        p400.model:Destroy()
    end
end
local function v_u_407(p403, p404) -- name: colourBot
    -- upvalues: (copy) v_u_379
    if p403.colour ~= p404 then
        p403.colour = p404
        for _, v405 in v_u_379 do
            local v406 = p403.model:FindFirstChild(v405)
            if not (v406 and v406:IsA("BasePart")) then
                continue
            end
            v406.Color = p404
        end
    end
end
local v_u_408 = v_u_11.segX
v_u_34.botX = v_u_408
local function v_u_429() -- name: refreshBots
    -- upvalues: (copy) v_u_18, (copy) v_u_36, (copy) v_u_26, (copy) v_u_27, (copy) v_u_376, (copy) v_u_402, (copy) v_u_399, (copy) v_u_377, (copy) v_u_17, (copy) v_u_407, (copy) v_u_5, (copy) v_u_12, (copy) v_u_13, (copy) v_u_38, (copy) v_u_8, (copy) v_u_28, (copy) v_u_19
    local v409 = {}
    for v410, v411 in v_u_18.keepers do
        if v411.kind ~= "bot" or (v411.seat <= 0 or (v411.gone ~= nil or v_u_36[v411.match])) then
            continue
        end
        v409[v410] = true
        local v412 = v_u_26.of(v410)
        local v413 = not v412
        if v413 then
            if v411.mog == true then
                v413 = v_u_27.ready()
            else
                v413 = false
            end
        end
        local v414
        if v412 then
            v414 = v_u_26.key(v412)
        else
            v414 = v413 and "mog" or ""
        end
        local v415 = v_u_376[v410]
        if v415 and v415.built ~= v414 then
            v_u_402(v415)
            v415 = nil
        end
        if not v415 then
            local v416
            if v413 then
                v416 = v_u_27.clone()
            else
                v416 = nil
            end
            if v412 then
                v415 = v_u_399(v412)
            elseif v416 then
                v415 = v_u_399(nil, v416)
            else
                v415 = table.remove(v_u_377) or v_u_399()
            end
            v_u_376[v410] = v415
        end
        local v417
        if v412 then
            v417 = v_u_17.of(v412)
        else
            v417 = nil
        end
        if v412 and v415.plate ~= v417 then
            v415.plate = v417
            v_u_17.apply(v415.model:FindFirstChildOfClass("Humanoid"), v417)
        end
        local v418 = v415.tag
        if v418 then
            local v419 = v_u_18.matches[v411.match]
            local v420
            if v419 == nil then
                v420 = false
            else
                v420 = v419.practice ~= 0
            end
            v418.Text = "PRACTICE BOT"
            local v421 = v418.Parent
            if v420 then
                if v_u_18.myId == 0 then
                    v420 = false
                else
                    v420 = v410 == v_u_18.opponent()
                end
            end
            v421.Enabled = v420
            v_u_407(v415, v_u_5.Colours.Seat[v411.seat] or v_u_5.Colours.Seat[1])
        end
        local _, v422 = v_u_12.botLook(v410)
        if v412 then
            v422 = v_u_26.kit(v412, "glove")
        end
        if v415.model:GetAttribute("Gloves") ~= v422 or v415.model:GetAttribute("GloveSize") ~= v_u_13.gloveSize() then
            v_u_13.dressGloves(v415.model, v422)
        end
        if v415.model.Parent ~= v_u_38 then
            local v423 = v_u_18.seatOf(v410)
            if v423 then
                local v424 = v_u_8.toWorld(v423, 0, v415.hip, v_u_28.HomeDepth)
                local v425 = v423.look
                local v426 = CFrame.lookAt(v424, v424 + v425)
                v415.model:PivotTo(v426 * v415.root.CFrame:Inverse() * v415.model:GetPivot())
            end
            v415.model.Parent = v_u_38
            v415.placedAt = os.clock()
            v415.checks = 0
        end
        if not v415.driver then
            v415.driver = v_u_19.new(v415.model)
        end
        if not v415.driver then
            continue
        end
        v415.driver:setActive(true)
    end
    for v427, v428 in v_u_376 do
        if v409[v427] then
            continue
        end
        v_u_376[v427] = nil
        v_u_402(v428)
    end
end
local v_u_430 = {
    ["x0"] = 0,
    ["x1"] = 0,
    ["t0"] = 0,
    ["dur"] = 0,
    ["pose"] = "stand",
    ["untilT"] = 0
}
local function v_u_432(p431) -- name: danceReady
    -- upvalues: (copy) v_u_14
    return v_u_14.ready(p431.id)
end
local function v_u_455(p433, p434, p435) -- name: drawBot
    -- upvalues: (copy) v_u_18, (copy) v_u_430, (copy) v_u_408, (copy) v_u_5, (copy) v_u_11, (copy) v_u_8, (copy) v_u_28, (copy) v_u_19, (copy) v_u_26, (copy) v_u_12, (copy) v_u_432, (copy) v_u_20
    local v436 = v_u_18.seatOf(p433)
    if v436 then
        local v437 = v_u_18.bots[p433] or v_u_430
        local v438 = v437
        while v437.pre and p435 < v437.t0 do
            v437 = v437.pre
        end
        local v439 = v_u_408(v438, p435)
        local v440 = p434.hip
        if v437 ~= p434.liftSeg then
            local v441 = p434.liftSeg
            p434.settle = nil
            if v441 and (v441.pose == "dive" and (v441.high and (v437.pose == "stand" and v437.t0 < v441.t0 + v_u_5.Keeper.DiveTime))) then
                p434.settle = {
                    ["t0"] = v437.t0,
                    ["lift"] = v_u_11.highLift(v437.t0 - v441.t0),
                    ["over"] = v_u_11.liftSettle(v437.t0 - v441.t0)
                }
            elseif v441 and (v441.pose == "jump" and (v437.pose == "stand" and v437.t0 < v441.t0 + v_u_5.Keeper.JumpTime)) then
                p434.settle = {
                    ["t0"] = v437.t0,
                    ["lift"] = v_u_11.jumpLift(v437.t0 - v441.t0),
                    ["over"] = v_u_5.Keeper.JumpCatchSettle
                }
            end
            p434.liftSeg = v437
        end
        if v437.pose == "jump" and p435 < v437.untilT then
            v440 = v440 + v_u_11.jumpLift(p435 - v437.t0)
        elseif v437.pose == "dive" and (v437.high and p435 < v437.t0 + v_u_5.Keeper.DiveTime) then
            v440 = v440 + v_u_11.highLift(p435 - v437.t0)
        elseif p434.settle then
            v440 = v440 + v_u_11.liftAfterCatch(p434.settle.lift, p435 - p434.settle.t0, p434.settle.over)
        end
        local v442 = v_u_8.toWorld(v436, v439, v440, v_u_28.HomeDepth)
        local v443 = v436.look
        local v444 = CFrame.lookAt(v442, v442 + v443)
        if v444 ~= p434.at then
            p434.at = v444
            p434.root.CFrame = v444
        end
        local v445 = p434.driver
        if v445 then
            if v437 ~= p434.seg then
                p434.seg = v437
                if v437.pose == "dive" and p435 < v437.t0 + v_u_5.Keeper.DiveTime then
                    v445:dive(v437.x1 >= v437.x0 and 1 or -1, v437.t0, v437.high == true, v437.low == true)
                elseif v437.pose == "jump" and p435 < v437.t0 + v_u_5.Keeper.JumpTime then
                    v445:jump(v437.t0)
                end
            end
            local v446 = 0
            local v447 = 0
            if v437.pose == "walk" and (v437.dur > 0 and p435 < v437.t0 + v437.dur) then
                local v448 = v437.x1 - v437.x0
                v446 = math.abs(v448) / v437.dur
                if v437.x1 > v437.x0 then
                    v447 = 1
                else
                    v447 = -1
                end
            elseif v437.pose == "path" then
                local v449 = (v_u_11.pathX(v437.pts, p435 + 0.02) - v_u_11.pathX(v437.pts, p435 - 0.02)) / 0.04
                v446 = math.abs(v449)
                if v449 > 0 then
                    v447 = 1
                else
                    v447 = -1
                end
            end
            v445:shuffle(v446 < 1 and 0 or v447, v446)
            v_u_19.driveBall(v445, p433)
            v445:update(p435)
            local v450 = v_u_18.keepers[p433]
            local v451
            if v450 then
                v451 = v_u_18.matches[v450.match]
            else
                v451 = v450
            end
            local v452
            if v451 == nil or (v451.phase ~= "over" or v451.winner ~= p433) then
                v452 = false
            else
                v452 = v450.match ~= v_u_18.myKey
            end
            if v452 and not p434.dance then
                local v453 = v_u_26.of(p433)
                local v454
                if v453 then
                    v454 = v_u_12.danceOf(v_u_26.kit(v453, "dance"))
                else
                    v454 = v_u_12.botDance(p433, v_u_432)
                end
                p434.dance = v_u_20.play(p434.model, v454, v444, false)
            elseif not v452 and p434.dance then
                p434.dance.stop()
                p434.dance = nil
                p434.at = nil
            end
            if p434.dance then
                p434.dance.step(p435)
            end
        end
    else
        return
    end
end
local v_u_456 = { 1.5, 6 }
local function v_u_461(p457) -- name: checkRig
    -- upvalues: (copy) v_u_456, (copy) v_u_34, (copy) v_u_26
    local v458 = p457.checks
    if v458 and (p457.placedAt and (#v_u_456 > v458 and not (v_u_34.lineupOn or p457.dance))) then
        if os.clock() - p457.placedAt < v_u_456[v458 + 1] then
            return
        else
            p457.checks = v458 + 1
            local v459 = string.match(p457.built, "^rig:(.+):%d+$")
            if v459 then
                local v460 = v_u_26.check(p457.model, true)
                if v460 then
                    p457.checks = #v_u_456
                    v_u_26.bad(v459, v460)
                end
            end
        end
    else
        return
    end
end
local function v_u_471(p462, p463) -- name: keeperPosition
    -- upvalues: (copy) v_u_18, (copy) v_u_8, (copy) v_u_408, (copy) v_u_32, (copy) v_u_28, (copy) v_u_1
    local v464 = v_u_18.keepers[p462]
    local v465 = v_u_18.frameOf(p462)
    if not (v464 and v465) then
        return nil
    end
    if v464.kind == "bot" then
        local v466 = v_u_18.bots[p462]
        return v_u_8.toWorld(v465, not v466 and 0 or v_u_408(v466, p463), v_u_32.Y, v_u_28.HomeDepth)
    end
    local v467 = v_u_1:GetPlayerByUserId(v464.userId)
    if v467 then
        v467 = v467.Character
    end
    if v467 then
        v467 = v467:FindFirstChild("HumanoidRootPart")
    end
    if not v467 then
        return v_u_8.homePosition(v465, v_u_32.Y)
    end
    local v468 = v467.Position.X
    local v469 = v465.origin.Y + v_u_32.Y
    local v470 = v467.Position.Z
    return Vector3.new(v468, v469, v470)
end
v_u_34.keeperPosition = v_u_471
function v_u_34.keeperModel(p472) -- name: keeperModel
    -- upvalues: (copy) v_u_18, (copy) v_u_376, (copy) v_u_1
    local v473 = v_u_18.keepers[p472]
    if v473 then
        if v473.kind == "bot" then
            local v474 = v_u_376[p472]
            if v474 then
                v474 = v474.model
            end
            return v474
        else
            local v475 = v_u_1:GetPlayerByUserId(v473.userId)
            if v475 then
                v475 = v475.Character
            end
            return v475
        end
    else
        return nil
    end
end
local function v_u_488(p476, p477) -- name: heldPosition
    -- upvalues: (copy) v_u_18, (copy) v_u_376, (copy) v_u_1, (copy) v_u_10, (copy) v_u_471, (copy) v_u_32
    local v478 = v_u_18.keepers[p476]
    local v479
    if v478 then
        if v478.kind == "bot" then
            v479 = v_u_376[p476]
            if v479 then
                v479 = v479.model
            end
        else
            v479 = v_u_1:GetPlayerByUserId(v478.userId)
            if v479 then
                v479 = v479.Character
            end
        end
    else
        v479 = nil
    end
    if v479 then
        local v480 = v479:FindFirstChild("LeftHand")
        local v481 = v479:FindFirstChild("RightHand")
        local v482 = v479:FindFirstChild("UpperTorso")
        local v483 = v479:FindFirstChild("HumanoidRootPart")
        if v480 and (v481 and (v482 and (v483 and (v480:IsA("BasePart") and (v481:IsA("BasePart") and (v482:IsA("BasePart") and v483:IsA("BasePart"))))))) then
            local v484 = (v480.Position + v481.Position) / 2
            if (v484 - v483.Position):Dot(v483.CFrame.LookVector) > 0.4 then
                return v484 + v482.CFrame:VectorToWorldSpace(v_u_10.Ball.HeldOffset)
            end
        end
    end
    local v485 = v_u_471(p476, p477)
    if not v485 then
        local v486 = v_u_32.Y
        v485 = Vector3.new(0, v486, 0)
    end
    local v487 = v_u_18.frameOf(p476)
    return v485 + (not v487 and Vector3.new(0, 0, 0) or v487.look) * v_u_32.HoldForward
end
local v_u_489 = v_u_10.WindUp.markers.Release / v_u_10.WindUp.length
local function v_u_515(p490, p491, p492, p493, p494) -- name: windupPosition
    -- upvalues: (copy) v_u_18, (copy) v_u_376, (copy) v_u_1, (copy) v_u_10, (copy) v_u_16, (copy) v_u_5, (copy) v_u_489, (copy) v_u_9
    local v495 = p491.windup
    local v496 = v495.credit or 0
    if v495.power then
        local v497 = v_u_18.keepers[p492]
        local v498
        if v497 then
            if v497.kind == "bot" then
                v498 = v_u_376[p492]
                if v498 then
                    v498 = v498.model
                end
            else
                v498 = v_u_1:GetPlayerByUserId(v497.userId)
                if v498 then
                    v498 = v498.Character
                end
            end
        else
            v498 = nil
        end
        if v498 then
            v498 = v498:FindFirstChild("HumanoidRootPart")
        end
        if not (v498 and v498:IsA("BasePart")) then
            v498 = nil
        end
        if v498 then
            local v499 = v498.CFrame
            local v500
            if v495.from then
                v500 = v499:PointToObjectSpace(v495.from)
            else
                v500 = v_u_10.Ball.KickSpot
            end
            local v501 = v_u_16.ballAt(p494 - v495.t0, v499:PointToObjectSpace(p493), v500, v496)
            if v501 then
                return v499:PointToWorldSpace(v501), 1
            end
        end
        return p493, 0
    end
    local v502 = v_u_5.Shot.WindUp + v496
    local v503 = (p494 - v495.t0) / v502
    local v504 = math.clamp(v503, 0, 1)
    if v504 <= v_u_489 then
        p490.releaseFrom = p493
        return p493, v504
    end
    local v505 = v_u_489 * v502
    local v506 = p490.releaseFrom or p493
    local v507 = v495.from
    if not v507 then
        local v508 = v_u_18.keepers[p492]
        local v509
        if v508 then
            if v508.kind == "bot" then
                v509 = v_u_376[p492]
                if v509 then
                    v509 = v509.model
                end
            else
                v509 = v_u_1:GetPlayerByUserId(v508.userId)
                if v509 then
                    v509 = v509.Character
                end
            end
        else
            v509 = nil
        end
        if v509 then
            v509 = v509:FindFirstChild("HumanoidRootPart")
        end
        if not (v509 and v509:IsA("BasePart")) then
            v509 = nil
        end
        if v509 then
            v507 = v509.CFrame:PointToWorldSpace(v_u_10.Ball.KickSpot)
        else
            v507 = v506 - Vector3.new(0, 1.5, 0)
        end
    end
    local v510 = (p494 - v495.t0 - v505) / (v_u_9.StrikeMin + v496 - v505)
    local v511 = math.clamp(v510, 0, 1)
    local v512 = v506.X + (v507.X - v506.X) * v511
    local v513 = v506.Y + (v507.Y - v506.Y) * v511 * v511
    local v514 = v506.Z + (v507.Z - v506.Z) * v511
    return Vector3.new(v512, v513, v514), v504
end
local function v_u_523(p516, p517) -- name: drawCurve
    -- upvalues: (copy) v_u_18, (copy) v_u_39, (copy) v_u_6, (copy) v_u_38
    local v518 = p517.plan
    if v_u_18.onMySide(p517.target) then
        p516.plate.Parent = nil
    else
        local v519 = v_u_18.seatOf(p517.target)
        local v520 = p516.plate
        local v521
        if v519 then
            v521 = CFrame.lookAt(v518.to, v518.to + v519.look)
        else
            v521 = CFrame.new(v518.to)
        end
        v520.CFrame = v521
        local v522 = v_u_39.Ring[1] / 2
        p516.target.Radius = v522
        p516.target.InnerRadius = v522 - v_u_39.RingThickness
        p516.target.Color3 = v_u_6.colour(p517.heat)
        p516.plate.Parent = v_u_38
    end
end
local function v_u_558(p524, p525, p526, p527, p528, p529) -- name: drawLine
    -- upvalues: (copy) v_u_18, (copy) v_u_523, (copy) v_u_9, (copy) v_u_30, (copy) v_u_7, (copy) v_u_29, (copy) v_u_6, (copy) v_u_39, (copy) v_u_8, (copy) v_u_109, (copy) v_u_38
    local v530 = nil
    local v531 = nil
    local v532 = nil
    local v533 = nil
    local v534 = 1
    local v535 = nil
    if p525.plan and (p525.plan.swing and (p525.phase == "flight" and (p525.planKind == "kick" and not v_u_18.caught[p525.plan.id]))) then
        local v536 = p524.line
        if v536.on then
            v536.on = false
            v536.group.Parent = nil
        end
        v_u_523(p524, p525)
        return nil, nil
    else
        if p525.phase == "windup" and (p525.windup and p525.windup.to) then
            local v537 = p525.windup
            v530 = v537.from
            v531 = v537.to
            v532 = v537.target
            v533 = v537.bend
            v534 = v_u_9.power(v537.held or p526 - v537.t0)
            if p529 and (not p529.done and (p529.to and v_u_18.isMine(p525.holder))) then
                v531 = p529.to
                v533 = p529.bend
                v534 = p529.power
            end
        elseif p525.phase == "flight" and (p525.plan and (p525.planKind == "kick" and (not v_u_18.caught[p525.plan.id] and (v_u_30 or p525.plan.t0 <= p526)))) then
            v530 = v_u_7.lineFrom(p525.plan, p526)
            v531 = p525.plan.to
            v532 = p525.target
            v533 = p525.plan.bend
            v534 = p525.power or 1
        elseif p525.phase == "hold" and (p525.fakeLine and p526 - p525.fakeLine.t0 < v_u_29.SwirlTime) then
            local v538 = p525.fakeLine
            v530 = v538.from
            v531 = v538.to
            v532 = v538.target
            v533 = v538.bend
            local v539 = (p526 - v538.t0) / v_u_29.SwirlTime
            v535 = (1 - v539) * (1 - v539)
        end
        if v530 and v531 then
            local v540 = v_u_6.colour(p525.heat)
            local v541 = v_u_39.Ring[1]
            local v542 = nil
            local v543 = 1
            local v544, v545
            if p528 and v_u_18.onMySide(v532) then
                v544 = v_u_8.boxEntry(p528, v530, v531)
                if v544 then
                    v545 = v530:Lerp(v531, v544) + (not v533 and Vector3.new(0, 0, 0) or v533 * (v544 * (1 - v544)))
                    v542 = v545
                else
                    v545 = v531
                    v544 = v543
                end
                v541 = v_u_39.Ring[2]
            else
                v545 = v531
                v544 = v543
            end
            local v546 = v531 - v530
            local v547 = v546.Magnitude
            local v548
            if v547 > 0.001 then
                local v549
                if p525.phase == "flight" and (p525.plan and (v_u_7.leftAt(p525.plan) <= p526 and p525.lastPos)) then
                    local v550 = (p525.lastPos - v530):Dot(v546) / (v547 * v547)
                    v549 = math.clamp(v550, 0, 1)
                else
                    v549 = 0
                end
                local v551 = v549 + v_u_39.Gap / v547
                v548 = math.min(v551, 1)
            else
                v548 = 0
            end
            if v535 then
                p524.flow = p524.flow + p527 * (v_u_39.TickSpeed * 0.35)
                v_u_109(p524.line, v530, v531, v548, v544 * v535, v540, p524.flow, v533)
                p524.plate.Parent = nil
                return nil, nil
            else
                p524.flow = p524.flow + p527 * (v_u_39.TickSpeed * (v534 * 0.65 + 0.35))
                if (v545 - v530).Magnitude > 0.05 then
                    v_u_109(p524.line, v530, v531, v548, v544, v540, p524.flow, v533)
                else
                    local v552 = p524.line
                    if v552.on then
                        v552.on = false
                        v552.group.Parent = nil
                    end
                end
                local v553 = v_u_18.seatOf(v532)
                local v554 = p524.plate
                local v555
                if v553 then
                    v555 = CFrame.lookAt(v545, v545 + v553.look)
                else
                    v555 = CFrame.new(v545)
                end
                v554.CFrame = v555
                local v556 = v541 / 2
                p524.target.Radius = v556
                p524.target.InnerRadius = v556 - v_u_39.RingThickness
                p524.target.Color3 = v540
                p524.plate.Parent = v_u_38
                if v_u_18.onMySide(v532) and v542 then
                    return v540, v542
                else
                    return nil, nil
                end
            end
        else
            local v557 = p524.line
            if v557.on then
                v557.on = false
                v557.group.Parent = nil
            end
            p524.plate.Parent = nil
            return nil, nil
        end
    end
end
local v_u_559 = nil
local v_u_560 = nil
local v_u_561 = {}
local v_u_562 = {}
local function v_u_590() -- name: fadeOwnFrame
    -- upvalues: (copy) v_u_561, (copy) v_u_5, (copy) v_u_21, (copy) v_u_562
    if #v_u_561 ~= 0 then
        local v563 = v_u_5.Camera
        local v564 = v563.OwnFrameInside
        local v565 = v563.OwnFrameSee
        local v566 = workspace.CurrentCamera
        if v566 then
            v566 = v566.CFrame.Position
        end
        local v567 = v_u_21.holdBlend()
        for _, v568 in v_u_561 do
            local v569
            if v566 then
                local v570 = v568.CFrame:PointToObjectSpace(v566)
                local v571 = v568.Size / 2
                local v572 = v570.X
                local v573 = -v571.X
                local v574 = v571.X
                local v575 = math.clamp(v572, v573, v574)
                local v576 = v570.Y
                local v577 = -v571.Y
                local v578 = v571.Y
                local v579 = math.clamp(v576, v577, v578)
                local v580 = v570.Z
                local v581 = -v571.Z
                local v582 = v571.Z
                local v583 = math.clamp(v580, v581, v582)
                local v584 = (v570 - Vector3.new(v575, v579, v583)).Magnitude
                local v585 = (v564.Far - v584) / (v564.Far - v564.Near)
                local v586 = math.clamp(v585, 0, 1)
                v569 = math.max(v567, v586)
            else
                v569 = v567
            end
            local v587 = v565 + (1 - v565) * v569
            local v588 = v_u_562[v568]
            if v588 then
                local v589 = v588 - v587
                if math.abs(v589) <= 0.01 and (v587 ~= 1 or v588 == 1) then
                    continue
                end
            end
            v568.LocalTransparencyModifier = v587
            v_u_562[v568] = v587
        end
    end
end
local function v_u_605(p591, p592) -- name: hideOwnNet
    -- upvalues: (ref) v_u_559, (ref) v_u_560, (copy) v_u_590, (copy) v_u_561, (copy) v_u_562, (copy) v_u_13, (copy) v_u_5
    local v593
    if p591 > 0 then
        v593 = workspace:FindFirstChild("Map")
        if v593 then
            v593 = v593:FindFirstChild("Pitches")
        end
        if v593 then
            v593 = v593:FindFirstChild((("Pitch%*"):format(p591)))
        end
        if v593 then
            v593 = v593:FindFirstChild((("Goal%*"):format(p592)))
        end
        if v593 then
            v593 = v593:FindFirstChild("Net")
        end
    else
        v593 = nil
    end
    local v594
    if v593 then
        v594 = v593.Parent
    else
        v594 = v593
    end
    local v595
    if v594 then
        v595 = ("%*/%*"):format(v594:GetAttribute("Skin"), (v594:GetAttribute("SkinRoll")))
    else
        v595 = nil
    end
    if v593 == v_u_559 and v595 == v_u_560 then
        v_u_590()
    else
        local v596 = v_u_561
        table.clear(v596)
        local v597 = v_u_562
        table.clear(v597)
        for _, v598 in { v_u_559, v593 } do
            if not v598 then
                continue
            end
            local v599 = v598 == v593
            for _, v600 in v598:GetDescendants() do
                if not (v600:IsA("BasePart") or v600:IsA("Decal")) then
                    continue
                end
                v600.LocalTransparencyModifier = v599 and 1 or 0
            end
            local v601 = v598.Parent
            if not v601 then
                break
            end
            for _, v602 in v601:GetChildren() do
                if not v_u_13.isFramePart(v602) then
                    continue
                end
                v602.LocalTransparencyModifier = not v599 and 0 or v_u_5.Camera.OwnFrameSee
            end
            if not v599 then
                break
            end
            for _, v603 in v_u_13.frameParts(v601) do
                local v604 = v_u_561
                table.insert(v604, v603)
            end
        end
        v_u_559 = v593
        v_u_560 = v595
        v_u_590()
    end
end
local v_u_606 = {
    ["Fence"] = true,
    ["FencePost"] = true,
    ["FenceTop"] = true
}
local v_u_607 = {}
local v_u_608 = nil
local v_u_609 = 0
local function v_u_624(p610, p611) -- name: hideOwnFence
    -- upvalues: (ref) v_u_608, (ref) v_u_609, (copy) v_u_607, (copy) v_u_8, (copy) v_u_606
    local v612
    if p610 > 0 then
        v612 = workspace:FindFirstChild("Map")
        if v612 then
            v612 = v612:FindFirstChild("Pitches")
        end
        if v612 then
            v612 = v612:FindFirstChild((("Pitch%*"):format(p610)))
        end
    else
        v612 = nil
    end
    if v612 == v_u_608 and p611 == v_u_609 then
        return
    else
        for _, v613 in v_u_607 do
            v613.LocalTransparencyModifier = 0
        end
        local v614 = v_u_607
        table.clear(v614)
        v_u_608 = v612
        v_u_609 = p611
        if v612 then
            local v615 = v_u_8.pitchSeat(p610, p611)
            local v616 = {}
            local v617 = 0
            for _, v618 in v612:GetChildren() do
                if not (v618:IsA("BasePart") and v_u_606[v618.Name]) then
                    continue
                end
                local v619 = -(v618.Position - v615.origin):Dot(v615.look)
                if v619 <= 0 then
                    continue
                end
                table.insert(v616, v618)
                v617 = math.max(v617, v619)
            end
            for _, v620 in v616 do
                if -(v620.Position - v615.origin):Dot(v615.look) <= v617 - 1 then
                    continue
                end
                v620.LocalTransparencyModifier = 1
                local v621 = v_u_607
                table.insert(v621, v620)
                for _, v622 in v620:GetChildren() do
                    if not v622:IsA("Decal") then
                        continue
                    end
                    v622.LocalTransparencyModifier = 1
                    local v623 = v_u_607
                    table.insert(v623, v622)
                end
            end
        end
    end
end
local v_u_625 = {
    ["see"] = 0.88,
    ["colour"] = nil,
    ["colour"] = Color3.fromRGB(205, 228, 246)
}
local v_u_626 = {}
local v_u_627 = {}
local v_u_628 = nil
local function v_u_636(p629) -- name: tintGlass
    -- upvalues: (copy) v_u_18, (ref) v_u_628, (copy) v_u_626, (copy) v_u_627, (copy) v_u_625
    local v630 = v_u_18.myKey == nil
    if v630 ~= v_u_628 or p629 then
        v_u_628 = v630
        for v631 = #v_u_626, 1, -1 do
            local v632 = v_u_626[v631]
            if v632.Parent then
                local v633 = v_u_627[v632]
                local v634
                if v630 then
                    v634 = v_u_625.see
                else
                    v634 = v633.see
                end
                v632.Transparency = v634
                local v635
                if v630 then
                    v635 = v_u_625.colour
                else
                    v635 = v633.colour
                end
                v632.Color = v635
            else
                table.remove(v_u_626, v631)
                v_u_627[v632] = nil
            end
        end
    end
end
local function v_u_639(p637) -- name: watchGlass
    -- upvalues: (copy) v_u_627, (copy) v_u_626, (copy) v_u_636
    if p637:IsA("BasePart") and p637.Name == "BoxGlass" then
        if not v_u_627[p637] then
            v_u_627[p637] = {
                ["see"] = p637.Transparency,
                ["colour"] = p637.Color
            }
            local v638 = v_u_626
            table.insert(v638, p637)
        end
        v_u_636(true)
    end
end
local v_u_640 = 0
local function v_u_749(p641) -- name: render
    -- upvalues: (copy) v_u_33, (copy) v_u_15, (copy) v_u_5, (copy) v_u_36, (ref) v_u_35, (copy) v_u_429, (copy) v_u_34, (copy) v_u_18, (copy) v_u_605, (copy) v_u_624, (copy) v_u_24, (copy) v_u_115, (copy) v_u_230, (copy) v_u_114, (copy) v_u_224, (copy) v_u_38, (copy) v_u_6, (copy) v_u_31, (copy) v_u_376, (copy) v_u_1, (copy) v_u_7, (copy) v_u_488, (copy) v_u_515, (copy) v_u_29, (copy) v_u_22, (copy) v_u_23, (copy) v_u_196, (copy) v_u_153, (copy) v_u_117, (copy) v_u_110, (copy) v_u_111, (copy) v_u_558, (copy) v_u_39, (copy) v_u_109, (copy) v_u_371, (copy) v_u_8, (copy) v_u_374, (copy) v_u_375, (ref) v_u_640, (copy) v_u_366, (copy) v_u_236, (copy) v_u_233, (copy) v_u_234, (copy) v_u_455, (copy) v_u_461, (copy) v_u_636
    local v642 = workspace:GetServerTimeNow()
    local v643 = workspace.CurrentCamera
    local v644 = not v643 and Vector3.new(0, 0, 0) or v643.CFrame.Position
    local v645 = 0
    for v646, v647 in v_u_33 do
        local v648 = not v_u_15.near(v646, v644, v_u_5.BigServer.DrawRadius)
        v_u_36[v647] = v648 and true or nil
        if not v648 then
            continue
        end
        v645 = v645 + 2 ^ (v646 - 1)
    end
    if v645 ~= v_u_35 then
        v_u_35 = v645
        v_u_429()
    end
    local v649 = v_u_34.shotState
    if v649 then
        v649 = v_u_34.shotState()
    end
    local v650
    if v_u_18.role == "keeper" then
        v650 = v_u_18.seatOf(v_u_18.myId)
    else
        v650 = nil
    end
    local v651 = v_u_18.keepers[v_u_18.myId]
    local v652 = not (v650 and v651) and 0 or v651.pitch
    local v653 = not v650 and 0 or v650.index
    if v_u_34.lineupOn or v_u_34.ownGoalShown then
        v_u_605(0, 0)
        v_u_624(0, 0)
    else
        v_u_605(v652, v653)
        v_u_624(v652, v653)
    end
    local v654 = v_u_24.previewing()
    local v655 = nil
    local v656 = nil
    for v657 in v_u_115 do
        local v658 = v_u_18.balls[v657]
        if v658 and (not v_u_36[v658.match] and (not v654 or v657 <= 0)) then
            continue
        end
        v_u_230(v657)
    end
    for v659, v660 in v_u_18.balls do
        if v_u_36[v660.match] or v654 and v659 > 0 then
            continue
        end
        local v661 = v_u_115[v659]
        if not v661 then
            v661 = table.remove(v_u_114) or v_u_224()
            v_u_115[v659] = v661
            v661.releaseFrom = nil
            v661.wasWindup = false
            v661.fakeFrom = nil
            v661.fakeT = nil
            v661.trail.Enabled = false
            v661.core.Enabled = false
            v661.mid.Enabled = false
            v661.model.Parent = v_u_38
        end
        local v662 = v_u_6.colour(v660.heat)
        local v663 = v_u_31
        if v663 then
            if v650 == nil then
                v663 = false
            else
                v663 = not v_u_18.isMyMatch(v660.match)
            end
        end
        local v664 = false
        local v665 = 0
        local v666 = nil
        if v660.phase == "hold" or v660.phase == "windup" then
            v665 = v660.holder
        elseif v660.phase == "flight" and (v660.plan and v_u_18.caught[v660.plan.id]) then
            local v667 = v_u_18.volleyMet
            if v667 and v667.id == v660.plan.id then
                local v668 = v_u_18.frameOf(v_u_18.myId)
                local v669 = v_u_18.myId
                local v670 = v_u_18.keepers[v669]
                local v671
                if v670 then
                    if v670.kind == "bot" then
                        v671 = v_u_376[v669]
                        if v671 then
                            v671 = v671.model
                        end
                    else
                        v671 = v_u_1:GetPlayerByUserId(v670.userId)
                        if v671 then
                            v671 = v671.Character
                        end
                    end
                else
                    v671 = nil
                end
                if v671 then
                    v671 = v671:FindFirstChild("HumanoidRootPart")
                end
                if not (v671 and v671:IsA("BasePart")) then
                    v671 = nil
                end
                local v672 = v_u_5.Volley.Spots[v667.kind]
                if v668 and (v671 and v672) then
                    local v673 = v671.Position.X
                    local v674 = v668.origin.Y
                    local v675 = v671.Position.Z
                    local v676 = Vector3.new(v673, v674, v675) + v668.right * v672.Right + v668.look * v672.Forward
                    local v677 = v672.Up
                    v666 = v676 + Vector3.new(0, v677, 0)
                else
                    v666 = v_u_7.positionAt(v660.plan, v667.t)
                end
            else
                v665 = v_u_18.myId
            end
        end
        local v678 = nil
        if v666 then
            v678 = v666
        elseif v665 == 0 or (v660.phase ~= "windup" or not (v660.windup and (v660.windup.volley and v660.windup.from))) then
            if v665 == 0 then
                if v660.plan and (v660.phase == "flight" or (v660.phase == "launch" or (v660.phase == "scored" or v660.phase == "missed"))) then
                    v661.wasWindup = false
                    v678 = v_u_7.drawAt(v660.plan, v642)
                    v664 = true
                elseif v660.frozen then
                    v678 = v660.frozen
                end
            else
                v678 = v_u_488(v665, v642)
                if v660.phase == "windup" and v660.windup then
                    local v679
                    v678, v679 = v_u_515(v661, v660, v665, v678, v642)
                    local v680 = (v642 - v660.windup.t0) / v_u_5.Shot.WindUp * 3.141592653589793 * 4
                    local v681 = math.sin(v680) * 0.5 + 0.5
                    v662 = v662:Lerp(v_u_5.Colours.WindUpFlash, v681 * 0.8)
                    v661.wasWindup = true
                else
                    if v661.wasWindup and (v660.phase == "hold" and v660.lastPos) then
                        v661.fakeFrom = v660.lastPos
                        v661.fakeT = v642
                    end
                    v661.wasWindup = false
                    if v661.fakeT and v642 - v661.fakeT < v_u_29.SwirlTime then
                        local v682 = (v642 - v661.fakeT) / v_u_29.SwirlTime
                        local v683 = 1 - (1 - v682) * (1 - v682)
                        local v684 = v_u_18.keepers[v665]
                        local v685
                        if v684 then
                            if v684.kind == "bot" then
                                v685 = v_u_376[v665]
                                if v685 then
                                    v685 = v685.model
                                end
                            else
                                v685 = v_u_1:GetPlayerByUserId(v684.userId)
                                if v685 then
                                    v685 = v685.Character
                                end
                            end
                        else
                            v685 = nil
                        end
                        if v685 then
                            v685 = v685:FindFirstChild("HumanoidRootPart")
                        end
                        if not (v685 and v685:IsA("BasePart")) then
                            v685 = nil
                        end
                        local v686 = not v685 and Vector3.new(1, 0, 0) or v685.CFrame.RightVector
                        local v687 = 6.283185307179586 * v682
                        local v688 = v_u_29.SwirlRadius * (1 - v683)
                        v678 = v661.fakeFrom:Lerp(v678, v683) + v686 * (math.sin(v687) * v688) + Vector3.new(0, 1, 0) * ((1 - math.cos(v687)) * 0.5 * v688)
                    end
                end
            end
        else
            v678 = v660.windup.from
            local v689 = (v642 - v660.windup.t0) / v_u_5.Shot.WindUp * 3.141592653589793 * 4
            local v690 = math.sin(v689) * 0.5 + 0.5
            v662 = v662:Lerp(v_u_5.Colours.WindUpFlash, v690 * 0.8)
        end
        if v678 then
            local v691 = v_u_22.draw(v659, v660, v661.model, v678, v642)
            v_u_23.ball(v661.model, v660)
            local v692 = v_u_24.ball(v661.model, v660, v678, v642)
            v660.lastPos = v678
            local v693 = v661.spin or CFrame.identity
            local v694, v695, v696, v697, v698, v699, v700, v701
            if v692 then
                local v702 = v692.spin
                if typeof(v702) == "CFrame" then
                    v693 = v692.spin
                elseif v664 and v661.spinFrom then
                    v694 = v678 - v661.spinFrom
                    v695 = v694.Magnitude
                    if v695 > 0.0001 and v695 < v_u_5.Ball.SpinJump then
                        v696 = v694.Z
                        v697 = -v694.X
                        v698 = Vector3.new(v696, 0, v697)
                        if v698.Magnitude > 0.0001 then
                            v699 = v695 * v_u_5.Ball.SpinPerStud
                            v700 = v_u_5.Ball.SpinMaxStep
                            v701 = math.min(v699, v700)
                            v693 = CFrame.fromAxisAngle(v698.Unit, v701) * v693
                        end
                    end
                end
            elseif v664 and v661.spinFrom then
                v694 = v678 - v661.spinFrom
                v695 = v694.Magnitude
                if v695 > 0.0001 and v695 < v_u_5.Ball.SpinJump then
                    v696 = v694.Z
                    v697 = -v694.X
                    v698 = Vector3.new(v696, 0, v697)
                    if v698.Magnitude > 0.0001 then
                        v699 = v695 * v_u_5.Ball.SpinPerStud
                        v700 = v_u_5.Ball.SpinMaxStep
                        v701 = math.min(v699, v700)
                        v693 = CFrame.fromAxisAngle(v698.Unit, v701) * v693
                    end
                end
            end
            if v693 ~= v661.spin then
                for _, v703 in v661.trailAtts do
                    v703.a.Position = v693:VectorToObjectSpace(v703.up)
                end
            end
            v661.spin = v693
            v661.spinFrom = v678
            v661.model:PivotTo(CFrame.new(v678) * v693)
            v661.ball.Color = v662
            v661.model.Parent = v_u_38
            local v704
            if v660.phase == "flight" and (v660.planKind == "kick" and v660.plan ~= nil) then
                v704 = v_u_7.leftAt(v660.plan) <= v642
            else
                v704 = false
            end
            local v705 = v704 and (v691 and not v663)
            if v705 then
                if v692 then
                    v692 = v692.trail == false
                end
                v705 = not v692
            end
            if v704 and v661.trailKick ~= v660.plan.id then
                v661.trailKick = v660.plan.id
                local v706
                if v660.style == "power" then
                    local v707 = v660.plan.swing
                    if v707 then
                        v707 = v_u_24.on()
                    end
                    v706 = not v707
                else
                    v706 = false
                end
                v661.trailPower = v706
                v661.trail:Clear()
                v661.core:Clear()
                v661.mid:Clear()
                v_u_196(v661, v660)
                v661.trailColour = nil
            end
            if v661.trailPower then
                v662 = v_u_5.Powers.Colour
            end
            if v705 and (v661.trailColour ~= v662 or v661.trailRamp ~= (v661.trailPower == true)) then
                v661.trailColour = v662
                v661.trailRamp = v661.trailPower == true
                local v708 = v661.trail
                local v709
                if v661.trailPower then
                    v709 = v_u_153(v_u_117.Power.Fire.Ramp)
                else
                    v709 = ColorSequence.new(v662:Lerp(Color3.new(1, 1, 1), v_u_117.Blade.Pale), v662)
                end
                v708.Color = v709
            end
            v661.trail.Enabled = v705
            v661.core.Enabled = v705
            local v710 = v661.mid
            if v705 then
                v705 = v661.trailPower == true
            end
            v710.Enabled = v705
        else
            v_u_24.ballGone(v661.model)
            v661.model.Parent = nil
        end
        local v711 = v660.windup
        if v663 or v660.phase ~= "hold" and v660.phase ~= "windup" or ((v660.clock or 0) <= 0 or v711 and (v711.volley or v711.power)) then
            v661.clockGui.Enabled = false
        else
            local v712 = v660.holdStart + v660.clock - v642
            local v713 = math.max(v712, 0)
            v661.clockGui.Enabled = true
            local v714
            if v_u_18.isMine(v660.holder) then
                v714 = nil
            else
                v714 = v660.holder
                if v714 then
                    local v715 = v660.holder
                    local v716 = v_u_18.keepers[v715]
                    if v716 then
                        if v716.kind == "bot" then
                            v714 = v_u_376[v715]
                            if v714 then
                                v714 = v714.model
                            end
                        else
                            v714 = v_u_1:GetPlayerByUserId(v716.userId)
                            if v714 then
                                v714 = v714.Character
                            end
                        end
                    else
                        v714 = nil
                    end
                end
                if v714 then
                    v714 = v714:FindFirstChild("Head")
                end
            end
            v661.clockGui.Adornee = v714
            local v717 = v661.clockGui
            local v718
            if v_u_18.isMine(v660.holder) then
                v718 = v_u_5.Shot.HoldClockMine
            elseif v714 then
                v718 = v_u_5.Shot.HoldClockHead
            else
                v718 = v_u_5.Shot.HoldClockOther
            end
            v717.StudsOffset = v718
            local v719 = v661.clockGui
            local v720
            if v714 then
                v720 = Vector2.new(0, v_u_5.Shot.HoldClockLift)
            else
                v720 = Vector2.zero
            end
            v719.SizeOffset = v720
            local v721 = math.ceil(v713)
            if v661.clockShown ~= v721 then
                v661.clockShown = v721
                v661.clockText.Text = tostring(v721)
                local v722 = v661.clockText
                local v723
                if v713 < 1 then
                    v723 = v_u_110
                else
                    v723 = v_u_111
                end
                v722.TextColor3 = v723
            end
        end
        local v724 = nil
        local v725 = nil
        if v663 then
            local v726 = v661.line
            if v726.on then
                v726.on = false
                v726.group.Parent = nil
            end
            v661.plate.Parent = nil
        else
            v724, v725 = v_u_558(v661, v660, v642, p641, v650, v649)
        end
        local v727 = v660.volley
        if v663 or (not v727 or (not v727.from or (not v727.to or (v727.to - v727.from).Magnitude <= 0.05))) then
            local v728 = v661.volleyLine
            if v728.on then
                v728.on = false
                v728.group.Parent = nil
            end
        else
            v661.volleyFlow = v661.volleyFlow + p641 * (v_u_39.TickSpeed * 1)
            local v729 = v_u_39.Gap / (v727.to - v727.from).Magnitude
            local v730 = math.min(v729, 1)
            v_u_109(v661.volleyLine, v727.from, v727.to, v730, 1, v_u_6.colour(v727.heat or v660.heat), v661.volleyFlow, nil)
        end
        if not v724 then
            continue
        end
        v656 = v724
        v655 = v725 or v655
    end
    if v650 and v656 then
        local v731 = v_u_371
        local v732 = v650.boxHalfWidth * 2
        local v733 = v650.boxDepth
        v731.Size = Vector3.new(v732, 0.03, v733)
        local v734 = v_u_371
        local v735 = v_u_8.toWorld(v650, 0, 0.31, v650.boxDepth / 2)
        local v736 = v650.look
        v734.CFrame = CFrame.lookAt(v735, v735 + v736)
        v_u_371.Color = v656
        v_u_371.Transparency = v_u_39.BoxGlow
        v_u_371.Parent = v_u_38
    else
        v_u_371.Parent = nil
    end
    if v650 and (v656 and v655) then
        v_u_374.CFrame = CFrame.new(v655.X, v650.origin.Y + 0.36, v655.Z)
        v_u_375.Color3 = v656
        v_u_375.Transparency = v_u_39.EntryRing
        v_u_375.Visible = true
    else
        v_u_375.Visible = false
    end
    local v737 = v_u_34
    if not (v650 and v656) then
        v655 = nil
    end
    v737.finishAt = v655
    v_u_34.finishColour = v656
    local v738 = v_u_34
    local v739
    if v650 then
        v739 = v650.origin.Y + 0.36
    else
        v739 = nil
    end
    v738.finishGround = v739
    local v740 = v_u_18.myBall()
    local v741 = v_u_34.aimInfo
    if v741 then
        v741 = v_u_34.aimInfo()
    end
    local v742
    if v_u_34.reticleOn == nil then
        v742 = false
    else
        v742 = v_u_34.reticleOn()
    end
    if v740 then
        v_u_640 = v740.heat
    end
    if v742 then
        v_u_366(v741, v649, v_u_640, v642, p641)
        v_u_236.Enabled = true
    elseif v_u_236.Enabled then
        v_u_236.Enabled = false
    end
    if v742 and v741 then
        v_u_233.CFrame = CFrame.lookAt(v741.point + v741.look * 0.05, v741.point + v741.look)
        v_u_234.Visible = true
    else
        v_u_234.Visible = false
    end
    for v743, v744 in v_u_376 do
        local v745 = v_u_34.hidden[v743] == true and true or v_u_34.blown[v743] == true
        if v745 ~= (v744.hiddenTag ~= nil) then
            local v746
            if v744.tag then
                v746 = v744.tag.Parent
            else
                v746 = nil
            end
            if v745 then
                local v747
                if v746 == nil then
                    v747 = false
                else
                    v747 = v746.Enabled
                end
                v744.hiddenTag = v747
                if v746 then
                    v746.Enabled = false
                end
            else
                if v746 then
                    v746.Enabled = v744.hiddenTag == true
                end
                v744.hiddenTag = nil
            end
            for _, v748 in v744.model:GetDescendants() do
                if not (v748:IsA("BasePart") or v748:IsA("Decal")) then
                    continue
                end
                v748.LocalTransparencyModifier = v745 and 1 or 0
            end
        end
        if v745 then
            continue
        end
        v_u_455(v743, v744, v642)
        v_u_461(v744)
    end
    v_u_636(false)
end
function v_u_34.rigOf(p750) -- name: rigOf
    -- upvalues: (copy) v_u_376
    local v751 = v_u_376[p750]
    if v751 then
        return v751.model
    else
        return nil
    end
end
function v_u_34.start() -- name: start
    -- upvalues: (copy) v_u_18, (copy) v_u_429, (copy) v_u_26, (copy) v_u_27, (copy) v_u_639, (copy) v_u_2, (copy) v_u_749, (copy) v_u_34, (copy) v_u_235
    v_u_18.on("snapshot", v_u_429)
    v_u_18.on("forget", v_u_429)
    v_u_26.onRig(v_u_429)
    v_u_27.onReady(v_u_429)
    workspace:GetAttributeChangedSignal("GloveSize"):Connect(v_u_429)
    workspace.DescendantAdded:Connect(v_u_639)
    for _, v752 in workspace:GetDescendants() do
        v_u_639(v752)
    end
    v_u_2.RenderStepped:Connect(v_u_749)
    v_u_2:BindToRenderStep("HussReticle", Enum.RenderPriority.Camera.Value + 2, function()
        -- upvalues: (ref) v_u_34, (ref) v_u_235
        if v_u_34.reticlePoint then
            v_u_235.WorldPosition = v_u_34.reticlePoint()
        end
    end)
end
return v_u_34
