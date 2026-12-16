local v_u_1 = game:GetService("RunService")
local v2 = game:GetService("ReplicatedStorage"):WaitForChild("Shared")
local v_u_3 = require(v2.Config)
local v_u_4 = require(v2.Heat)
local v_u_5 = require(v2.BallPath)
local v_u_6 = require(v2.Arena)
local v_u_7 = require(v2.Shot)
local v_u_8 = require(script.Parent.State)
local v_u_9 = require(script.Parent.CatchFx)
local v_u_10 = require(script.Parent.HitFx)
local v_u_11 = require(script.Parent.RealFx)
local v_u_12 = require(script.Parent.GoalFx)
local v_u_13 = require(script.Parent.Sfx)
local v_u_14 = v_u_3.StrikeFx
local v_u_15 = {}
local v_u_16 = Instance.new("Folder")
v_u_16.Name = "StrikeFx"
function v_u_15.strike(p17, p18, p19, p20) -- name: strike
    -- upvalues: (copy) v_u_11
    v_u_11.play("kick", p17, p18, p19, v_u_11.kickScale(p19, p20))
end
function v_u_15.volley(p21, p22, p23, p24) -- name: volley
    -- upvalues: (copy) v_u_10
    v_u_10.play(p24 ~= "knee" and p24 ~= "high" and "low" or p24, p21, p23, {
        ["dir"] = p22
    })
end
local v_u_25 = {}
local v_u_26 = {
    ["net"] = {}
}
local function v_u_31(p27) -- name: ringFrame
    local v28 = Instance.new("Frame")
    v28.AnchorPoint = Vector2.new(0.5, 0.5)
    v28.Position = UDim2.fromScale(0.5, 0.5)
    v28.BackgroundTransparency = 1
    local v29 = Instance.new("UICorner")
    v29.CornerRadius = UDim.new(0.5, 0)
    v29.Parent = v28
    local v30 = Instance.new("UIStroke")
    v30.Thickness = 4
    v30.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    v30.Parent = v28
    v28.Parent = p27
    return v28
end
local function v_u_38(p32) -- name: newRing
    -- upvalues: (copy) v_u_31
    local v33 = Enum.PartType.Block
    local v34 = Color3.new(1, 1, 1)
    local v35 = Instance.new("Part")
    v35.Name = "RingAnchor"
    v35.Shape = v33
    v35.Size = Vector3.new(4, 4, 0.05)
    v35.Color = v34
    v35.Material = Enum.Material.Neon
    v35.Anchored = true
    v35.CanCollide = false
    v35.CanQuery = false
    v35.CanTouch = false
    v35.CastShadow = false
    v35.Transparency = 1
    local v36 = {}
    local v37 = Instance.new("SurfaceGui")
    v37.Face = Enum.NormalId.Front
    v37.LightInfluence = 0
    v37.CanvasSize = Vector2.new(200, 200)
    v37.Adornee = v35
    v37.Parent = v35
    v36[1] = v_u_31(v37)
    v36[2] = v_u_31(v37)
    v36[3] = v_u_31(v37)
    return {
        ["anchor"] = nil,
        ["gui"] = nil,
        ["rings"] = nil,
        ["t0"] = 0,
        ["life"] = 0,
        ["kind"] = nil,
        ["colour"] = nil,
        ["anchor"] = v35,
        ["gui"] = v37,
        ["rings"] = v36,
        ["kind"] = p32,
        ["colour"] = Color3.new(1, 1, 1)
    }
end
local function v_u_46(p39, p40, p41, p42) -- name: showRing
    -- upvalues: (copy) v_u_26, (copy) v_u_38, (copy) v_u_16, (copy) v_u_25
    local v43 = table.remove(v_u_26[p39]) or v_u_38(p39)
    v43.anchor.CFrame = p40
    v43.t0 = workspace:GetServerTimeNow()
    v43.life = p42
    v43.colour = p41
    for _, v44 in v43.rings do
        v44:FindFirstChildOfClass("UIStroke").Color = p41
        v44.Size = UDim2.fromScale(0, 0)
    end
    v43.anchor.Parent = v_u_16
    local v45 = v_u_25
    table.insert(v45, v43)
