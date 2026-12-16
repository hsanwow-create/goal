local v_u_1 = require(script.Parent.Config)
local v_u_2 = v_u_1.Arena
local v_u_3 = v_u_1.Camera
local v_u_4 = v_u_1.Hub
local v_u_5 = v_u_1.Pitches
local v_u_6 = {}
local function v_u_17(p7, p8, p9, p10, p11, p12) -- name: frameAt
    -- upvalues: (copy) v_u_2
    local v13 = -p10.Z
    local v14 = p10.X
    local v15 = Vector3.new(v13, 0, v14)
    local v16 = p12 or v_u_2.GoalHalfWidth
    return {
        ["n"] = p7,
        ["index"] = p8,
        ["origin"] = p9,
        ["look"] = p10,
        ["right"] = v15,
        ["boxDepth"] = p11,
        ["goalHalfWidth"] = v16,
        ["boxHalfWidth"] = v16 + (v_u_2.BoxHalfWidth - v_u_2.GoalHalfWidth)
    }
end
function v_u_6.toWorld(p18, p19, p20, p21) -- name: toWorld
    return p18.origin + p18.right * p19 + Vector3.new(0, 1, 0) * p20 + p18.look * p21
end
function v_u_6.toLocal(p22, p23) -- name: toLocal
    local v24 = p23 - p22.origin
    return v24:Dot(p22.right), v24.Y, v24:Dot(p22.look)
end
function v_u_6.homePosition(p25, p26) -- name: homePosition
    -- upvalues: (copy) v_u_6, (copy) v_u_2
    return v_u_6.toWorld(p25, 0, p26, v_u_2.HomeDepth)
end
function v_u_6.box(p27) -- name: box
    return -p27.boxHalfWidth, p27.boxHalfWidth, 0.8, p27.boxDepth
end
function v_u_6.clampToBox(p28, p29, p30) -- name: clampToBox
    -- upvalues: (copy) v_u_6
    local v31, v32, v33, v34 = v_u_6.box(p28)
    return math.clamp(p29, v31, v32), math.clamp(p30, v33, v34)
end
function v_u_6.clampWorld(p35, p36) -- name: clampWorld
    -- upvalues: (copy) v_u_6
    local v37, _, v38 = v_u_6.toLocal(p35, p36)
    local v39, v40 = v_u_6.clampToBox(p35, v37, v38)
    local v41 = v_u_6.toWorld(p35, v39, 0, v40)
    local v42 = v41.X
    local v43 = p36.Y
    local v44 = v41.Z
    return Vector3.new(v42, v43, v44)
end
function v_u_6.clampAim(p45, p46, p47) -- name: clampAim
    -- upvalues: (copy) v_u_1, (copy) v_u_2
    local v48 = v_u_1.Ball.AimMargin
    local v49 = p47 or v_u_2.GoalHalfWidth
    local v50 = -(v49 - v48)
    local v51 = v49 - v48
    local v52 = math.clamp(p45, v50, v51)
    local v53 = v_u_2.GoalHeight - v48
    return v52, math.clamp(p46, v48, v53)
end
function v_u_6.aimPoint(p54, p55, p56) -- name: aimPoint
    -- upvalues: (copy) v_u_6
    local v57, v58 = v_u_6.clampAim(p55, p56, p54.goalHalfWidth)
    return v_u_6.toWorld(p54, v57, v58, 0)
end
function v_u_6.crossing(p59, p60, p61, p62) -- name: crossing
    -- upvalues: (copy) v_u_6
    local _, _, v63 = v_u_6.toLocal(p59, p60)
    local _, _, v64 = v_u_6.toLocal(p59, p61)
    local v65 = v64 - v63
    if math.abs(v65) < 1e-6 then
        return 1
    end
    local v66 = (p62 - v63) / (v64 - v63)
    return math.clamp(v66, 0, 1)
end
function v_u_6.judgeU(p67, p68, p69) -- name: judgeU
    -- upvalues: (copy) v_u_6, (copy) v_u_2
    local v70 = v_u_6.crossing(p67, p68, p69, v_u_2.HomeDepth)
    local v71 = v_u_6.boxEntry(p67, p68, p69)
    if v71 then
        if v70 >= v71 then
            v71 = v70
        end
    else
        v71 = v70
    end
    return v71
