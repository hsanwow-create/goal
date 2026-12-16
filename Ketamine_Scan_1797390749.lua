local v_u_1 = require(script.Parent.Config)
local v_u_2 = v_u_1.StandIn
local v_u_36 = {
    ["hash"] = function(p3) -- name: hash
        local v4 = tostring(p3)
        local v5 = 2166136261
        for v6 = 1, #v4 do
            local v7 = string.byte
            local v8 = bit32.bxor(v5, v7(v4, v6))
            local v9 = bit32.band(v8, 65535)
            local v10 = (bit32.rshift(v8, 16) * 403 + v9 * 256) % 65536
            v5 = (v9 * 403 + v10 * 65536) % 4294967296
        end
        return v5
    end,
    ["rng"] = function(p11) -- name: rng
        -- upvalues: (copy) v_u_36
        local v_u_12 = v_u_36.hash(p11)
        return function()
            -- upvalues: (ref) v_u_12
            v_u_12 = (v_u_12 + 1831565813) % 4294967296
            local v13 = v_u_12
            local v14 = v_u_12
            local v15 = bit32.rshift(v14, 15)
            local v16 = bit32.bxor(v13, v15)
            local v17 = v_u_12
            local v18 = bit32.bor(v17, 1)
            local v19 = bit32.band(v16, 65535)
            local v20 = bit32.rshift(v16, 16)
            local v21 = bit32.band(v18, 65535)
            local v22 = bit32.rshift(v18, 16)
            local v23 = (v20 * v21 + v19 * v22) % 65536
            local v24 = (v19 * v21 + v23 * 65536) % 4294967296
            local v25 = bit32.rshift(v24, 7)
            local v26 = bit32.bxor(v24, v25)
            local v27 = bit32.bor(v24, 61)
            local v28 = bit32.band(v26, 65535)
            local v29 = bit32.rshift(v26, 16)
            local v30 = bit32.band(v27, 65535)
            local v31 = bit32.rshift(v27, 16)
            local v32 = (v29 * v30 + v28 * v31) % 65536
            local v33 = (v24 + (v28 * v30 + v32 * 65536) % 4294967296) % 4294967296
            local v34 = bit32.bxor(v24, v33)
            local v35 = bit32.rshift(v34, 14)
            return bit32.bxor(v34, v35) / 4294967296
        end
    end,
    ["ROLLS"] = {
        "look",
        "lookSpan",
        "clockRun",
        "fakeBucket",
        "fakeIn",
        "doubleBluff",
        "nudge",
        "nudgeBy",
        "favSide",
        "favSign",
        "aimTop",
        "volley",
        "think",
        "hotHand",
        "walkBall",
        "wiggle",
        "drift",
        "lean",
        "mash",
        "secondThoughts",
        "warmup",
        "timeWaste",
        "tilt",
        "desperation",
        "rageQuit",
        "afk",
        "restless",
        "stepBy",
        "lookSpread",
        "ballSteps",
        "homeLazy",
        "style",
        "roamR",
        "roamSpeed",
        "roamBeat"
    }
}
local function v_u_43(p37, p38) -- name: lerpRange
    local v39 = {}
    local v40 = { p37[1][1], p37[2][1] }
    local v41 = v40[1] + (v40[2] - v40[1]) * p38
    local v42 = { p37[1][2], p37[2][2] }
    __set_list(v39, 1, {v41, v42[1] + (v42[2] - v42[1]) * p38})
    return v39
