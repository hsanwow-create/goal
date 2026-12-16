local v_u_1 = require(script.Parent.Config)
local v_u_34 = {
    ["colours"] = function() -- name: colours
        -- upvalues: (copy) v_u_1
        return #v_u_1.Heat.Flight
    end,
    ["cap"] = function() -- name: cap
        -- upvalues: (copy) v_u_1
        return v_u_1.Heat.Rally.Kicks - 1
    end,
    ["tier"] = function(p2) -- name: tier
        -- upvalues: (copy) v_u_34, (copy) v_u_1
        local v3 = p2 * v_u_34.colours() / v_u_1.Heat.Rally.Kicks
        local v4 = math.floor(v3) + 1
        local v5 = v_u_34.colours
        return math.clamp(v4, 1, v5())
    end,
    ["flight"] = function(p6) -- name: flight
        -- upvalues: (copy) v_u_1
        local v7 = v_u_1.Heat.Flight
        local v8 = v7[1]
        local v9 = v7[#v7] / v7[1]
        local v10 = v_u_1.Heat.Rally.Kicks - 1
        local v11 = math.clamp(p6, 0, v10)
        local v12 = v_u_1.Heat.Rally.Kicks - 1
        return v8 * v9 ^ (v11 / math.max(v12, 1))
    end,
    ["colour"] = function(p13) -- name: colour
        -- upvalues: (copy) v_u_34, (copy) v_u_1
        return v_u_34.blend(v_u_1.Heat.Colours, p13)
    end,
    ["blend"] = function(p14, p15) -- name: blend
        -- upvalues: (copy) v_u_1
        local v16 = v_u_1.Heat.Rally.Kicks - 1
        local v17 = math.clamp(p15, 0, v16)
        local v18 = v_u_1.Heat.Rally.Kicks - 1
        local v19 = v17 / math.max(v18, 1) * (#p14 - 1) + 1
        local v20 = math.floor(v19)
        local v21 = #p14 - 1
        local v22 = math.min(v20, v21)
        return p14[v22]:Lerp(p14[v22 + 1], v19 - v22)
    end,
    ["name"] = function(p23) -- name: name
        -- upvalues: (copy) v_u_1, (copy) v_u_34
        return v_u_1.Heat.Names[v_u_34.tier(p23)]
    end,
    ["afterCatch"] = function(p24, _, p25) -- name: afterCatch
        -- upvalues: (copy) v_u_1, (copy) v_u_34
        local v26 = p24 + (p25 or v_u_1.Heat.CatchSteps)
        local v27 = v_u_34.cap
        return math.min(v26, v27())
    end,
    ["afterVolley"] = function(p28, p29) -- name: afterVolley
        -- upvalues: (copy) v_u_34
        return v_u_34.afterCatch(p28, false, p29)
    end,
    ["afterFake"] = function(p30) -- name: afterFake
        -- upvalues: (copy) v_u_34, (copy) v_u_1
        local v31 = v_u_34.cap
        local v32 = math.min(p30, v31()) - v_u_1.Heat.Rally.FakeSteps
        return math.max(0, v32)
    end,
    ["overtimeStart"] = function() -- name: overtimeStart
        -- upvalues: (copy) v_u_1, (copy) v_u_34
        local v33 = v_u_1.Heat.Rally.Kicks / v_u_34.colours()
        return math.ceil(v33)
    end
}
return v_u_34
