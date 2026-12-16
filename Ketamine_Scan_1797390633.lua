local v_u_1 = require(script.Parent.Config)
local v_u_39 = {
    ["earned"] = function(p2) -- name: earned
        -- upvalues: (copy) v_u_1
        local v3 = {}
        local v4 = p2.Matches
        if (type(v4) ~= "number" and 0 or v4) >= 1 then
            table.insert(v3, "Welcome")
        end
        local v5 = p2.Wins
        if (type(v5) ~= "number" and 0 or v5) >= 1 then
            table.insert(v3, "FirstWin")
        end
        for _, v6 in {
            "Club",
            "Pro",
            "Star",
            "Legend"
        } do
            for _, v7 in v_u_1.Road.Tiers do
                if v7.name ~= v6 then
                    continue
                end
                v8 = v7.at
            end
            local v8 = nil
            if not v8 then
                break
            end
            local v9 = p2.BestTrophies
            if v8 > (type(v9) ~= "number" and 0 or v9) then
                break
            end
            table.insert(v3, v6)
        end
        local v10 = v_u_1.BadgeGoals
        local v11 = p2.Matches
        if (type(v11) ~= "number" and 0 or v11) >= v10.Veteran then
            table.insert(v3, "Veteran")
        end
        local v12 = p2.FriendMatches
        if (type(v12) ~= "number" and 0 or v12) >= v10.SquadUp then
            table.insert(v3, "SquadUp")
        end
        local v13 = p2.BestWinRun
        if (type(v13) ~= "number" and 0 or v13) >= v10.OnFire then
            table.insert(v3, "OnFire")
        end
        local v14 = p2.BestAnkles
        if (type(v14) ~= "number" and 0 or v14) >= v10.AnkleBreaker then
            table.insert(v3, "AnkleBreaker")
        end
        local v15 = p2.VolleyGoals
        if (type(v15) ~= "number" and 0 or v15) >= v10.VolleyKing then
            table.insert(v3, "VolleyKing")
        end
        local v16 = p2.BestWinRun
        if (type(v16) ~= "number" and 0 or v16) >= v10.HatTrick then
            table.insert(v3, "HatTrick")
        end
        local v17 = p2.Streak
        if type(v17) == "table" then
            local v18 = v17.Best
            if type(v18) == "number" and v17.Best >= v10.HotWeek then
                table.insert(v3, "HotWeek")
            end
        end
        local v19 = p2.CleanSheets
        if (type(v19) ~= "number" and 0 or v19) >= 1 then
            table.insert(v3, "CleanSheet")
        end
        if p2.WinterPlayed == true then
            table.insert(v3, "WinterUpdate")
        end
        return v3
    end,
    ["played"] = function(p20, p21, p22, p23, p24, p25) -- name: played
        -- upvalues: (copy) v_u_1
        if p24 then
            local v26 = p20.CleanSheets
            p20.CleanSheets = (type(v26) ~= "number" and 0 or p20.CleanSheets) + 1
        end
        local v27 = v_u_1.BadgeGoals.WinterUpdate
        if type(p25) == "number" and (v27.From <= p25 and p25 < v27.To) then
            p20.WinterPlayed = true
        end
        if type(p21) == "number" and (p20.BestAnkles or 0) < p21 then
            p20.BestAnkles = p21
        end
        if p22 then
            local v28 = p20.FriendMatches
            p20.FriendMatches = (type(v28) ~= "number" and 0 or p20.FriendMatches) + 1
        end
        if type(p23) == "number" and p23 > 0 then
            local v29 = p20.VolleyGoals
            p20.VolleyGoals = (type(v29) ~= "number" and 0 or p20.VolleyGoals) + p23
        end
    end,
    ["result"] = function(p30, p31) -- name: result
        if p31 then
            local v32 = p30.WinRun
            p30.WinRun = (type(v32) ~= "number" and 0 or p30.WinRun) + 1
            if p30.WinRun > (p30.BestWinRun or 0) then
                p30.BestWinRun = p30.WinRun
                return
            end
        else
            p30.WinRun = 0
        end
    end,
    ["toAward"] = function(p33) -- name: toAward
        -- upvalues: (copy) v_u_39, (copy) v_u_1
        local v34 = p33.RobloxBadges
        local v35 = type(v34) ~= "table" and {} or p33.RobloxBadges
        local v36 = {}
        for _, v37 in v_u_39.earned(p33) do
            local v38 = v_u_1.RobloxBadges[v37]
            if type(v38) ~= "number" or (v38 <= 0 or v35[v37]) then
                continue
            end
            table.insert(v36, v37)
        end
        return v36
    end
}
return v_u_39
