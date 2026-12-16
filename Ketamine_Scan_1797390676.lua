local v_u_1 = require(script.Parent.GoalAnims)
local v_u_2 = Color3.fromRGB(214, 255, 47)
local v_u_3 = Color3.fromRGB(30, 40, 70)
local v_u_4 = Color3.fromRGB(255, 255, 255)
local v_u_5 = Color3.fromRGB(140, 146, 158)
local v_u_6 = Color3.fromRGB(228, 220, 200)
local v_u_7 = Color3.fromRGB(255, 250, 230)
local v_u_8 = CFrame.Angles(0, 0, 3.141592653589793) * CFrame.Angles(0, 1.5707963267948966, 0)
local v_u_9 = Color3.fromRGB(236, 255, 170)
local v10 = {
    ["meshes"] = { "Spring" },
    ["images"] = {
        "star",
        "glow",
        "spark",
        "puff"
    }
}
local function v_u_18(p11) -- name: wristZ
    -- upvalues: (copy) v_u_1
    if p11 < 0.05 then
        return -18
    end
    if p11 < 0.24 then
        return -18 + 25.5 * v_u_1.outBack((p11 - 0.05) / 0.19, 2.2)
    end
    if p11 >= 0.95 then
        local v12 = v_u_1.inBack
        local v13 = (p11 - 0.95) / 0.22
        return 7.5 + -25.5 * v12(math.min(1, v13), 1.6)
    end
    local v14 = p11 - 0.24
    local v15 = -v14 * 9
    local v16 = math.exp(v15) * 0.9
    local v17 = v14 * 30
    return v16 * math.sin(v17) + 7.5