end
function v_u_6.boxEntry(p72, p73, p74) -- name: boxEntry
    -- upvalues: (copy) v_u_6
    local v75, _, v76 = v_u_6.toLocal(p72, p73)
    local v77, _, v78 = v_u_6.toLocal(p72, p74)
    local v79 = 0
    local v80 = 1
    local v81 = v77 - v75
    local v82 = v78 - v76
    local v83 = p72.boxHalfWidth
    local v84 = -v81
    local v85 = v75 + v83
    local v86
    if math.abs(v84) < 1e-9 then
        v86 = v85 >= 0
    else
        local v87 = v85 / v84
        if v84 < 0 then
            local v88 = v79
            v79 = math.max(v88, v87)
        else
            local v89 = v80
            v80 = math.min(v89, v87)
        end
        if v79 <= v80 then
            v86 = true
        else
            v86 = false
        end
    end
    if v86 then
        local v90 = v83 - v75
        local v91
        if math.abs(v81) < 1e-9 then
            v91 = v90 >= 0
        else
            local v92 = v90 / v81
            if v81 < 0 then
                v79 = math.max(v79, v92)
            else
                v80 = math.min(v80, v92)
            end
            if v79 <= v80 then
                v91 = true
            else
                v91 = false
            end
        end
        if v91 then
            local v93 = -v82
            local v94 = v76 - 0
            local v95
            if math.abs(v93) < 1e-9 then
                v95 = v94 >= 0
            else
                local v96 = v94 / v93
                if v93 < 0 then
                    v79 = math.max(v79, v96)
                else
                    v80 = math.min(v80, v96)
                end
                if v79 <= v80 then
                    v95 = true
                else
                    v95 = false
                end
            end
            if v95 then
                local v97 = p72.boxDepth - v76
                local v98
                if math.abs(v82) < 1e-9 then
                    v98 = v97 >= 0
                else
                    local v99 = v97 / v82
                    if v82 < 0 then
                        v79 = math.max(v79, v99)
                    else
                        v80 = math.min(v80, v99)
                    end
                    if v79 <= v80 then
                        v98 = true
                    else
                        v98 = false
                    end
                end
                if v98 then
                    return v79
                end
            end
        end
    end
    return nil
end
function v_u_6.shoulderEye(p100, p101) -- name: shoulderEye
    -- upvalues: (copy) v_u_6, (copy) v_u_3, (copy) v_u_2
    local v102, _, v103 = v_u_6.toLocal(p100, p101)
    local v104 = v_u_3.MaxX + p100.goalHalfWidth - v_u_2.GoalHalfWidth
    local v105 = v102 + v_u_3.ShoulderX
    local v106 = -v104
    local v107 = math.clamp(v105, v106, v104)
    local v108 = v_u_6.toWorld(p100, v107, v_u_3.Height, v103 - v_u_3.Back)
    local v109 = v_u_3.PitchDeg
    local v110 = math.rad(v109)
    return v108, p100.look * math.cos(v110) - Vector3.new(0, 1, 0) * math.sin(v110)
end
function v_u_6.shoulderCamera(p111, p112) -- name: shoulderCamera
    -- upvalues: (copy) v_u_6
    local v113, v114 = v_u_6.shoulderEye(p111, p112)
    return CFrame.lookAt(v113, v113 + v114)
end
function v_u_6.lobbyRoom() -- name: lobbyRoom
    -- upvalues: (copy) v_u_1, (copy) v_u_4
    local v115 = v_u_1.BigServer.Lobby
    local v116 = v115.Takes[v115.Take]
    local v117 = ("no lobby take %*"):format(v115.Take)
    assert(v116, v117)
    return v115.X, v115.Z + v115.Front, v_u_4.Top + v116.Floor, v116
end
function v_u_6.lobbySpot() -- name: lobbySpot
    -- upvalues: (copy) v_u_6, (copy) v_u_1
    local v118, v119, v120 = v_u_6.lobbyRoom()
    local v121 = v120 + 3.2
    local v122 = v119 + v_u_1.BigServer.Lobby.SpawnBack
    return Vector3.new(v118, v121, v122)
end
function v_u_6.onLobby(p123) -- name: onLobby
    -- upvalues: (copy) v_u_1, (copy) v_u_6
    local v124 = v_u_1.BigServer.Lobby
    local v125, v126, v127, v128 = v_u_6.lobbyRoom()
    local v129 = v127 - v128.Rows * v128.RowH
    local v130 = p123.X - v125
    local v131
    if math.abs(v130) < v124.HalfX and (v126 < p123.Z and (p123.Z < v126 + v124.Depth and p123.Y > v129 - 1)) then
        v131 = p123.Y < v127 + v124.Roof
    else
        v131 = false
    end
    return v131
