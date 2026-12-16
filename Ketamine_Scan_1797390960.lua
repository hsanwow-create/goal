local v_u_1 = game:GetService("RunService")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("Players")
local v4 = v2:WaitForChild("Shared")
local v_u_5 = require(v4.Config)
local v_u_6 = require(v4.Arena)
local v_u_7 = require(v4.Heat)
local v_u_8 = require(v4.Shop)
local v_u_9 = require(v4.Looks)
local v_u_10 = require(script.Parent.Sfx)
local v_u_11 = require(script.Parent.GoalAnim)
local v_u_12 = require(script.Parent.State)
local v_u_13 = require(script.Parent.Camera)
local v_u_14 = require(script.Parent.View)
local v_u_15 = require(script.Parent.StandIn)
local v_u_16 = require(script.Parent.GoalKnock)
local v_u_17 = require(script.Parent.RealFx)
local v_u_18 = v_u_5.GoalCam
local v19 = {}
local v_u_35 = {
    ["on"] = function(p20) -- name: on
        -- upvalues: (copy) v_u_18, (copy) v_u_12, (copy) v_u_13
        local v21 = v_u_18.On and (p20 ~= nil and (v_u_12.role == "keeper" and v_u_12.isMyMatch(p20)))
        if v21 then
            if v_u_12.practice == 0 then
                v21 = v_u_13.override == nil
            else
                v21 = false
            end
        end
        return v21
    end,
    ["shot"] = function(p22) -- name: shot
        -- upvalues: (copy) v_u_6, (copy) v_u_18
        local v23 = v_u_6.toWorld(p22, 0, v_u_18.Up, v_u_18.Out)
        local v24 = v_u_6.toWorld
        local v25 = v_u_18.Up
        local v26 = v_u_18.Out
        local v27 = v_u_18.Tilt
        local v28 = math.rad(v27)
        local v29 = v24(p22, 0, v25 + v26 * math.tan(v28), 0)
        return CFrame.lookAt(v23, v29)
    end,
    ["fov"] = function(p30) -- name: fov
        -- upvalues: (copy) v_u_18
        local v31 = (p30.goalHalfWidth + v_u_18.FitMargin) / (v_u_18.Out * v_u_18.FitAspect)
        local v32 = v_u_18.Fov
        local v33 = math.atan(v31)
        local v34 = math.deg(v33) * 2
        return math.max(v32, v34)
    end
}
for v36, v37 in v_u_18.Blast do
    local v38 = table.clone(v37)
    v38.Z = v_u_18.BlastZ + (v37.Z or 0)
    v19[v36] = v38
end
v_u_17.define("starBlast", v19)
function v_u_35.burstAt(p39, p40) -- name: burstAt
    -- upvalues: (copy) v_u_18, (copy) v_u_17
    local v41 = p39.Position + Vector3.new(0, 1, 0) * v_u_18.BlastUp
    local v42 = -p39.XVector
    v_u_17.stop("starBlast")
    v_u_17.play("starBlast", v41, v42, v_u_17.heatOf(p40))
    return true
end
function v_u_35.burstStop() -- name: burstStop
    -- upvalues: (copy) v_u_17
    v_u_17.stop("starBlast")
