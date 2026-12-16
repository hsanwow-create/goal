local v_u_1 = require(script.Parent.Config)
local v_u_2 = require(script.Parent.Arena)
local v_u_3 = require(script.Parent.BallPath)
local v_u_4 = require(script.Parent.Heat)
local v_u_5 = require(script.Parent.Shot)
local v_u_6 = require(script.Parent.Reach)
local v_u_38 = {
    ["meetPlan"] = function(p7, p8) -- name: meetPlan
        -- upvalues: (copy) v_u_2, (copy) v_u_3
        local v9 = v_u_2.judgeU(p7, p8.from, p8.to)
        local v10 = p8.t0 + v9 * p8.flight
        return v_u_3.positionAt(p8, v10), v10
    end,
    ["meetLine"] = function(p11, p12, p13, p14, p15) -- name: meetLine
        -- upvalues: (copy) v_u_2, (copy) v_u_5, (copy) v_u_4
        local v16 = v_u_2.judgeU(p11, p12, p13)
        return p12:Lerp(p13, v16), p14 + v_u_5.leaveAt(nil) + v16 * v_u_4.flight(p15)
    end,
    ["touch"] = function(p17, p18, p19, p20, p21, p22) -- name: touch
        -- upvalues: (copy) v_u_3
        local v23, v24 = v_u_3.closestXZ(p17, p18, p19)
        if p21 < v23 then
            return false, v24
        else
            local v25 = p17.Y - p20
            local v26 = p18.Y - p20
            if v25 + (v26 - v25) * v24 <= p22 then
                return true, v24
            else
                local v27 = p18.X - p17.X
                local v28 = p18.Z - p17.Z
                local v29 = Vector3.new(v27, 0, v28).Magnitude
                if v29 < 1e-6 or v25 == v26 then
                    return false, v24
                else
                    local v30 = p21 * p21 - v23 * v23
                    local v31 = math.max(v30, 0)
                    local v32 = math.sqrt(v31) / v29
                    local v33 = v24 - v32
                    local v34 = math.max(v33, 0)
                    local v35 = v24 + v32
                    local v36 = math.min(v35, 1)
                    local v37 = (p22 - v25) / (v26 - v25)
                    if v26 < v25 then
                        return v37 <= v36, math.max(v37, v34)
                    else
                        return v34 <= v37, math.min(v37, v36)
                    end
                end
            end
        end
    end
}
local function v_u_47(p39, p40, p41, p42, p43) -- name: touches
    -- upvalues: (copy) v_u_38
    local v44 = p39(0)
    for v45 = 1, 96 do
        local v46 = p39(v45 / 96)
        if v_u_38.touch(v44, v46, p40, p41, p42, p43) then
            return true
        end
        v44 = v46
    end
    return false
end
function v_u_38.lit(p48, p49, p50, p51) -- name: lit
    -- upvalues: (copy) v_u_6, (copy) v_u_47
    local v52, v53 = v_u_6.standing(p51)
    return v_u_47(p48, p49, p50, v52, v53)
end
function v_u_38.connects(p54, p55, p56, p57, p58) -- name: connects
    -- upvalues: (copy) v_u_6, (copy) v_u_47
    local v59 = v_u_6.volleyKind(p55)
    if v59 then
        local v60, v61 = v_u_6.jump(p58)
        if v_u_47(p54, p56, p57, v60, v61) then
            return true, v59
        else
            return false, nil
        end
    else
        return false, nil
    end
end
function v_u_38.planFrom(p_u_62, p63) -- name: planFrom
    -- upvalues: (copy) v_u_3, (copy) v_u_1
    local v64 = p_u_62.t0
    local v_u_65 = math.max(p63, v64)
    local v66 = v_u_3.arrival(p_u_62) + v_u_1.Net.CatchSlack
    local v_u_67 = math.max(v_u_65, v66)
    return function(p68)
        -- upvalues: (ref) v_u_3, (copy) p_u_62, (copy) v_u_65, (copy) v_u_67
        return v_u_3.positionAt(p_u_62, v_u_65 + (v_u_67 - v_u_65) * p68)
    end
end
function v_u_38.line(p_u_69, p_u_70, p_u_71) -- name: line
    return function(p72)
        -- upvalues: (copy) p_u_69, (copy) p_u_70, (copy) p_u_71
        local v73 = p_u_69:Lerp(p_u_70, p72)
        if p_u_71 then
            v73 = v73 + p_u_71 * (p72 * (1 - p72))
        end
        return v73
    end
end
return v_u_38