end
function v_u_6.boxFloor() -- name: boxFloor
    -- upvalues: (copy) v_u_6
    local _, _, v132 = v_u_6.lobbyRoom()
    return v132
end
function v_u_6.hubSpot() -- name: hubSpot
    -- upvalues: (copy) v_u_6
    return v_u_6.lobbySpot()
end
function v_u_6.hubLook() -- name: hubLook
    return Vector3.new(0, 0, -1)
end
function v_u_6.hubName() -- name: hubName
    return "Lobby"
end
function v_u_6.onHub(p133) -- name: onHub
    -- upvalues: (copy) v_u_6
    return v_u_6.onLobby(p133)
end
function v_u_6.hubMaxZoom() -- name: hubMaxZoom
    -- upvalues: (copy) v_u_1
    return v_u_1.BigServer.Lobby.MaxZoom
end
function v_u_6.sizeOf(p134) -- name: sizeOf
    -- upvalues: (copy) v_u_5, (copy) v_u_2
    local v135 = v_u_5.Centres[p134]
    local v136 = ("no pitch %*"):format(p134)
    assert(v135, v136)
    return v135.HalfWidth or v_u_5.HalfWidth, v135.Length or v_u_5.Length, v135.GoalHalfWidth or v_u_2.GoalHalfWidth
end
function v_u_6.modeOf(p137) -- name: modeOf
    -- upvalues: (copy) v_u_5
    local v138 = v_u_5.Centres[p137]
    return v138 and v138.Mode or "1v1"
end
function v_u_6.teamSize(p139) -- name: teamSize
    -- upvalues: (copy) v_u_6
    local v140 = v_u_6.modeOf(p139)
    return v140 == "3v3" and 3 or (v140 == "2v2" and 2 or 1)
end
function v_u_6.spotX(p141, p142, p143) -- name: spotX
    if p143 <= 1 then
        return 0
    end
    local v144 = p141.goalHalfWidth
    return -v144 + v144 * 2 * (math.clamp(p142, 1, p143) - 0.5) / p143
end
function v_u_6.pitchOut(p145) -- name: pitchOut
    -- upvalues: (copy) v_u_5
    local v146 = v_u_5.Centres[p145]
    local v147 = ("no pitch %*"):format(p145)
    assert(v146, v147)
    return v146.X >= 0 and 1 or -1
end
local v_u_148 = {}
function v_u_6.pitchSeat(p149, p150) -- name: pitchSeat
    -- upvalues: (copy) v_u_148, (copy) v_u_5, (copy) v_u_6, (copy) v_u_17, (copy) v_u_4
    local v151 = p149 * 4 + p150
    local v152 = v_u_148[v151]
    if v152 then
        return v152
    end
    local v153 = v_u_5.Centres[p149]
    local v154 = v_u_6.pitchOut(p149)
    local _, v155, v156 = v_u_6.sizeOf(p149)
    local v157 = v155 / 2
    local v158
    if p150 == 1 then
        local v159 = v_u_17
        local v160 = v153.X - v154 * v157
        local v161 = v_u_4.Top
        local v162 = v153.Z
        v158 = v159(2, 1, Vector3.new(v160, v161, v162), Vector3.new(v154, 0, 0), v_u_5.BoxDepth, v156)
    else
        local v163 = v_u_17
        local v164 = v153.X + v154 * v157
        local v165 = v_u_4.Top
        local v166 = v153.Z
        local v167 = Vector3.new(v164, v165, v166)
        local v168 = -v154
        v158 = v163(2, 2, v167, Vector3.new(v168, 0, 0), v_u_5.BoxDepth, v156)
    end
    v_u_148[v151] = v158
    return v158
end
function v_u_6.pitchMiddle(p169) -- name: pitchMiddle
    -- upvalues: (copy) v_u_5, (copy) v_u_4
    local v170 = v_u_5.Centres[p169]
    local v171 = v170.X
    local v172 = v_u_4.Top
    local v173 = v170.Z
    return Vector3.new(v171, v172, v173)
end
local function v_u_178(p174, p175) -- name: facing
    local v176 = (p175 - p174).Unit
    local v177 = v176:Cross(Vector3.new(0, 1, 0)).Unit
    return CFrame.fromMatrix(p174, v177, v177:Cross(v176), -v176)