end
local v_u_43 = nil
local v_u_44 = nil
local function v_u_50() -- name: step
    -- upvalues: (ref) v_u_43, (copy) v_u_17, (copy) v_u_18, (copy) v_u_13, (copy) v_u_35, (copy) v_u_14, (copy) v_u_12, (copy) v_u_16, (ref) v_u_44
    local v45 = v_u_43
    if v45 then
        local v46 = os.clock() - v45.t0
        if not (v45.own or v45.fired) then
            v45.fired = true
            v_u_17.play("starBlast", v45.burstPos, v45.burstToward, v_u_17.heatOf(v45.colour))
        end
        if not v45.cutIn and v_u_18.CutIn <= v46 then
            v45.cutIn = true
            v_u_13.fixed("goal", {
                ["cframe"] = nil,
                ["fov"] = nil,
                ["cut"] = "hard",
                ["cframe"] = v_u_35.shot(v45.seat),
                ["fov"] = v_u_35.fov(v45.seat)
            })
        end
        if v45.cutIn and v_u_13.fixedOwner() ~= "goal" then
            v_u_14.ownGoalShown = false
        else
            local v47 = v_u_14
            local v48 = v45.mine
            if v48 then
                v48 = v45.cutIn
            end
            v47.ownGoalShown = v48
        end
        if v_u_18.Hold <= v46 and not v45.released then
            if v45.ends == nil then
                local v49 = not v45.preview
                if v49 then
                    if v_u_12.phase == "over" or v_u_12.golden == true then
                        v49 = true
                    elseif v_u_12.endsAt == nil or v_u_12.endsAt <= 0 then
                        v49 = false
                    else
                        v49 = workspace:GetServerTimeNow() >= v_u_12.endsAt - 0.05
                    end
                end
                v45.ends = v49
            end
            if not v45.ends or (v_u_18.EndHold <= v46 or v_u_13.fixedOwner() ~= "goal") then
                v45.released = true
                if v_u_43 ~= v45 then
                    return
                end
                v_u_43 = nil
                v_u_14.ownGoalShown = false
                v_u_16.stop()
                v_u_13.release("goal")
                if v_u_44 then
                    v_u_44:Disconnect()
                    v_u_44 = nil
                end
            end
        end
    end
end
function v_u_35.blastOf(p51) -- name: blastOf
    -- upvalues: (copy) v_u_12, (copy) v_u_8, (copy) v_u_15, (copy) v_u_9, (copy) v_u_3
    local v52
    if p51 then
        v52 = v_u_12.keepers[p51]
    else
        v52 = p51
    end
    if v52 then
        local v53 = v_u_15.of(p51)
        if v53 then
            return v_u_8.blastOf(v_u_15.kit(v53, "blast")), v_u_15.kit(v53, "glove")
        elseif v52.kind == "bot" then
            if v_u_12.tutorial then
                return v_u_8.BLAST, nil
            end
            local _, v54 = v_u_8.botLook(p51)
            return v_u_8.botBlast(p51, v_u_9.ready), v54
        else
            local v55
            if v52.userId then
                v55 = v_u_3:GetPlayerByUserId(v52.userId)
            else
                v55 = nil
            end
            if v55 then
                local v56 = v55:GetAttribute("EquipGlove")
                local v57 = v_u_8.blastOf(v55:GetAttribute("EquipBlast"))
                if type(v56) == "string" then
                    return v57, v56
                else
                    return v57, nil
                end
            else
                return v_u_8.BLAST, nil
            end
        end
    else
        return v_u_8.BLAST, nil
    end
end
function v_u_35.play(p58, p59, p60, p61, p62, p63, p64, p65) -- name: play
    -- upvalues: (copy) v_u_8, (copy) v_u_11, (copy) v_u_10, (copy) v_u_6, (copy) v_u_5, (copy) v_u_18, (ref) v_u_43, (copy) v_u_16, (ref) v_u_44, (copy) v_u_1, (copy) v_u_50
    local v66
    if p62 == nil or p62 == v_u_8.BLAST then
        v66 = false
    else
        v66 = v_u_11.can(p62)
    end
    if v66 then
        v_u_11.play(p62, v_u_11.frameOf(p58), p63)
        v_u_10.play((("blast%*"):format(p62)))
    end
    local v67 = v_u_6.toWorld(p58, 0, 0, -(v_u_5.Arena.GoalDepth + v_u_18.Behind))
    local v68 = CFrame.fromMatrix(v67, -p58.look, Vector3.new(0, 1, 0))
    local v69 = v68.Position + Vector3.new(0, 1, 0) * v_u_18.BlastUp
    local v70 = -v68.XVector
    v_u_43 = {
        ["t0"] = nil,
        ["seat"] = nil,
        ["colour"] = nil,
        ["mine"] = nil,
        ["fired"] = false,
        ["own"] = nil,
        ["cutIn"] = false,
        ["released"] = false,
        ["ends"] = nil,
        ["preview"] = nil,
        ["burstPos"] = nil,
        ["burstToward"] = nil,
        ["t0"] = os.clock(),
        ["seat"] = p58,
        ["colour"] = p59,
        ["mine"] = p60,
        ["own"] = v66,
        ["preview"] = p61 == true,
        ["burstPos"] = v69,
        ["burstToward"] = v70
    }
    v_u_16.blow(p64, p58, p59, p65)
    if not v_u_44 then
        v_u_44 = v_u_1.RenderStepped:Connect(v_u_50)
    end
    v_u_50()