end
local function v_u_58(p47) -- name: drawRings
    -- upvalues: (copy) v_u_25, (copy) v_u_26
    local v48 = 1
    while v48 <= #v_u_25 do
        local v49 = v_u_25[v48]
        local v50 = (p47 - v49.t0) / v49.life
        if v50 >= 1 then
            v49.anchor.Parent = nil
            table.remove(v_u_25, v48)
            local v51 = v_u_26[v49.kind]
            table.insert(v51, v49)
        else
            for v52, v53 in v49.rings do
                local v54 = v50 * ((#v49.rings - 1) * 0.35 + 1) - (v52 - 1) * 0.35
                local v55 = math.clamp(v54, 0, 1)
                local v56 = (1 - (1 - v55) * (1 - v55)) * 0.75 + 0.25
                v53.Size = UDim2.fromScale(v56, v56)
                local v57 = v53:FindFirstChildOfClass("UIStroke")
                v57.Transparency = v55 <= 0 and 1 or v55
                v57.Thickness = (1 - v55 * 0.6) * 9
            end
            v48 = v48 + 1
        end
    end
end
local v_u_59 = {}
local v_u_60 = {}
local v_u_61 = {}
local v_u_62 = 0
local function v_u_69(p63) -- name: woodHit
    -- upvalues: (copy) v_u_8, (copy) v_u_6, (copy) v_u_7
    local v64 = p63.plan
    local v65 = v_u_8.seatOf(p63.target)
    if v64 and v65 then
        local v66, v67 = v_u_6.toLocal(v65, v64.to)
        local v68 = v_u_7.ending(v66, v67, v65.goalHalfWidth)
        if v_u_7.woodwork(v68) then
            return v64.to, v68
        else
            return nil, nil
        end
    else
        return nil, nil
    end
end
local function v_u_81() -- name: step
    -- upvalues: (ref) v_u_62, (copy) v_u_61, (copy) v_u_8, (copy) v_u_59, (copy) v_u_60, (copy) v_u_5, (copy) v_u_69, (copy) v_u_10, (copy) v_u_13, (copy) v_u_9, (copy) v_u_3, (copy) v_u_58
    local v70 = workspace:GetServerTimeNow()
    v_u_62 = v_u_62 + 1
    if v_u_62 > 3600 then
        v_u_62 = 0
        for v71 in v_u_61 do
            if v_u_8.balls[v71] then
                continue
            end
            v_u_61[v71] = nil
        end
        for v72 in v_u_59 do
            if v_u_8.balls[v72] then
                continue
            end
            v_u_59[v72] = nil
        end
        for v73 in v_u_60 do
            if v_u_8.balls[v73] then
                continue
            end
            v_u_60[v73] = nil
        end
    end
    for _, v74 in v_u_8.balls do
        local v75 = v74.plan
        if not v75 or (v74.planKind ~= "kick" or (v_u_61[v74.id] == v75.id or (not v_u_8.isMyMatch(v74.match) or v74.phase ~= "flight" and (v74.phase ~= "missed" and v74.phase ~= "scored")))) or v_u_5.arrival(v75) > v70 then
            continue
        end
        v_u_61[v74.id] = v75.id
        if v_u_8.caught[v75.id] then
            continue
        end
        local v76, v77 = v_u_69(v74)
        local v78 = v_u_8.seatOf(v74.target)
        if not (v76 and v78) then
            continue
        end
        local v79 = workspace.CurrentCamera.CFrame.Position
        local v80 = {
            ["dir"] = v78.look + (v77 == "bar" and Vector3.new(0, 1, 0) or Vector3.new(0, 0, 0))
        }
        v_u_10.play("wood", v76 + (v79 - v76).Unit * 0.4, 0, v80)
        v_u_13.play("post")
        v_u_9.lightFrame(v74.target, v_u_3.Colours.Woodwork, v76, v_u_3.RealHits.Wood.Light)
    end
    v_u_58(v70)
end
function v_u_15.start() -- name: start
    -- upvalues: (copy) v_u_16, (copy) v_u_10, (copy) v_u_11, (copy) v_u_8, (copy) v_u_59, (copy) v_u_60, (copy) v_u_15, (copy) v_u_3, (copy) v_u_12, (copy) v_u_4, (copy) v_u_5, (copy) v_u_46, (copy) v_u_14, (copy) v_u_9, (copy) v_u_1, (copy) v_u_81
    v_u_16.Parent = workspace
    v_u_10.preload()
    v_u_11.preload()
    v_u_8.on("volley", function(p82)
        -- upvalues: (ref) v_u_59
        v_u_59[p82.ball] = {
            ["keeper"] = p82.keeper,
            ["kind"] = p82.kind
        }
    end)
    v_u_8.on("volleyOff", function(p83)
        -- upvalues: (ref) v_u_59
        v_u_59[p83.ball] = nil
    end)
    v_u_8.on("hold", function(p84)
        -- upvalues: (ref) v_u_59, (ref) v_u_60
        v_u_59[p84.ball] = nil
        v_u_60[p84.ball] = nil
    end)
    v_u_8.on("windup", function(p85, p86)
        -- upvalues: (ref) v_u_8, (ref) v_u_60
        local v87 = v_u_8.isMyMatch(p86)
        if v87 then
            v87 = v_u_8.balls[p85.ball]
        end
        local v88 = v_u_60
        local v89 = p85.ball
        local v90
        if v87 then
            v90 = v87.heat
        else
            v90 = nil
        end
        v88[v89] = v90
    end)
    v_u_8.on("fakeEnd", function(p91, p92)
        -- upvalues: (ref) v_u_60, (ref) v_u_8, (ref) v_u_10
        local v93 = v_u_60[p91.ball]
        v_u_60[p91.ball] = nil
        local v94 = v_u_8.balls[p91.ball]
        if not p91.clock and (v_u_8.isMyMatch(p92) and (v94 and v94.lastPos)) then
            v_u_10.play("fake", v94.lastPos, v93 or p91.heat)
        end
    end)
    v_u_8.on("kick", function(p95, p96)
        -- upvalues: (ref) v_u_59, (ref) v_u_60, (ref) v_u_8, (ref) v_u_15
        local v97 = v_u_59[p95.ball]
        v_u_60[p95.ball] = nil
        if v_u_8.isMyMatch(p96) and p95.plan then
            local v98 = p95.plan.lead
            local v99
            if v98 and v98.from then
                v99 = v98.from
            else
                v99 = p95.plan.from
            end
            local v100
            if v98 and v98.from then
                v100 = p95.plan.from
            else
                v100 = p95.plan.to
            end
            if p95.style == "power" then
                v_u_59[p95.ball] = nil
                return
            elseif v97 and v97.keeper == p95.shooter then
                v_u_59[p95.ball] = nil
                v_u_15.volley(v99, v100 - v99, p95.heat, v97.kind)
            else
                v_u_15.strike(v99, v100 - v99, p95.heat, p95.power or 1)
            end
        else
            return
        end
    end)
    v_u_8.on("goal", function(p101, p102)
        -- upvalues: (ref) v_u_8, (ref) v_u_3, (ref) v_u_12, (ref) v_u_4, (ref) v_u_5, (ref) v_u_46, (ref) v_u_14, (ref) v_u_9
        if v_u_8.isMyMatch(p102) then
            local v103 = v_u_8.seatOf(p101.conceder)
            local v104 = v_u_8.balls[p101.ball]
            local v105
            if v104 then
                v105 = v104.plan
            else
                v105 = v104
            end
            if v103 and v105 then
                if v_u_8.onMySide(p101.conceder) and not require(script.Parent.GoalCam).on(p102) then
                    local v106 = v_u_5.positionAt(v105, v_u_5.arrival(v105) + v105.flight)
                    local v107 = v106.X
                    local v108 = v105.to.Y
                    local v109 = v106.Z
                    local v110 = Vector3.new(v107, v108, v109)
                    v_u_46("net", CFrame.lookAt(v110, v110 + v103.look), v_u_4.colour(v104.heat), v_u_14.GoalRipple)
                else
                    local v111 = v_u_3.GoalKnock.On
                    if v111 then
                        v111 = require(script.Parent.GoalCam).on(p102)
                    end
                    v_u_12.play(v103, v105.to, v_u_4.colour(v104.heat), not v111)
                end
                v_u_9.lightFrame(p101.conceder, Color3.new(1, 1, 1), v105.to, v_u_14.GoalFlash)
            end
        else
            return
        end
    end)
    v_u_1.RenderStepped:Connect(v_u_81)
end
return v_u_15