end
function v_u_6.lineup(p179) -- name: lineup
    -- upvalues: (copy) v_u_1, (copy) v_u_5, (copy) v_u_6, (copy) v_u_4, (copy) v_u_178
    local v180 = v_u_1.Lineup
    local v181 = v_u_5.Centres[p179]
    local v182 = v_u_6.pitchOut(p179)
    local v183 = v181.X
    local v184 = v_u_4.Top
    local v185 = v181.Z
    local v186 = Vector3.new(v183, v184, v185)
    local v187 = Vector3.new(0, 0, v182)
    local v188 = v180.Podium.Y - v180.Sink
    local v189 = Vector3.new(0, v188, 0)
    local v190 = v180.Winner
    local v191 = v190.X * v182
    local v192 = v190.Y
    local v193 = v190.Z * v182
    local v194 = v186 + Vector3.new(v191, v192, v193) + v189
    local v195 = v180.Loser
    local v196 = v195.X * v182
    local v197 = v195.Y
    local v198 = v195.Z * v182
    local v199 = v186 + Vector3.new(v196, v197, v198)
    local v200 = v_u_6.teamSize(p179)
    local v201 = v180.Winner.X
    local v202 = v180.Loser.X
    local v203 = {}
    local v204 = {}
    for v205 = 1, v200 - 1 do
        local v206 = v180.Winner.X - v180.Team.Gap * v205
        local v207 = v180.Loser.X + v180.Team.Gap * v205
        local v208 = Vector3.new(v206, 0, 0)
        local v209 = v208.X * v182
        local v210 = v208.Y
        local v211 = v208.Z * v182
        local v212 = v186 + Vector3.new(v209, v210, v211) + v189
        local v213 = Vector3.new(v207, 0, 0)
        local v214 = v213.X * v182
        local v215 = v213.Y
        local v216 = v213.Z * v182
        local v217 = v186 + Vector3.new(v214, v215, v216)
        local v218 = v_u_178
        local v219 = v212 + v187
        table.insert(v204, v218(v212, v219))
        local v220 = v_u_178
        local v221 = v217 + v187
        table.insert(v203, v220(v217, v221))
        v201 = math.min(v201, v206)
        v202 = math.max(v202, v207)
    end
    local v222 = v180.Team.Gap * (v200 - 1)
    local v223 = v180.Winner.X - v222 / 2
    local v224 = 1 + v180.Team.Back * (v200 - 1)
    local v225 = (v180.Winner.X + v180.Loser.X) / 2
    local v226 = (v201 + v202) / 2
    local v227 = v180.Camera
    local v228 = v180.Team.Lift
    local v229 = v226 + (v227.X - v225) * v224
    local v230 = v227.Y + v228 * (v224 - 1)
    local v231 = v227.Z * v224
    local v232 = Vector3.new(v229, v230, v231)
    local v233 = v180.LookAt
    local v234 = v226 + (v233.X - v225) * v224
    local v235 = v233.Y + 0 * (v224 - 1)
    local v236 = v233.Z * v224
    local v237 = Vector3.new(v234, v235, v236)
    local v238 = {}
    local v239 = v232.X * v182
    local v240 = v232.Y
    local v241 = v232.Z * v182
    local v242 = v186 + Vector3.new(v239, v240, v241)
    local v243 = v237.X * v182
    local v244 = v237.Y
    local v245 = v237.Z * v182
    local v246 = (v186 + Vector3.new(v243, v244, v245) - v242).Unit
    local v247 = v246:Cross(Vector3.new(0, 1, 0)).Unit
    v238.camera = CFrame.fromMatrix(v242, v247, v247:Cross(v246), -v246)
    v238.fov = v180.Fov
    local v248 = (v194 + v187 - v194).Unit
    local v249 = v248:Cross(Vector3.new(0, 1, 0)).Unit
    v238.winner = CFrame.fromMatrix(v194, v249, v249:Cross(v248), -v248)
    local v250 = (v199 + v187 - v199).Unit
    local v251 = v250:Cross(Vector3.new(0, 1, 0)).Unit
    v238.loser = CFrame.fromMatrix(v199, v251, v251:Cross(v250), -v250)
    local v252 = CFrame.new
    local v253 = v180.Winner.Y
    local v254 = v180.Winner.Z
    local v255 = Vector3.new(v223, v253, v254)
    local v256 = v255.X * v182
    local v257 = v255.Y
    local v258 = v255.Z * v182
    local v259 = v186 + Vector3.new(v256, v257, v258)
    local v260 = v180.Podium.Y / 2 - v180.Sink
    v238.podium = v252(v259 + Vector3.new(0, v260, 0))
    v238.podiumSize = v180.Podium + Vector3.new(v222, 0, 0)
    v238.winners = v204
    v238.losers = v203
    return v238
end
return v_u_6