end
function v10.build(p_u_19) -- name: build
    -- upvalues: (copy) v_u_5, (copy) v_u_2, (copy) v_u_3, (copy) v_u_4, (copy) v_u_9, (copy) v_u_6, (copy) v_u_7, (copy) v_u_18, (copy) v_u_8
    local v20 = {
        ["mesh"] = "Spring",
        ["colour"] = nil,
        ["material"] = "Metal",
        ["reflect"] = 0.45,
        ["colour"] = v_u_5
    }
    local v_u_21 = p_u_19.part(v20)
    local v_u_22 = p_u_19.glove({
        ["id"] = nil,
        ["side"] = "Right",
        ["fallback"] = nil,
        ["id"] = p_u_19.opts.glove or "",
        ["fallback"] = {
            ["glove"] = v_u_2,
            ["cuff"] = v_u_3
        }
    })
    local v23 = {
        ["Image"] = "glow",
        ["Life"] = nil,
        ["Size"] = nil,
        ["Tr"] = nil,
        ["Tint"] = nil,
        ["Glow"] = 0.12,
        ["Bright"] = 1.4,
        ["Z"] = 2,
        ["Life"] = { 0.3 },
        ["Size"] = {
            { 0, 8 },
            { 0.25, 24 },
            { 1, 26 }
        },
        ["Tr"] = {
            { 0, 0.1 },
            { 1, 1 }
        },
        ["Tint"] = { v_u_4, v_u_9 }
    }
    local v_u_24 = p_u_19.soft(v23)
    local v25 = {
        ["Image"] = "puff",
        ["Life"] = nil,
        ["Size"] = nil,
        ["Tr"] = nil,
        ["Tint"] = nil,
        ["Speed"] = nil,
        ["Spread"] = 90,
        ["Drag"] = 5,
        ["Rot"] = nil,
        ["Spin"] = 60,
        ["Z"] = 1.8,
        ["Life"] = { 0.3, 0.4 },
        ["Size"] = {
            { 0, 2.5 },
            { 1, 6 }
        },
        ["Tr"] = {
            { 0, 0.15 },
            { 0.5, 0.45 },
            { 1, 1 }
        },
        ["Tint"] = { v_u_4, v_u_9 },
        ["Speed"] = { 45, 60 },
        ["Rot"] = { 0, 360 }
    }
    local v_u_26 = p_u_19.soft(v25)
    local v_u_27 = p_u_19.soft({
        ["Image"] = "spark",
        ["Life"] = nil,
        ["Size"] = nil,
        ["Tr"] = nil,
        ["Tint"] = nil,
        ["Speed"] = nil,
        ["Spread"] = 180,
        ["Drag"] = 3,
        ["Gravity"] = 30,
        ["Face"] = "along",
        ["Glow"] = 0.15,
        ["Bright"] = 1.5,
        ["Z"] = 2.2,
        ["Life"] = { 0.4, 0.6 },
        ["Size"] = {
            { 0, 3.2 },
            { 1, 1 }
        },
        ["Tr"] = {
            { 0, 0 },
            { 0.7, 0.1 },
            { 1, 1 }
        },
        ["Tint"] = { v_u_4, v_u_2, Color3.fromRGB(120, 170, 20) },
        ["Speed"] = { 30, 50 }
    })
    local v28 = {
        ["Image"] = "star",
        ["Life"] = nil,
        ["Size"] = nil,
        ["Tr"] = nil,
        ["Tint"] = nil,
        ["Speed"] = nil,
        ["Spread"] = 180,
        ["Drag"] = 2,
        ["Gravity"] = 24,
        ["Rot"] = nil,
        ["Spin"] = 200,
        ["Glow"] = 0.25,
        ["Bright"] = 1.6,
        ["Z"] = 2.4,
        ["Life"] = { 0.4, 0.55 },
        ["Size"] = {
            { 0, 3 },
            { 0.5, 2.2 },
            { 1, 0.4 }
        },
        ["Tr"] = {
            { 0, 0 },
            { 1, 1 }
        },
        ["Tint"] = { v_u_4, v_u_9 },
        ["Speed"] = { 12, 26 },
        ["Rot"] = { 0, 90 }
    }
    local v_u_29 = p_u_19.soft(v28)
    local v30 = {
        ["Image"] = "glow",
        ["Life"] = nil,
        ["Size"] = nil,
        ["Tr"] = nil,
        ["Tint"] = nil,
        ["Speed"] = nil,
        ["Spread"] = 35,
        ["Drag"] = 1.5,
        ["Gravity"] = 28,
        ["Glow"] = 0.3,
        ["Bright"] = 1.8,
        ["Z"] = 2.4,
        ["Life"] = { 0.35, 0.5 },
        ["Size"] = {
            { 0, 0.8 },
            { 1, 0.2 }
        },
        ["Tr"] = {
            { 0, 0 },
            { 0.8, 0.2 },
            { 1, 1 }
        },
        ["Tint"] = { v_u_4, v_u_2 },
        ["Speed"] = { 10, 20 }
    }
    local v_u_31 = p_u_19.soft(v30)
    local v32 = {
        ["Image"] = "spark",
        ["Life"] = nil,
        ["Size"] = 3,
        ["Tr"] = nil,
        ["Tint"] = nil,
        ["Speed"] = nil,
        ["Spread"] = 8,
        ["Face"] = "along",
        ["Glow"] = 0.8,
        ["Z"] = 0.2,
        ["Life"] = { 0.12, 0.16 },
        ["Tr"] = {
            { 0, 0.45 },
            { 1, 1 }
        },
        ["Tint"] = v_u_4,
        ["Speed"] = { 30, 40 }
    }
    local v_u_33 = p_u_19.soft(v32)
    local v34 = {
        ["Image"] = "glow",
        ["Life"] = nil,
        ["Size"] = nil,
        ["Tr"] = nil,
        ["Tint"] = nil,
        ["Glow"] = 1,
        ["Bright"] = 1.6,
        ["Z"] = 0.6,
        ["Life"] = { 0.14 },
        ["Size"] = {
            { 0, 1 },
            { 1, 3.2 }
        },
        ["Tr"] = {
            { 0, 0.1 },
            { 1, 1 }
        },
        ["Tint"] = { v_u_4, v_u_9 }
    }
    local v_u_35 = p_u_19.soft(v34)
    local v36 = {
        ["Image"] = "puff",
        ["Life"] = nil,
        ["Size"] = nil,
        ["Tr"] = nil,
        ["Tint"] = nil,
        ["Speed"] = nil,
        ["Spread"] = 30,
        ["Drag"] = 2.5,
        ["Rise"] = 1.5,
        ["Rot"] = nil,
        ["Spin"] = 40,
        ["Lit"] = 1,
        ["Life"] = { 0.45, 0.6 },
        ["Size"] = {
            { 0, 1.4 },
            { 1, 3.6 }
        },
        ["Tr"] = {
            { 0, 0.35 },
            { 1, 1 }
        },
        ["Tint"] = v_u_6,
        ["Speed"] = { 4, 8 },
        ["Rot"] = { 0, 360 }
    }
    local v_u_37 = p_u_19.soft(v36)
    local v38 = {
        ["Range"] = 22,
        ["Colour"] = nil,
        ["Colour"] = v_u_7
    }
    local v_u_39 = p_u_19.light(v38)
    p_u_19.when(0.2, function()
        -- upvalues: (copy) v_u_24, (copy) v_u_26, (copy) v_u_27, (copy) v_u_29, (copy) v_u_37
        v_u_24:emit(1, Vector3.new(0, 3, 15.475))
        v_u_26:emit(26, Vector3.new(0, 3, 15.475), Vector3.new(0, -1, 0))
        v_u_27:emit(34, Vector3.new(0, 3, 15.475), Vector3.new(0, -1, 0))
        v_u_29:emit(12, Vector3.new(0, 3, 15.475), Vector3.new(0, -1, 0.3))
        for _, v40 in {
            -6,
            -2,
            2,
            6
        } do
            local v41 = v_u_37
            local v42 = Vector3.new(v40, 6.5, 4)
            local v43 = v40 * 0.15
            v41:emit(1, v42, (Vector3.new(v43, 0, 0.4)))
        end
    end)
    for _, v44 in {
        0.125,
        0.375,
        0.625,
        0.875
    } do
        local v45 = 0.3 + 0.56 * v44
        local v46
        if v45 < 0.3 or v45 > 0.92 then
            v46 = 0
        else
            local v47 = (v45 - 0.3) / 0.56
            if v47 >= 1 then
                v46 = 0
            else
                local v48 = v47 * 1.15
                local v49 = 3.141592653589793 * math.min(1, v48)
                local v50 = math.sin(v49) ^ 0.5 * 17
                local v51 = 12.566370614359172 * v47
                v46 = v50 * math.sin(v51)
            end
        end
        local v52 = v45 - 0.05
        local v53
        if v52 < 0.3 or v52 > 0.92 then
            v53 = 0
        else
            local v54 = (v52 - 0.3) / 0.56
            if v54 >= 1 then
                v53 = 0
            else
                local v55 = v54 * 1.15
                local v56 = 3.141592653589793 * math.min(1, v55)
                local v57 = math.sin(v56) ^ 0.5 * 17
                local v58 = 12.566370614359172 * v54
                v53 = v57 * math.sin(v58)
            end
        end
        local v59 = v46 + v53 * 0.8
        local v_u_60 = math.rad(v59)
        local v61
        if v45 < 0.3 or v45 > 0.92 then
            v61 = 0
        else
            local v62 = (v45 - 0.3) / 0.56
            if v62 >= 1 then
                v61 = 0
            else
                local v63 = v62 * 1.15
                local v64 = 3.141592653589793 * math.min(1, v63)
                local v65 = math.sin(v64) ^ 0.5 * 17
                local v66 = 12.566370614359172 * v62
                v61 = v65 * math.sin(v66)
            end
        end
        local v_u_67 = v61 > 0 and 1 or -1
        p_u_19.when(v45 - 0.1, function()
            -- upvalues: (copy) v_u_60, (copy) v_u_33, (copy) v_u_67
            local v68 = v_u_60
            local v69 = math.sin(v68) * 19.475 * 0.9
            local v70 = v_u_60
            local v71 = math.cos(v70) * 19.475 * 1.15 + -4
            local v72 = Vector3.new(v69, 6.8, v71)
            local v73 = v_u_33
            local v74 = v_u_67 * 3
            local v75 = v72 - Vector3.new(v74, 0, 0)
            local v76 = v_u_67
            v73:emit(3, v75, (Vector3.new(v76, 0, 0.15)))
        end)
        p_u_19.when(v45 - 0.02, function()
            -- upvalues: (copy) v_u_60, (copy) v_u_67, (copy) v_u_29, (copy) v_u_31, (copy) v_u_35
            local v77 = v_u_60
            local v78 = math.sin(v77) * 25.275
            local v79 = v_u_60
            local v80 = math.cos(v79) * 25.275 + -4
            local v81 = Vector3.new(v78, 7.5, v80)
            local v82 = v_u_67 * 0.6
            local v83 = Vector3.new(v82, 0, 1)
            v_u_29:emit(3, v81, v83, { 8, 16 }, 35)
            v_u_31:emit(10, v81, v83)
            v_u_35:emit(1, v81 - Vector3.new(0, 0.1, 0))
        end)
    end
    for _, v_u_84 in { -3.5, 0, 3.5 } do
        local v_u_85 = Vector3.new(v_u_84, 6.5, 4.2)
        p_u_19.when(0.1, function()
            -- upvalues: (copy) v_u_37, (copy) v_u_85, (copy) v_u_84
            local v86 = v_u_37
            local v87 = v_u_85
            local v88 = v_u_84 * 0.2
            v86:emit(1, v87, (Vector3.new(v88, 0, 1)))
        end)
        p_u_19.when(1.02, function()
            -- upvalues: (copy) v_u_37, (copy) v_u_85
            v_u_37:emit(1, v_u_85, Vector3.new(0, 0, 1), { 2, 4 })
        end)
    end
    for _ = 1, 12 do
        local v89 = p_u_19.rand(-6, 6)
        local v90 = p_u_19.rand
        local v_u_91 = Vector3.new(v89, 7, v90(10, 20))
        p_u_19.when(0.95 + p_u_19.rand(0, 0.1), function()
            -- upvalues: (copy) v_u_29, (copy) v_u_91, (copy) v_u_31
            v_u_29:emit(1, v_u_91, Vector3.new(0, 0, 1), { 4, 10 }, 60)
            v_u_31:emit(2, v_u_91, Vector3.new(0, 0, 1), { 4, 10 }, 60)
        end)
    end
    return function(p92)
        -- upvalues: (copy) v_u_39, (ref) v_u_18, (copy) p_u_19, (copy) v_u_21, (copy) v_u_22, (ref) v_u_8
        local v93 = p92 - 0.2
        if v93 >= 0 and v93 < 0.25 then
            v_u_39:set(Vector3.new(0, 7, 15.475), (1 - v93 / 0.25) * 2.4)
        else
            v_u_39:hide()
        end
        local v94 = v_u_18(p92)
        local v95
        if p92 < 0.3 or p92 > 0.92 then
            v95 = 0
        else
            local v96 = (p92 - 0.3) / 0.56
            if v96 >= 1 then
                v95 = 0
            else
                local v97 = v96 * 1.15
                local v98 = 3.141592653589793 * math.min(1, v97)
                local v99 = math.sin(v98) ^ 0.5 * 17
                local v100 = 12.566370614359172 * v96
                v95 = v99 * math.sin(v100)
            end
        end
        local v101 = p_u_19.place(0, 8, -4, 0, v95, 0)
        if v94 < -3.7 or v94 + 14.5 < 0 then
            v_u_21:hide()
        else
            local v102 = v_u_21
            local v103 = (v94 - -4) / 10
            v102:set(v101, (Vector3.new(1, 1, v103)))
        end
        if v94 + 14.5 < 0 or v_u_22.empty then
            v_u_22:hide()
        else
            local v104 = v101 * CFrame.new(p_u_19.v(0, 0, v94 - -4))
            local v105 = p_u_19.place
            local v106 = 0
            local v107 = 0
            local v108 = 0
            local v109 = 0
            local v110 = p92 - 0.05
            local v111
            if v110 < 0.3 or v110 > 0.92 then
                v111 = 0
            else
                local v112 = (v110 - 0.3) / 0.56
                if v112 >= 1 then
                    v111 = 0
                else
                    local v113 = v112 * 1.15
                    local v114 = 3.141592653589793 * math.min(1, v113)
                    local v115 = math.sin(v114) ^ 0.5 * 17
                    local v116 = 12.566370614359172 * v112
                    v111 = v115 * math.sin(v116)
                end
            end
            v_u_22:set(v104 * v105(v106, v107, v108, v109, v111 * 0.8, 0) * v_u_8, 6.6)
        end
    end
end
return v10