end
local function v_u_54(p44, p45) -- name: fakeRate
    -- upvalues: (copy) v_u_2
    local v46 = v_u_2.Persona.FakeBuckets
    local v47 = 0
    for _, v48 in v46 do
        v47 = v47 + v48[1]
    end
    local v49 = p44 * v47
    for _, v50 in v46 do
        if v49 < v50[1] then
            local v51 = { v50[2], v50[3] }
            return v51[1] + (v51[2] - v51[1]) * p45
        end
        v49 = v49 - v50[1]
    end
    local v52 = v46[#v46]
    local v53 = { v52[2], v52[3] }
    return v53[1] + (v53[2] - v53[1]) * p45
end
function v_u_36.persona(p55) -- name: persona
    -- upvalues: (copy) v_u_36, (copy) v_u_2, (copy) v_u_54
    local v56 = v_u_36.rng(p55)
    local v57 = {}
    for _, v58 in v_u_36.ROLLS do
        v57[v58] = v56()
    end
    local v59 = v_u_2.Persona
    local v60 = v59.LookFrom
    local v61 = v57.look
    local v62 = v60[1] + (v60[2] - v60[1]) * v61
    local v63 = v_u_36.styleOf(v57.style)
    local v64 = v_u_2.Motion.Styles[v63]
    local v65 = {
        ["seed"] = tostring(p55),
        ["rolls"] = v57
    }
    local v66 = {}
    local v67 = v59.LookSpan
    local v68 = v57.lookSpan
    __set_list(v66, 1, {v62, v62 + (v67[1] + (v67[2] - v67[1]) * v68)})
    v65.Look = v66
    local v69 = v59.ClockRun
    local v70 = v57.clockRun
    v65.ClockRun = v69[1] + (v69[2] - v69[1]) * v70
    v65.FakeRate = v_u_54(v57.fakeBucket, v57.fakeIn)
    local v71 = v59.DoubleBluff
    local v72 = v57.doubleBluff
    v65.DoubleBluff = v71[1] + (v71[2] - v71[1]) * v72
    local v73 = v59.Nudge
    local v74 = v57.nudge
    v65.Nudge = v73[1] + (v73[2] - v73[1]) * v74
    local v75 = v59.NudgeBy
    local v76 = v57.nudgeBy
    v65.NudgeBy = v75[1] + (v75[2] - v75[1]) * v76
    local v77 = v57.favSign < 0.5 and -1 or 1
    local v78 = v59.FavSide
    local v79 = v57.favSide
    v65.FavSide = v77 * (v78[1] + (v78[2] - v78[1]) * v79)
    local v80 = {}
    local v81 = v59.AimTop
    local v82 = v57.aimTop
    __set_list(v80, 1, {1, v81[1] + (v81[2] - v81[1]) * v82})
    v65.AimHeight = v80
    local v83 = v59.Volley
    local v84 = v57.volley
    v65.Volley = v83[1] + (v83[2] - v83[1]) * v84
    local v85 = {}
    local v86 = v59.ThinkTop
    local v87 = v57.think
    __set_list(v85, 1, {0.1, v86[1] + (v86[2] - v86[1]) * v87})
    v65.Think = v85
    local v88 = v_u_2.Motion.LookSpread
    local v89 = v57.lookSpread
    v65.LookSpread = v88[1] + (v88[2] - v88[1]) * v89
    local v90 = v_u_2.Motion.BallSteps
    local v91 = v57.ballSteps
    v65.BallSteps = v90[1] + (v90[2] - v90[1]) * v91
    v65.Style = v63
    local v92 = {}
    local v93 = v64.R
    local v94 = v57.roamR
    v92.R = v93[1] + (v93[2] - v93[1]) * v94
    local v95 = v64.Speed
    local v96 = v57.roamSpeed
    v92.Speed = v95[1] + (v95[2] - v95[1]) * v96
    local v97
    if v64.BeatEvery then
        local v98 = v64.BeatEvery
        local v99 = v57.roamBeat
        v97 = v98[1] + (v98[2] - v98[1]) * v99
    else
        v97 = 0
    end
    v92.BeatEvery = v97
    v65.Roam = v92
    return v65
end
v_u_36.STYLES = { "Swayer", "Stepper", "Drifter" }
function v_u_36.styleOf(p100) -- name: styleOf
    -- upvalues: (copy) v_u_2, (copy) v_u_36
    local v101 = v_u_2.Motion.Styles.Share
    local v102 = 0
    for _, v103 in v_u_36.STYLES do
        v102 = v102 + v101[v103]
    end
    local v104 = p100 * v102
    for _, v105 in v_u_36.STYLES do
        if v104 < v101[v105] then
            return v105
        end
        v104 = v104 - v101[v105]
    end
    return v_u_36.STYLES[#v_u_36.STYLES]
end
function v_u_36.normal(p106, p107) -- name: normal
    local v108 = 1 - p106
    local v109 = math.max(v108, 1e-9)
    local v110 = math.log(v109) * -2
    local v111 = math.sqrt(v110)
    local v112 = 6.283185307179586 * p107
    return v111 * math.cos(v112)
end
function v_u_36.humanTime(p113, p114, p115, p116, p117, p118) -- name: humanTime
    -- upvalues: (copy) v_u_36
    local v119 = p114 * p114 / 2
    local v120 = p113 / math.exp(v119)
    local v121 = p114 * v_u_36.normal(p117, p118)
    local v122 = v120 * math.exp(v121)
    return math.clamp(v122, p115, p116)
end
function v_u_36.timeOf(p123, p124, p125) -- name: timeOf
    -- upvalues: (copy) v_u_36
    return v_u_36.humanTime(p123.Mean, p123.Spread, p123.Min, p123.Max, p124, p125)
end
function v_u_36.lookTime(p126, p127, p128) -- name: lookTime
    -- upvalues: (copy) v_u_2, (copy) v_u_36
    local v129 = v_u_2.Motion
    return v_u_36.humanTime((p126.Look[1] + p126.Look[2]) / 2, p126.LookSpread, v129.LookMin, v129.LookMax, p127, p128)
end
function v_u_36.roamState(p130, p131, p132) -- name: roamState
    return {
        ["side"] = p132() < 0.5 and -1 or 1,
        ["beatAt"] = p131 + p130.Roam.BeatEvery * (0.3 + 0.7 * p132())
    }
end
function v_u_36.roam(p133, p134, p135, p136, p137, p138, p139, p140) -- name: roam
    -- upvalues: (copy) v_u_2, (copy) v_u_1
    local v141 = v_u_2.Motion.Styles[p133.Style]
    local v142 = p133.Roam
    local v143 = v_u_1.Keeper.WalkSpeed
    local v144 = p140 or v_u_1.Arena.BoxHalfWidth
    local v145 = { p136, p134 }
    local v146 = p136
    local v147 = p134
    local v148 = v147 - p135
    local v149
    if math.abs(v148) > v142.R + 0.5 then
        local v150 = p135 + (p138() * 2 - 1) * v142.R * 0.5
        local v151 = v142.Speed
        local v152 = -v144
        local v153 = v144
        local v154 = math.clamp(v150, v152, v153)
        local v155 = v154 - v147
        local v156 = math.abs(v155)
        if v156 < 0.05 then
            v149 = v147
        else
            v146 = v146 + v156 / math.min(v151, v143)
            v147 = v154
            local v157 = v146
            table.insert(v145, v157)
            local v158 = v147
            table.insert(v145, v158)
            v149 = v147
        end
    else
        v149 = v147
    end
    local v159 = p136 + p137
    local v160 = v144
    while v146 < v159 do
        local v161 = v146
        if p133.Style == "Swayer" then
            if p139.beatAt <= v146 then
                local v162 = v141.Beat
                local v163 = v162[1] + (v162[2] - v162[1]) * p138()
                if v163 > 0.01 then
                    v146 = v146 + v163
                    local v164 = v146
                    table.insert(v145, v164)
                    table.insert(v145, v149)
                end
                p139.beatAt = v146 + v142.BeatEvery * (0.8 + 0.4 * p138())
            else
                p139.side = -p139.side
                local v165 = p139.side * v142.R
                local v166 = v141.Reach
                local v167 = p135 + v165 * (v166[1] + (v166[2] - v166[1]) * p138())
                local v168 = v142.Speed * (0.9 + 0.1 * p138())
                local v169 = -v160
                local v170 = math.clamp(v167, v169, v160)
                local v171 = v170 - v149
                local v172 = math.abs(v171)
                if v172 >= 0.05 then
                    v146 = v146 + v172 / math.min(v168, v143)
                    v147 = v170
                    local v173 = v146
                    table.insert(v145, v173)
                    local v174 = v147
                    table.insert(v145, v174)
                    v149 = v147
                end
                local v175 = v141.Turn
                local v176 = v175[1] + (v175[2] - v175[1]) * p138()
                if v176 > 0.01 then
                    v146 = v146 + v176
                    local v177 = v146
                    table.insert(v145, v177)
                    table.insert(v145, v149)
                end
            end
        elseif p133.Style == "Stepper" then
            local v178 = { v141.Steps[1], v141.Steps[2] + 1 - 1e-9 }
            local v179 = v178[1] + (v178[2] - v178[1]) * p138()
            for _ = 1, math.floor(v179) do
                local v180 = p138() < 0.5 and -1 or 1
                local v181 = v149 - p135
                local v182 = math.abs(v181) > v142.R * 0.6 and (v149 < p135 and 1 or -1) or v180
                local v183 = v141.Step
                local v184 = v149 + v182 * (v183[1] + (v183[2] - v183[1]) * p138())
                local v185 = p135 - v142.R
                local v186 = p135 + v142.R
                local v187 = math.clamp(v184, v185, v186)
                local v188 = v142.Speed * (0.85 + 0.15 * p138())
                local v189 = -v160
                local v190 = math.clamp(v187, v189, v160)
                local v191 = v190 - v149
                local v192 = math.abs(v191)
                if v192 >= 0.05 then
                    v146 = v146 + v192 / math.min(v188, v143)
                    v147 = v190
                    local v193 = v146
                    table.insert(v145, v193)
                    local v194 = v147
                    table.insert(v145, v194)
                    v149 = v147
                end
                local v195 = v141.Gap
                local v196 = v195[1] + (v195[2] - v195[1]) * p138()
                if v196 <= 0.01 then
                    continue
                end
                v146 = v146 + v196
                local v197 = v146
                table.insert(v145, v197)
                table.insert(v145, v149)
            end
            local v198 = v141.Rest
            local v199 = v198[1] + (v198[2] - v198[1]) * p138()
            if v199 > 0.01 then
                v146 = v146 + v199
                local v200 = v146
                table.insert(v145, v200)
                table.insert(v145, v149)
            end
        else
            local v201 = p135 + (p138() * 2 - 1) * v142.R
            local v202 = v201 - v149
            if math.abs(v202) < v141.Min then
                v201 = v149 + (v149 <= v201 and 1 or -1) * v141.Min
                local v203 = v201 - p135
                if math.abs(v203) > v142.R then
                    v201 = v149 - (v201 - v149)
                end
            end
            local v204 = v142.Speed * (0.8 + 0.2 * p138())
            local v205 = -v160
            local v206 = math.clamp(v201, v205, v160)
            local v207 = v206 - v149
            local v208 = math.abs(v207)
            if v208 >= 0.05 then
                v146 = v146 + v208 / math.min(v204, v143)
                v147 = v206
                local v209 = v146
                table.insert(v145, v209)
                local v210 = v147
                table.insert(v145, v210)
                v149 = v147
            end
            local v211 = v141.Pause
            local v212 = v211[1] + (v211[2] - v211[1]) * p138()
            if v212 > 0.01 then
                v146 = v146 + v212
                local v213 = v146
                table.insert(v145, v213)
                table.insert(v145, v149)
            end
        end
        if v146 > v161 then
            continue
        end
        v146 = v146 + 0.2
        local v214 = v146
        table.insert(v145, v214)
        table.insert(v145, v149)
    end
    return v145
end
function v_u_36.fakesThisHold(p215, p216) -- name: fakesThisHold
    local v217 = math.floor(p215)
    return v217 + (p216 < p215 - v217 and 1 or 0)
end
v_u_36.SKILLS = {
    "aim",
    "dare",
    "read",
    "bite",
    "react",
    "perfect",
    "volley",
    "punish",
    "guess",
    "place"
}
function v_u_36.uniform(p218) -- name: uniform
    -- upvalues: (copy) v_u_36, (copy) v_u_2
    local v219 = {}
    for _, v220 in v_u_36.SKILLS do
        local v221 = v_u_2.TopLevel
        v219[v220] = math.clamp(p218, 0, v221)
    end
    return v219
end
local function v_u_228(p222, p223) -- name: dial
    -- upvalues: (copy) v_u_2
    local v224 = v_u_2.Skill[p222]
    if p223 <= 1 then
        return v224[1] + (v224[2] - v224[1]) * p223
    end
    local v225 = v_u_2.Top[p222]
    if not v225 then
        return v224[2]
    end
    local v226 = { v224[2], v225 }
    local v227 = (p223 - 1) / (v_u_2.TopLevel - 1)
    return v226[1] + (v226[2] - v226[1]) * v227
end
local function v_u_233(p229, p230) -- name: dialRange
    -- upvalues: (copy) v_u_2, (copy) v_u_43
    local v231 = v_u_2.Skill[p229]
    if p230 <= 1 then
        return v_u_43(v231, p230)
    else
        local v232 = v_u_2.Top[p229]
        if v232 then
            return v_u_43({ v231[2], v232 }, (p230 - 1) / (v_u_2.TopLevel - 1))
        else
            return table.clone(v231[2])
        end
    end
end
function v_u_36.skill(p234) -- name: skill
    -- upvalues: (copy) v_u_2, (copy) v_u_228, (copy) v_u_233
    local v235 = {}
    local v236 = v_u_228
    local v237 = p234.aim or v_u_2.Level
    local v238 = v_u_2.TopLevel
    v235.Miss = v236("Miss", (math.clamp(v237, 0, v238)))
    local v239 = v_u_228
    local v240 = p234.aim or v_u_2.Level
    local v241 = v_u_2.TopLevel
    v235.AtKeeper = v239("AtKeeper", (math.clamp(v240, 0, v241)))
    local v242 = v_u_228
    local v243 = p234.dare or v_u_2.Level
    local v244 = v_u_2.TopLevel
    v235.Dare = v242("Dare", (math.clamp(v243, 0, v244)))
    local v245 = v_u_228
    local v246 = p234.read or v_u_2.Level
    local v247 = v_u_2.TopLevel
    v235.Commit = v245("Commit", (math.clamp(v246, 0, v247)))
    local v248 = v_u_228
    local v249 = p234.read or v_u_2.Level
    local v250 = v_u_2.TopLevel
    v235.Read = v248("Read", (math.clamp(v249, 0, v250)))
    local v251 = v_u_228
    local v252 = p234.bite or v_u_2.Level
    local v253 = v_u_2.TopLevel
    v235.Bite = v251("Bite", (math.clamp(v252, 0, v253)))
    local v254 = v_u_228
    local v255 = p234.guess or v_u_2.Level
    local v256 = v_u_2.TopLevel
    v235.Guess = v254("Guess", (math.clamp(v255, 0, v256)))
    local v257 = v_u_233
    local v258 = p234.react or v_u_2.Level
    local v259 = v_u_2.TopLevel
    v235.React = v257("React", (math.clamp(v258, 0, v259)))
    local v260 = v_u_228
    local v261 = p234.perfect or v_u_2.Level
    local v262 = v_u_2.TopLevel
    v235.Perfect = v260("Perfect", (math.clamp(v261, 0, v262)))
    local v263 = v_u_228
    local v264 = p234.volley or v_u_2.Level
    local v265 = v_u_2.TopLevel
    v235.Volley = v263("Volley", (math.clamp(v264, 0, v265)))
    local v266 = v_u_228
    local v267 = p234.punish or v_u_2.Level
    local v268 = v_u_2.TopLevel
    v235.Punish = v266("Punish", (math.clamp(v267, 0, v268)))
    local v269 = v_u_233
    local v270 = p234.punish or v_u_2.Level
    local v271 = v_u_2.TopLevel
    v235.PunishDelay = v269("PunishDelay", (math.clamp(v270, 0, v271)))
    local v272 = v_u_228
    local v273 = p234.react or v_u_2.Level
    local v274 = v_u_2.TopLevel
    v235.Fumble = v272("Fumble", (math.clamp(v273, 0, v274)))
    local v275 = v_u_233
    local v276 = p234.place or v_u_2.Level
    local v277 = v_u_2.TopLevel
    v235.Place = v275("Place", (math.clamp(v276, 0, v277)))
    return v235
end
function v_u_36.level(p278) -- name: level
    -- upvalues: (copy) v_u_36, (copy) v_u_2
    local v279 = 0
    for _, v280 in v_u_36.SKILLS do
        local v281 = p278[v280] or v_u_2.Level
        local v282 = v_u_2.TopLevel
        v279 = v279 + math.clamp(v281, 0, v282)
    end
    return v279 / #v_u_36.SKILLS
end
function v_u_36.habits(p283, p284) -- name: habits
    -- upvalues: (copy) v_u_2, (copy) v_u_36
    local v285 = v_u_2.Habits
    local v286 = v_u_36.level(p284)
    local v287 = math.min(v286, 1)
    local v288 = p283.rolls
    local v289 = {}
    local v290 = v288.lean
    local v291 = v285.Lean
    v289.lean = v290 < v291[1] + (v291[2] - v291[1]) * v287
    v289.walkBall = v288.walkBall < v285.WalkBall
    v289.mash = v288.mash < v285.Mash
    v289.secondThoughts = v288.secondThoughts < v285.SecondThoughts
    v289.hotHand = v288.hotHand < v285.HotHand
    local v292 = v288.warmup
    local v293 = v285.Warmup
    v289.warmup = v292 < v293[1] + (v293[2] - v293[1]) * v287
    v289.timeWaste = v288.timeWaste < v285.TimeWaste
    return v289
end
function v_u_36.moments(p294) -- name: moments
    -- upvalues: (copy) v_u_2
    local v295 = v_u_2.Moments
    local v296 = p294.rolls
    return {
        ["tilt"] = v296.tilt < v295.Tilt.Share,
        ["desperation"] = v296.desperation < v295.Desperation.Share,
        ["rageQuit"] = v296.rageQuit < v295.RageQuit.Share,
        ["afk"] = v296.afk < v295.Afk.Share
    }
end
function v_u_36.paid(p297, p298, p299) -- name: paid
    -- upvalues: (copy) v_u_2, (copy) v_u_36
    local v300 = (not p298.warmup and 0 or v_u_2.Habits.WarmPay) + (p299 and (v_u_2.Motion.Styles.Pay[p299] or 0) or 0)
    local v301 = {}
    for _, v302 in v_u_36.SKILLS do
        local v303 = (p297[v302] or v_u_2.Level) + v300
        local v304 = v_u_2.TopLevel
        v301[v302] = math.clamp(v303, 0, v304)
    end
    return v301
end
function v_u_36.make(p305, p306) -- name: make
    -- upvalues: (copy) v_u_36
    local v307 = v_u_36.persona(p305)
    local v308 = v_u_36.habits(v307, p306)
    return {
        ["persona"] = v307,
        ["skill"] = v_u_36.skill(v_u_36.paid(p306, v308, v307.Style)),
        ["vector"] = table.clone(p306),
        ["habits"] = v308,
        ["moments"] = v_u_36.moments(v307)
    }
end
function v_u_36.label(p309) -- name: label
    -- upvalues: (copy) v_u_2
    local v310 = p309 * 10
    local v311 = math.floor(v310)
    local v312 = v_u_2.TopLevel * 10
    local v313 = math.floor(v312)
    return ("L%*"):format((math.clamp(v311, 0, v313)))
end
function v_u_36.describe(p314, p315) -- name: describe
    -- upvalues: (copy) v_u_36
    local v316 = p314.habits
    local v317 = p314.persona
    local v318 = { string.upper(v317.Style) }
    for _, v319 in { "lean", "walkBall" } do
        if not v316[v319] then
            continue
        end
        local v320 = string.upper
        table.insert(v318, v320(v319))
    end
    return ("%*|%*"):format(("STAND-IN %* \194\183 %*"):format(v_u_36.label(p315), (table.concat(v318, " "))), (string.format("seed %s \194\183 look %.1f s \194\183 moves %.1f either side at %.1f studs/s \194\183 ball steps %.0f%%", v317.seed, (v317.Look[1] + v317.Look[2]) / 2, v317.Roam.R, v317.Roam.Speed, v317.BallSteps * 100)))
end
return v_u_36
