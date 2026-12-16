local v_u_1 = require(script.Parent.Config)
local v_u_2 = require(script.Parent.Progress)
local v_u_3 = require(script.Parent.Road)
local v_u_4 = require(script.Parent.Shop)
local v_u_5 = v_u_1.FirstFive
local v_u_6 = v_u_1.Progress
local v_u_78 = {
    ["playBar"] = function(p7) -- name: playBar
        return (type(p7) ~= "number" and 0 or p7) == 1
    end,
    ["isNew"] = function(p8) -- name: isNew
        -- upvalues: (copy) v_u_5
        return (type(p8) ~= "number" and 0 or p8) < v_u_5.New
    end,
    ["softMatch"] = function(p9) -- name: softMatch
        -- upvalues: (copy) v_u_5
        if v_u_5.Soft then
            local v10 = (type(p9) ~= "number" and 0 or p9) + 1
            if v10 <= v_u_5.SoftMatches and v_u_5.Bot[v10] then
                return v10
            else
                return nil
            end
        else
            return nil
        end
    end,
    ["firstCard"] = function(p11) -- name: firstCard
        return (type(p11) ~= "number" and 0 or p11) == 1
    end,
    ["toNextLevel"] = function(p12) -- name: toNextLevel
        -- upvalues: (copy) v_u_2, (copy) v_u_6
        local v13, v14, v15 = v_u_2.levelOf(p12)
        local v16 = v15 - v14
        local v17 = v_u_6.Xp.Played
        if v16 <= v17 then
            return "1 MATCH", v13 + 1, v14 / v15
        end
        if v16 <= v17 + v_u_6.Xp.Win then
            return "1 WIN", v13 + 1, v14 / v15
        end
        local v18 = v16 / (v17 + v_u_6.Xp.Win / 2)
        return ("%* MATCHES"):format((math.ceil(v18))), v13 + 1, v14 / v15
    end,
    ["levelLine"] = function(p19) -- name: levelLine
        -- upvalues: (copy) v_u_78
        local v20, v21 = v_u_78.toNextLevel(p19)
        return ("%* TO LEVEL %*"):format(v20, v21)
    end,
    ["trophyLine"] = function(p22) -- name: trophyLine
        -- upvalues: (copy) v_u_3, (copy) v_u_78, (copy) v_u_1
        local _, _, v23 = v_u_3.rankOf(p22)
        local v24, v25 = v_u_78.nextRank(p22)
        if not v24 then
            return "", string.upper(v23)
        end
        local v26 = v24 - p22
        local v27 = v_u_1.Road.Win
        local v28 = v26 / math.max(v27, 1)
        local v29 = math.ceil(v28)
        local v30 = math.max(1, v29)
        return ("%* %* TO %*"):format(v30, v30 == 1 and "WIN" or "WINS", (string.upper(v25))), string.upper(v23)
    end,
    ["nextRank"] = function(p31) -- name: nextRank
        -- upvalues: (copy) v_u_3
        local _, _, _, _, v32 = v_u_3.rankOf(p31)
        if not v32 or v32 <= p31 then
            return nil, ""
        end
        local _, _, v33 = v_u_3.rankOf(v32)
        return v32, v33
    end,
    ["nextPrize"] = function(p34) -- name: nextPrize
        -- upvalues: (copy) v_u_2, (copy) v_u_4
        local v35 = v_u_2.levelOf(p34)
        local _, v36 = v_u_4.levelReward(v35 + 1)
        return v36, v35 + 1
    end,
    ["GuideSteps"] = { "locker", "gloves", "close" },
    ["padGuide"] = function(p37, p38, p39, p40) -- name: padGuide
        -- upvalues: (copy) v_u_5
        local v41 = v_u_5.PadGuide
        if p38 and p37 ~= nil then
            if p40 then
                return v41.Debounce <= p39 and "step" or nil
            else
                return p37 == "close" and v41.Look <= p39 and "auto" or (v41.Stall <= p39 and "stall" or nil)
            end
        else
            return nil
        end
    end,
    ["markKit"] = function(p42, p43) -- name: markKit
        if p42.Matches ~= 1 then
            return false
        end
        local v44 = {}
        for _, v45 in p43 do
            if type(v45) ~= "table" or v45.level ~= 2 then
                continue
            end
            local v46 = v45.item
            if type(v46) ~= "string" or (v45.swapped or not p42.Owned[v45.item]) then
                continue
            end
            local v47 = v45.item
            table.insert(v44, v47)
        end
        if #v44 == 0 then
            return false
        end
        p42.FirstKit = v44
        return true
    end,
    ["kitWaiting"] = function(p48) -- name: kitWaiting
        local v49 = p48.FirstKit
        local v50
        if type(v49) == "table" then
            v50 = #p48.FirstKit > 0
        else
            v50 = false
        end
        return v50
    end,
    ["wearGoal"] = function(p51) -- name: wearGoal
        -- upvalues: (copy) v_u_4
        local v52 = {}
        local v53 = p51.FirstKit
        if type(v53) ~= "table" then
            return v52
        end
        local v54 = {}
        for _, v55 in p51.FirstKit do
            local v56 = v_u_4.item(v55)
            if v56 and v56.kind == "goal" then
                if not v_u_4.equip(p51, v55) then
                    continue
                end
                table.insert(v52, v55)
            else
                table.insert(v54, v55)
            end
        end
        p51.FirstKit = v54
        return v52
    end,
    ["finishKit"] = function(p57) -- name: finishKit
        -- upvalues: (copy) v_u_4
        local v58 = {}
        local v59 = p57.FirstKit
        if type(v59) == "table" then
            for _, v60 in p57.FirstKit do
                if not v_u_4.equip(p57, v60) then
                    continue
                end
                table.insert(v58, v60)
            end
        end
        p57.FirstKit = {}
        return v58
    end,
    ["straight"] = function() -- name: straight
        -- upvalues: (copy) v_u_1
        return v_u_1.FirstFlow.On == true
    end,
    ["giveKit"] = function(p61, p62, p63) -- name: giveKit
        -- upvalues: (copy) v_u_78
        if v_u_78.markKit(p61, p62) then
            if p63 then
                return "on", v_u_78.finishKit(p61)
            else
                return "wait", {}
            end
        else
            return nil, {}
        end
    end,
    ["kitWords"] = function(p64) -- name: kitWords
        -- upvalues: (copy) v_u_4
        local v65 = false
        local v66 = false
        for _, v67 in p64 do
            local v68 = v_u_4.item(v67)
            if v68 and v68.kind == "glove" then
                v65 = true
            else
                if not v68 or v68.kind ~= "goal" then
                    continue
                end
                v66 = true
            end
        end
        return v65 and "NEW GLOVES ON!" or (v66 and "NEW GOAL ON!" or nil)
    end,
    ["kitReveal"] = function(p69) -- name: kitReveal
        -- upvalues: (copy) v_u_4
        local v70 = v_u_4.levelItems(2)
        for _, v71 in p69 do
            if not table.find(v70, v71) then
                continue
            end
            return true
        end
        return false
    end,
    ["lobbyStep"] = function(p72, p73, p74) -- name: lobbyStep
        return p72 == "armed" and p73 and "on" or (p72 == "on" and p74 and "done" or p72)
    end,
    ["lobbyCapped"] = function(p75, p76) -- name: lobbyCapped
        local v77
        if p75 == "on" then
            v77 = p76 >= 1
        else
            v77 = false
        end
        return v77
    end
}
return v_u_78