end
function v_u_35.start() -- name: start
    -- upvalues: (copy) v_u_17, (copy) v_u_16, (copy) v_u_12, (copy) v_u_35, (copy) v_u_7, (copy) v_u_11, (copy) v_u_6, (copy) v_u_5, (copy) v_u_3, (copy) v_u_8
    v_u_17.preload({ "starBlast" })
    require(script.Parent.GoalFx).preload()
    v_u_16.preload()
    v_u_12.on("goal", function(p71, p72)
        -- upvalues: (ref) v_u_35, (ref) v_u_12, (ref) v_u_7
        if v_u_35.on(p72) then
            local v73 = v_u_12.seatOf(p71.conceder)
            local v74 = v_u_12.balls[p71.ball]
            if v73 and v74 then
                local v75, v76 = v_u_35.blastOf(p71.scorer)
                local v77
                if v74.plan then
                    v77 = v74.plan.to
                else
                    v77 = nil
                end
                v_u_35.play(v73, v_u_7.colour(v74.heat), v_u_12.onMySide(p71.conceder), false, v75, v76, p71.conceder, v77)
            end
        else
            return
        end
    end)
    v_u_12.on("snapshot", function(_, p78)
        -- upvalues: (ref) v_u_35, (ref) v_u_12, (ref) v_u_11
        if v_u_35.on(p78) then
            for _, v79 in v_u_12.ring do
                if not v_u_12.seatOf(v79) then
                    continue
                end
                local v80, v81 = v_u_35.blastOf(v79)
                v_u_11.prepare(v80, v81)
            end
        end
    end)
    local v_u_82 = require(script.Parent.Admin)
    if v_u_82.on() then
        local function v_u_97(p83) -- name: preview
            -- upvalues: (copy) v_u_82, (ref) v_u_12, (ref) v_u_6, (ref) v_u_5, (ref) v_u_3, (ref) v_u_35
            v_u_82.close()
            local v84 = nil
            local v85 = v_u_12.keepers[v_u_12.myId]
            local v86
            if v_u_12.role == "keeper" then
                v86 = v_u_12.seatOf(v_u_12.myId)
            else
                v86 = false
            end
            if v85 and (v86 and v85.pitch) then
                v84 = v_u_6.pitchSeat(v85.pitch, 3 - v86.index)
            end
            local v87 = v84 or v_u_6.pitchSeat(1, 2)
            local v88 = v_u_5.Heat.Colours[2]
            local v89 = v_u_6.toWorld(v87, -6, 2, 0)
            require(script.Parent.GoalFx).play(v87, v89, v88)
            local v90 = v_u_3.LocalPlayer:GetAttribute("EquipGlove")
            local v91 = nil
            for v92, v93 in v_u_12.keepers do
                if v93.pitch ~= v87.n or v93.seat ~= v87.index then
                    continue
                end
                v91 = v92
            end
            local v94 = v_u_35.play
            local v95 = false
            local v96 = true
            if type(v90) ~= "string" then
                v90 = nil
            end
            v94(v87, v88, v95, v96, p83, v90, v91, v89)
            return nil
        end
        v_u_82.add("PREVIEWS", "GOAL CAM", function()
            -- upvalues: (copy) v_u_97
            return v_u_97(nil)
        end)
        for _, v_u_98 in v_u_8.Blasts do
            if v_u_98.id == v_u_8.BLAST then
                continue
            end
            v_u_82.add("PREVIEWS", ("FX %*"):format((string.upper(v_u_98.name))), function()
                -- upvalues: (copy) v_u_97, (copy) v_u_98
                return v_u_97(v_u_98.id)
            end)
        end
    end
end
return v_u_35
