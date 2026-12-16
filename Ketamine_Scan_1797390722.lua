local v_u_1 = game:GetService("AvatarEditorService")
local v_u_2 = game:GetService("ExperienceNotificationService")
local v_u_3 = game:GetService("GroupService")
local v4 = game:GetService("Players")
local v5 = game:GetService("ReplicatedStorage")
local v_u_6 = game:GetService("RunService")
local v_u_7 = game:GetService("SocialService")
local v_u_8 = game:GetService("UserInputService")
local v9 = v5:WaitForChild("Shared")
local v10 = require(v9.Config)
local v_u_11 = require(v9.EventInfo)
local v_u_12 = require(v9.Net)
local v_u_13 = require(v9.Shop)
local v_u_14 = require(v9.Social)
local v_u_15 = require(v9.FirstFive)
local v_u_16 = require(script.Parent.State)
local v_u_17 = require(script.Parent.ShopIcons)
local v_u_18 = require(script.Parent.Sfx)
local v_u_19 = require(script.Parent.UIKit)
local v_u_20 = require(script.Parent.GlassShop)
local v_u_21 = require(script.Parent.Admin)
local v_u_22 = require(script.Parent.Seen)
local v_u_23 = v_u_19.MIN_TEXT
local v_u_24 = v10.Social
local v_u_25 = v4.LocalPlayer
local v_u_26 = {
    ["cardUp"] = false,
    ["blockers"] = {}
}
local function v_u_28(p27) -- name: attr
    -- upvalues: (copy) v_u_25
    return v_u_25:GetAttribute(p27)
end
local function v_u_34(p_u_29, p_u_30) -- name: send
    -- upvalues: (copy) v_u_12
    local function v31()
        -- upvalues: (ref) v_u_12, (copy) p_u_29, (copy) p_u_30
        return v_u_12.ShopRequest:InvokeServer(p_u_29, p_u_30 or {})
    end
    local v32, v33 = pcall(v31)
    return (not v32 or type(v33) ~= "table") and {
        ["ok"] = false,
        ["why"] = "net"
    } or v33
end
local function v_u_38() -- name: owned
    -- upvalues: (copy) v_u_25
    local v35 = {}
    local v36 = v_u_25:GetAttribute("Owned")
    if type(v36) == "string" then
        for v37 in string.gmatch(v36, "[^,]+") do
            v35[v37] = true
        end
    end
    return v35
end
function v_u_26.clubOn() -- name: clubOn
    -- upvalues: (copy) v_u_24, (copy) v_u_13, (copy) v_u_6
    local v39
    if v_u_24.ClubGoal == true and v_u_13.item(v_u_24.ClubItem) ~= nil then
        v39 = v_u_24.GroupId ~= 0 and true or v_u_6:IsStudio()
    else
        v39 = false
    end
    return v39
end
function v_u_26.giftReady() -- name: giftReady
    -- upvalues: (copy) v_u_25, (copy) v_u_13
    local v40 = v_u_25:GetAttribute("GiftDay")
    local v41
    if v_u_25:GetAttribute("ProgressLoaded") == true and type(v40) == "number" then
        v41 = v40 ~= v_u_13.day(workspace:GetServerTimeNow())
    else
        v41 = false
    end
    return v41
end
function v_u_26.gift() -- name: gift
    -- upvalues: (copy) v_u_14, (copy) v_u_13, (copy) v_u_38
    return v_u_14.giftFor(v_u_13.day(workspace:GetServerTimeNow()), (v_u_38()))
end
function v_u_26.clubNew() -- name: clubNew
    -- upvalues: (copy) v_u_26, (copy) v_u_25, (copy) v_u_38, (copy) v_u_24
    local v42 = v_u_26.clubOn()
    if v42 then
        if v_u_25:GetAttribute("ProgressLoaded") == true and v_u_25:GetAttribute("ClubSeen") ~= true then
            v42 = not v_u_38()[v_u_24.ClubItem]
        else
            v42 = false
        end
    end
    return v42
end
local v_u_43 = false
function v_u_26.clubSeen() -- name: clubSeen
    -- upvalues: (ref) v_u_43, (copy) v_u_25, (copy) v_u_34
    if not v_u_43 and (v_u_25:GetAttribute("ClubSeen") ~= true and v_u_25:GetAttribute("ProgressLoaded") == true) then
        v_u_43 = true
        task.spawn(v_u_34, "clubSeen")
    end
end
local v_u_44 = nil
local v_u_45 = nil
local function v_u_57(p46, p47, p48, p49, p50, p51, p52, p_u_53, p54, p55) -- name: wordButton
    -- upvalues: (copy) v_u_20, (copy) v_u_18, (copy) v_u_19
    local v56 = v_u_20.cardButton(p46, p47, p48, UDim2.fromOffset(p49, p50), Vector2.zero, p52 and "volt" or "glass", p51, 20, function()
        -- upvalues: (ref) v_u_18, (copy) p_u_53
        v_u_18.play("tap")
        p_u_53()
    end)
    if p54 then
        v_u_19.deliberate(v56.hit)
        return v56
    elseif p55 then
        v_u_19.shortcut(v56, Enum.KeyCode.ButtonB, function()
            -- upvalues: (ref) v_u_18, (copy) p_u_53
            v_u_18.play("tap")
            p_u_53()
        end, UDim2.fromOffset(2, 2), 28)
        return v56
    else
        if p52 then
            v_u_19.shortcut(v56, Enum.KeyCode.ButtonA, function()
                -- upvalues: (ref) v_u_18, (copy) p_u_53
                v_u_18.play("tap")
                p_u_53()
            end, UDim2.fromOffset(2, 2), 28)
        end
        return v56
    end
end
local v_u_58 = nil
local v_u_59 = false
local v_u_60 = false
local v_u_61 = {
    ["favorite"] = "Favorite",
    ["fun"] = "FunCheck",
    ["funWhy"] = "FunCheck",
    ["alerts"] = "Alerts",
    ["event"] = "Event"
}
local v_u_62 = {
    ["favorite"] = "Favorite",
    ["alerts"] = "Alerts",
    ["event"] = "Event"
}
local function v_u_97(p63, p64, p65, p66, p67, p68, p69, p70, p71, p72) -- name: card
    -- upvalues: (ref) v_u_58, (copy) v_u_22, (copy) v_u_19, (ref) v_u_45, (copy) v_u_23, (copy) v_u_57, (copy) v_u_62, (copy) v_u_61
    local v73 = v_u_58
    if v73 then
        v_u_58 = nil
        if v73.log and not v73.answered then
            v_u_22.social(v73.log, "Closed")
        end
        v73.spot.close()
    end
    local v74 = p72 or 0
    local v75 = (p68 and 104 or 78) + v74
    local v76 = v75 + #p69 * 58 + 10
    local v_u_77 = nil
    local v79 = v_u_19.spotlight(v_u_45, p66, v76, p64, Vector2.new(0.5, 0), p65, p70 == "close" and function()
        -- upvalues: (ref) v_u_58, (ref) v_u_77, (ref) v_u_22
        if v_u_58 == v_u_77 then
            local v78 = v_u_58
            if not v78 then
                return
            end
            v_u_58 = nil
            if v78.log and not v78.answered then
                v_u_22.social(v78.log, "Closed")
            end
            v78.spot.close()
        end
    end or nil)
    local v80 = v79.card
    local v81 = v_u_19.text(v80, p67, 26)
    v81.Position = UDim2.fromOffset(18, 38 + v74)
    v81.Size = UDim2.fromOffset(p66 - 36, 28)
    v81.TextTruncate = Enum.TextTruncate.AtEnd
    if p68 then
        local v82 = v_u_19.text(v80, p68, v_u_23, {
            ["colour"] = v_u_19.G.sub,
            ["font"] = v_u_19.BODY
        })
        v82.Position = UDim2.fromOffset(18, 74 + v74)
        v82.Size = UDim2.fromOffset(p66 - 36, v_u_23)
        v82.TextTruncate = Enum.TextTruncate.AtEnd
    end
    local v_u_83 = v_u_77
    for v84, v85 in p69 do
        local v86 = -10
        for _, v87 in v85 do
            v86 = v86 + (v87.w + 10)
        end
        local v88 = (p66 - v86) / 2
        for _, v_u_89 in v85 do
            v_u_57(v80, v_u_89.w, 48, v88, v75 + (v84 - 1) * 58, v_u_89.text, v_u_89.volt == true, function()
                -- upvalues: (copy) v_u_89, (ref) v_u_58, (ref) v_u_83, (ref) v_u_22
                local v90 = v_u_89.tap
                local v91 = v_u_89.volt and "Yes" or "No"
                if v_u_58 == v_u_83 then
                    if v91 and v_u_83.log then
                        v_u_83.answered = true
                        v_u_22.social(v_u_83.log, v91)
                    end
                    local v92 = v_u_58
                    if v92 then
                        v_u_58 = nil
                        if v92.log and not v92.answered then
                            v_u_22.social(v92.log, "Closed")
                        end
                        v92.spot.close()
                    end
                    if v90 then
                        v90()
                    end
                end
            end, v_u_89.ask, v_u_89.back)
            v88 = v88 + (v_u_89.w + 10)
        end
    end
    if p70 == "stay" then
        v_u_19.backKey(v80, function()
            -- upvalues: (ref) v_u_58, (ref) v_u_83, (ref) v_u_22
            if v_u_58 == v_u_83 then
                local v93 = v_u_58
                if not v93 then
                    return
                end
                v_u_58 = nil
                if v93.log and not v93.answered then
                    v_u_22.social(v93.log, "Closed")
                end
                v93.spot.close()
            end
        end)
    end
    local v94 = {
        ["spot"] = nil,
        ["kind"] = nil,
        ["log"] = nil,
        ["answered"] = false,
        ["spot"] = v79,
        ["kind"] = p63
    }
    local v95
    if p71 then
        v95 = nil
    else
        v95 = v_u_62[p63]
    end
    v94.log = v95
    v_u_77 = v94
    v_u_58 = v_u_77
    local v96 = v_u_61[p63]
    if v96 then
        v_u_22.card(v96, v79.card)
    end
    if v_u_77.log then
        v_u_22.social(v_u_77.log, "Shown")
    end
    return v_u_77
end
local function v_u_108(p98, p99, p100, p101, p102, p103, p104, p105, p106, p107) -- name: showCard
    -- upvalues: (copy) v_u_97
    return v_u_97(p98, p99, p100, 380, p101, p102, {
        {
            {
                ["text"] = nil,
                ["w"] = 206,
                ["volt"] = true,
                ["tap"] = nil,
                ["ask"] = true,
                ["text"] = p103,
                ["tap"] = p105
            },
            {
                ["text"] = nil,
                ["w"] = 122,
                ["tap"] = nil,
                ["back"] = nil,
                ["text"] = p104,
                ["tap"] = p106,
                ["back"] = p98 ~= "alerts"
            }
        }
    }, "close", p107)
end
local v_u_109 = nil
local v_u_110 = nil
local v_u_111 = false
local v_u_112 = 0
local function v_u_116() -- name: promptFavorite
    -- upvalues: (copy) v_u_1
    local function v113()
        -- upvalues: (ref) v_u_1
        v_u_1:PromptSetFavorite(game.PlaceId, Enum.AvatarItemType.Asset, true)
    end
    local v114, v115 = pcall(v113)
    if not v114 then
        warn("[SocialAsks] the favorite prompt didn\'t open:", v115)
    end
end
function v_u_26.feedback() -- name: feedback
    -- upvalues: (copy) v_u_7
    task.spawn(function()
        -- upvalues: (ref) v_u_7
        local function v117()
            -- upvalues: (ref) v_u_7
            v_u_7:PromptFeedbackSubmissionAsync()
        end
        local v118, v119 = pcall(v117)
        if not v118 then
            warn("[SocialAsks] the feedback box didn\'t open (it never does in Studio):", v119)
        end
    end)
end
local v_u_120 = {
    ["favorite"] = true,
    ["fun"] = true,
    ["funWhy"] = true
}
local v_u_121 = UDim2.new(0.5, -150, 0.3, 0)
local function v_u_139() -- name: askWhy
    -- upvalues: (copy) v_u_34, (copy) v_u_26, (ref) v_u_110, (copy) v_u_97, (copy) v_u_121
    local v122 = {}
    local v123 = {}
    local v124 = {
        ["text"] = "Too hard",
        ["w"] = 180,
        ["tap"] = nil
    }
    local v_u_125 = "hard"
    function v124.tap()
        -- upvalues: (ref) v_u_34, (copy) v_u_125
        local v126 = {
            ["why"] = v_u_125
        }
        task.spawn(v_u_34, "funWhy", v126)
    end
    local v127 = {
        ["text"] = "Too easy",
        ["w"] = 180,
        ["tap"] = nil
    }
    local v_u_128 = "easy"
    function v127.tap()
        -- upvalues: (ref) v_u_34, (copy) v_u_128
        local v129 = {
            ["why"] = v_u_128
        }
        task.spawn(v_u_34, "funWhy", v129)
    end
    __set_list(v123, 1, {v124, v127})
    local v130 = {}
    local v131 = {
        ["text"] = "Confusing",
        ["w"] = 180,
        ["tap"] = nil
    }
    local v_u_132 = "confusing"
    function v131.tap()
        -- upvalues: (ref) v_u_34, (copy) v_u_132
        local v133 = {
            ["why"] = v_u_132
        }
        task.spawn(v_u_34, "funWhy", v133)
    end
    local v134 = {
        ["text"] = "Buggy",
        ["w"] = 180,
        ["tap"] = nil
    }
    local v_u_135 = "buggy"
    function v134.tap()
        -- upvalues: (ref) v_u_34, (copy) v_u_135
        local v136 = {
            ["why"] = v_u_135
        }
        task.spawn(v_u_34, "funWhy", v136)
    end
    __set_list(v130, 1, {v131, v134})
    __set_list(v122, 1, {v123, v130, {
    {
        ["text"] = "Tell us more",
        ["w"] = 370,
        ["volt"] = true,
        ["tap"] = nil,
        ["ask"] = true,
        ["tap"] = function() -- name: more
            -- upvalues: (ref) v_u_34, (ref) v_u_26
            local v_u_137 = "more"
            (function()
                -- upvalues: (ref) v_u_34, (copy) v_u_137
                local v138 = {
                    ["why"] = v_u_137
                }
                task.spawn(v_u_34, "funWhy", v138)
            end)()
            v_u_26.feedback()
        end
    }
}})
    v_u_110 = v_u_97("funWhy", v_u_121, "talk", 400, "What\'s wrong?", nil, v122, "close")
end
local function v_u_162(p140) -- name: showFun
    -- upvalues: (copy) v_u_34, (ref) v_u_110, (copy) v_u_97, (copy) v_u_121, (copy) v_u_116, (copy) v_u_139
    local v141 = v_u_97
    local v142 = "fun"
    local v143 = v_u_121
    local v144 = "heart"
    local v145 = 460
    local v146 = "Having fun?"
    local v147 = nil
    local v148 = {}
    local v149 = {}
    local v150 = {
        ["text"] = "Yes!",
        ["w"] = 120,
        ["volt"] = true,
        ["tap"] = nil,
        ["ask"] = nil
    }
    local v_u_151
    if p140 then
        v_u_151 = v_u_116
    else
        v_u_151 = nil
    end
    local v_u_152 = "yes"
    function v150.tap()
        -- upvalues: (copy) v_u_152, (ref) v_u_34, (copy) v_u_151
        local v153 = {
            ["answer"] = v_u_152
        }
        task.spawn(v_u_34, "funAnswer", v153)
        if v_u_151 then
            v_u_151()
        end
    end
    v150.ask = p140
    local v154 = {
        ["text"] = "Kinda",
        ["w"] = 120,
        ["tap"] = nil
    }
    local v_u_155 = "kinda"
    local v_u_156 = nil
    function v154.tap()
        -- upvalues: (copy) v_u_155, (ref) v_u_34, (copy) v_u_156
        local v157 = {
            ["answer"] = v_u_155
        }
        task.spawn(v_u_34, "funAnswer", v157)
        if v_u_156 then
            v_u_156()
        end
    end
    local v158 = {
        ["text"] = "Not really",
        ["w"] = 172,
        ["tap"] = nil
    }
    local v_u_159 = v_u_139
    local v_u_160 = "no"
    function v158.tap()
        -- upvalues: (copy) v_u_160, (ref) v_u_34, (copy) v_u_159
        local v161 = {
            ["answer"] = v_u_160
        }
        task.spawn(v_u_34, "funAnswer", v161)
        if v_u_159 then
            v_u_159()
        end
    end
    __set_list(v149, 1, {v150, v154, v158})
    __set_list(v148, 1, {v149})
    v_u_110 = v141(v142, v143, v144, v145, v146, v147, v148, "stay")
end
local function v_u_169() -- name: stepFavorite
    -- upvalues: (copy) v_u_26, (ref) v_u_112, (ref) v_u_110, (ref) v_u_111, (ref) v_u_58, (copy) v_u_22, (ref) v_u_109, (ref) v_u_59, (copy) v_u_34, (copy) v_u_162, (copy) v_u_108, (copy) v_u_121, (copy) v_u_116
    local v163 = v_u_26.cardUp
    if v163 and v_u_112 == 0 then
        v_u_112 = os.clock()
    elseif not v163 then
        v_u_112 = 0
    end
    if v_u_110 and not (v163 or v_u_111) then
        local v164 = v_u_58 == v_u_110 and v_u_58
        if v164 then
            v_u_58 = nil
            if v164.log and not v164.answered then
                v_u_22.social(v164.log, "Closed")
            end
            v164.spot.close()
        end
        v_u_110 = nil
    end
    local v165 = v_u_109
    if v165 and not v_u_58 then
        if v163 then
            v165.sawUp = true
        elseif v165.sawUp and not v165.test then
            v_u_109 = nil
            return
        end
        local v166 = v165.test
        if v166 then
            v163 = v166
        elseif v163 then
            if os.clock() - v_u_112 > 2.2 then
                v163 = not v_u_59
                if v163 then
                    for _, v167 in v_u_26.blockers do
                        if not v167() then
                            continue
                        end
                        v168 = true
                    end
                    local v168 = false
                    v163 = not v168
                end
            else
                v163 = false
            end
        end
        if v163 then
            v_u_109 = nil
            v_u_111 = v165.test
            if not v165.test then
                v_u_59 = true
                task.spawn(v_u_34, v165.fun and "funShown" or "favShown")
            end
            if v165.fun then
                v_u_162(v165.fav)
            else
                v_u_110 = v_u_108("favorite", v_u_121, "heart", "Having fun?", nil, "Favorite", "Later", v_u_116, nil, v165.test)
            end
        else
            return
        end
    else
        return
    end
end
local function v_u_177(p170, p171, p172) -- name: askAlerts
    -- upvalues: (copy) v_u_2, (copy) v_u_16, (copy) v_u_108, (copy) v_u_34
    if not p170 then
        local function v173()
            -- upvalues: (ref) v_u_2
            return v_u_2:CanPromptOptInAsync()
        end
        local v174, v175 = pcall(v173)
        if not v174 or v175 ~= true then
            return
        end
    end
    if v_u_16.myKey == nil then
        v_u_108("alerts", UDim2.new(0.5, 0, 0, 104), "bell", p171 or "Get game alerts?", p172 or "Events and news", "Yes", "No", function()
            -- upvalues: (ref) v_u_34, (ref) v_u_2
            task.spawn(v_u_34, "alertsAsked")
            local function v176()
                -- upvalues: (ref) v_u_2
                v_u_2:PromptOptIn()
            end
            pcall(v176)
        end, function()
            -- upvalues: (ref) v_u_34
            task.spawn(v_u_34, "alertsAsked")
        end, p170)
    end
end
function v_u_26.afterClaim(p178, p_u_179) -- name: afterClaim
    -- upvalues: (copy) v_u_24, (copy) v_u_26, (copy) v_u_16, (copy) v_u_177
    if p178.ok and (p178.alerts and v_u_24.AskAlerts) then
        task.delay(1.2, function()
            -- upvalues: (ref) v_u_26, (ref) v_u_16, (copy) p_u_179, (ref) v_u_177
            local v180 = os.clock()
            while true do
                for v181, v182 in v_u_26.blockers do
                    if v181 == "firstLobby" or not v182() then
                        continue
                    end
                    v183 = true
                end
                local v183 = false
                if not (v183 or v_u_16.menuOpen) or os.clock() - v180 >= 60 then
                    if p_u_179 then
                        v_u_177(false, "Want a reminder?", (("Tomorrow: %*"):format(p_u_179)))
                    else
                        v_u_177()
                    end
                end
                task.wait(0.25)
            end
        end)
    end
end
function v_u_26.showing() -- name: showing
    -- upvalues: (ref) v_u_58
    return v_u_58 ~= nil
end
local v_u_184 = "off"
local v_u_185 = 0
local v_u_186 = 0
function v_u_26.armFirstLobby() -- name: armFirstLobby
    -- upvalues: (ref) v_u_184, (ref) v_u_185
    if v_u_184 == "off" then
        v_u_184 = "armed"
        v_u_185 = 0
    end
end
local function v_u_190() -- name: stepLobby
    -- upvalues: (ref) v_u_184, (copy) v_u_16, (copy) v_u_25, (ref) v_u_186, (copy) v_u_15
    if v_u_184 ~= "off" and v_u_184 ~= "done" then
        local v187
        if v_u_16.myKey == nil and (v_u_16.practice or 0) == 0 then
            v187 = v_u_25:GetAttribute("ProgressLoaded") == true
        else
            v187 = false
        end
        if v187 then
            if v_u_186 == 0 then
                v_u_186 = os.clock()
            end
        else
            v_u_186 = 0
        end
        local v188 = v_u_15.lobbyStep
        local v189 = v_u_184
        if v187 then
            v187 = os.clock() - v_u_186 >= 1
        end
        v_u_184 = v188(v189, v187, v_u_16.myKey ~= nil)
    end
end
function v_u_26.blockers.firstLobby()
    -- upvalues: (copy) v_u_15, (ref) v_u_184, (ref) v_u_185
    return v_u_15.lobbyCapped(v_u_184, v_u_185)
end
function v_u_26.popped() -- name: popped
    -- upvalues: (ref) v_u_59, (ref) v_u_184, (ref) v_u_185
    v_u_59 = true
    if v_u_184 == "on" then
        v_u_185 = v_u_185 + 1
    end
end
function v_u_26.streakPopped() -- name: streakPopped
    -- upvalues: (ref) v_u_60, (ref) v_u_184, (ref) v_u_185
    v_u_60 = true
    if v_u_184 == "on" then
        v_u_185 = v_u_185 + 1
    end
end
function v_u_26.claimGift() -- name: claimGift
    -- upvalues: (copy) v_u_34, (copy) v_u_24, (copy) v_u_177
    local v191 = v_u_34("gift")
    if v191.ok and (v191.alerts and v_u_24.AskAlerts) then
        task.delay(1.2, v_u_177)
    end
    return v191
end
v_u_26.onJoined = nil
local v_u_192 = false
function v_u_26.clubTileShown() -- name: clubTileShown
    -- upvalues: (ref) v_u_192, (copy) v_u_38, (copy) v_u_24, (copy) v_u_22
    if not (v_u_192 or v_u_38()[v_u_24.ClubItem]) then
        v_u_192 = true
        v_u_22.social("ClubTile", "Shown")
    end
end
function v_u_26.joinClub(p193) -- name: joinClub
    -- upvalues: (copy) v_u_22, (copy) v_u_38, (copy) v_u_24, (copy) v_u_3, (copy) v_u_34, (copy) v_u_25, (copy) v_u_26
    local v194 = p193 or "tile"
    local v195 = v194 == "chip" and "ClubChip" or (v194 == "tile" and "ClubTile" or nil)
    if v_u_38()[v_u_24.ClubItem] then
        return "joined"
    end
    if v195 then
        v_u_22.social(v195, "Yes")
    end
    if v_u_24.GroupId ~= 0 then
        local function v196()
            -- upvalues: (ref) v_u_3, (ref) v_u_24
            return v_u_3:PromptJoinAsync(v_u_24.GroupId)
        end
        local v197, v198 = pcall(v196)
        if not v197 then
            warn("[SocialAsks] the community prompt failed:", v198)
            if v195 then
                v_u_22.social(v195, "Error")
            end
            return "error"
        end
        if v198 == Enum.GroupMembershipStatus.JoinRequestPending then
            if v195 then
                v_u_22.social(v195, "Pending")
            end
            return "pending"
        end
        if v198 ~= Enum.GroupMembershipStatus.Joined and v198 ~= Enum.GroupMembershipStatus.AlreadyMember then
            if v195 then
                v_u_22.social(v195, "Declined")
            end
            return "no"
        end
    end
    for v199 = 1, 4 do
        local v200 = v_u_34("club")
        if v200.ok then
            local v201 = v_u_25:GetAttribute("EquipGoal")
            if v201 == nil or v201 == "" then
                task.spawn(v_u_34, "equip", {
                    ["id"] = v_u_24.ClubItem
                })
            end
            if v_u_26.onJoined then
                v_u_26.onJoined(v_u_24.ClubItem, v_u_26.cardUp)
            end
            if v195 then
                v_u_22.social(v195, "Done")
            end
            return "joined"
        end
        if v199 >= 4 then
            continue
        end
        task.wait(v200.why == "busy" and 3.2 or 4)
    end
    if v195 then
        v_u_22.social(v195, "Error")
    end
    return "error"
end
v_u_26.CHIP_W = 196
v_u_26.CHIP_H = 58
local v_u_202 = {
    ["holder"] = nil,
    ["scale"] = nil,
    ["taken"] = nil,
    ["joining"] = false,
    ["shown"] = false,
    ["wins"] = nil,
    ["since"] = 0,
    ["preview"] = false
}
local function v_u_205() -- name: chipWanted
    -- upvalues: (copy) v_u_24, (copy) v_u_26, (copy) v_u_25, (copy) v_u_16, (copy) v_u_202, (copy) v_u_38
    if not v_u_24.ClubChip.On or (not v_u_26.clubOn() or (v_u_25:GetAttribute("ProgressLoaded") ~= true or v_u_16.guide)) then
        return false
    end
    if v_u_202.preview then
        return true
    end
    local v203 = not v_u_38()[v_u_24.ClubItem]
    if v203 then
        local v204 = v_u_202.taken
        if v204 then
            v204 = v_u_202.taken()
        end
        v203 = not v204
    end
    return v203
end
local function v_u_206() -- name: bounce
    -- upvalues: (copy) v_u_202, (copy) v_u_19
    if v_u_202.scale then
        v_u_19.pop(v_u_202.scale, 0.82, 1.16, 0.5)
    end
end
function v_u_26.clubChip(p207, p208, p209) -- name: clubChip
    -- upvalues: (copy) v_u_202, (copy) v_u_19, (copy) v_u_17, (copy) v_u_24, (copy) v_u_23, (copy) v_u_18, (copy) v_u_38, (copy) v_u_26
    v_u_202.taken = p209
    local v210 = v_u_19.button(p207, 58, p208, Vector2.new(0.5, 0))
    v210.hit.Size = UDim2.fromOffset(196, 58)
    local v211 = v210.face
    v_u_19.halo(v210.hit)
    v_u_19.glassSkin(v211, "button", 14)
    v_u_17.render(v211, v_u_24.ClubItem, "goal", 4, 4, 62, 50)
    local v212 = v_u_19.text(v211, "Free goal", v_u_23)
    v212.TextXAlignment = Enum.TextXAlignment.Left
    v212.Position = UDim2.fromOffset(70, 5)
    v212.Size = UDim2.fromOffset(120, v_u_23)
    local v213 = v_u_19.box(v211, UDim2.fromOffset(72, 24), UDim2.fromOffset(70, 29))
    v_u_19.glassSkin(v213, "volt", 8)
    v_u_19.text(v213, "Join", v_u_23, {
        ["colour"] = nil,
        ["shadow"] = 0,
        ["colour"] = v_u_19.G.ink
    }).Size = UDim2.fromScale(1, 1)
    v_u_202.holder = v210.hit
    local v214 = Instance.new("UIScale")
    v214.Parent = v210.hit
    v_u_202.scale = v214
    v210.hit.Visible = false
    v210.tap.Activated:Connect(function()
        -- upvalues: (ref) v_u_202, (ref) v_u_18, (ref) v_u_38, (ref) v_u_24, (ref) v_u_26
        if not v_u_202.joining then
            v_u_18.play("tap")
            v_u_202.joining = true
            task.spawn(function()
                -- upvalues: (ref) v_u_202, (ref) v_u_38, (ref) v_u_24, (ref) v_u_26
                if v_u_202.preview and v_u_38()[v_u_24.ClubItem] then
                    if v_u_26.onJoined then
                        v_u_26.onJoined(v_u_24.ClubItem, false)
                    end
                else
                    v_u_26.joinClub(v_u_202.preview and "test" or "chip")
                end
                v_u_202.joining = false
            end)
        end
    end)
end
local function v_u_225() -- name: stepChip
    -- upvalues: (copy) v_u_202, (copy) v_u_205, (copy) v_u_25, (copy) v_u_28, (ref) v_u_58, (copy) v_u_26, (copy) v_u_22, (copy) v_u_24, (copy) v_u_19
    local v215 = v_u_202.holder
    if v215 then
        local v216 = v_u_205()
        v215.Visible = v216
        if v_u_202.wins == nil and v_u_25:GetAttribute("ProgressLoaded") == true then
            local v217 = v_u_28
            v_u_202.wins = tonumber(v217("Wins")) or 0
        end
        local v218 = v215:FindFirstAncestorOfClass("ScreenGui")
        if v216 and (v218 and v218.Enabled) then
            local v219 = os.clock()
            if v_u_202.since == 0 then
                v_u_202.since = v219
            end
            if not v_u_202.shown and (not v_u_202.preview and v_u_58 == nil) then
                for v220, v221 in v_u_26.blockers do
                    if v220 == "firstLobby" or not v221() then
                        continue
                    end
                    v222 = true
                end
                local v222 = false
                if not v222 and v219 - v_u_202.since >= 1 then
                    v_u_202.shown = true
                    v_u_22.social("ClubChip", "Shown")
                end
            end
            local v223 = v_u_28
            local v224 = tonumber(v223("Wins")) or 0
            if v_u_202.wins and (v_u_202.wins < v224 and v219 - v_u_202.since >= v_u_24.ClubChip.Bounce) then
                v_u_202.wins = v224
                if v_u_202.scale then
                    v_u_19.pop(v_u_202.scale, 0.82, 1.16, 0.5)
                end
            end
        else
            v_u_202.since = 0
        end
    else
        return
    end
end
local v_u_226 = {
    "Sun",
    "Mon",
    "Tue",
    "Wed",
    "Thu",
    "Fri",
    "Sat"
}
local v_u_227 = {
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec"
}
local function v_u_235(p228) -- name: whenText
    -- upvalues: (copy) v_u_11, (copy) v_u_226, (copy) v_u_227
    local v229 = v_u_11.startOf(p228)
    if v229 then
        local v230 = DateTime.fromUnixTimestamp(v229):ToLocalTime()
        local v231 = v230.Hour % 12
        local v232 = os.date("*t", v229)
        local v233
        if type(v232) == "table" then
            v233 = v_u_226[v232.wday]
        else
            v233 = nil
        end
        local v234 = ("%* %*"):format(v231 == 0 and 12 or v231, v230.Hour < 12 and "AM" or "PM")
        if v229 - os.time() > 518400 then
            return ("%* %* %* \194\183 %*"):format(v233 or "", v_u_227[v230.Month], v230.Day, v234)
        else
            return ("%* %*"):format(v233 or "", v234)
        end
    else
        return nil
    end
end
local function v_u_245(p_u_236, p237, p238, p_u_239) -- name: showEvent
    -- upvalues: (copy) v_u_108, (copy) v_u_7, (copy) v_u_22, (copy) v_u_24, (ref) v_u_58
    local v_u_243 = v_u_108("event", UDim2.new(0.5, 0, 0, 104), "calendar", p237, p238 or "Coming soon", "I\'m in", "Later", function()
        -- upvalues: (copy) p_u_239, (ref) v_u_7, (copy) p_u_236, (ref) v_u_22
        if p_u_239 then
            return
        else
            local function v240()
                -- upvalues: (ref) v_u_7, (ref) p_u_236
                return v_u_7:PromptRsvpToEventAsync(p_u_236)
            end
            local v241, v242 = pcall(v240)
            if v241 then
                if v242 == Enum.RsvpStatus.Going then
                    v_u_22.social("Event", "Done")
                end
            else
                warn("[SocialAsks] the event prompt failed:", v242)
            end
        end
    end, nil, p_u_239)
    task.delay(v_u_24.CardTime, function()
        -- upvalues: (ref) v_u_58, (copy) v_u_243, (ref) v_u_22
        if v_u_58 == v_u_243 then
            local v244 = v_u_58
            if not v244 then
                return
            end
            v_u_58 = nil
            if v244.log and not v244.answered then
                v_u_22.social(v244.log, "Closed")
            end
            v244.spot.close()
        end
    end)
end
local function v_u_269(p246) -- name: tryEvent
    -- upvalues: (copy) v_u_7, (copy) v_u_16, (copy) v_u_25, (copy) v_u_26, (ref) v_u_58, (copy) v_u_11, (copy) v_u_34, (copy) v_u_245, (copy) v_u_235
    -- block 53
    local function v247()
        -- upvalues: (ref) v_u_7
        return v_u_7:GetUpcomingExperienceEventsAsync()
    end
    local v248, v249 = pcall(v247)
    if not v248 or type(v249) ~= "table" then
        if not v248 then
            warn("[SocialAsks] no events:", v249)
        end
        if not p246 then
            return false
        end
        v_u_245("test", "Cup Day", "Sat 5 PM", true)
        return true
    end
    local v250, v251, v252
    -- GenericForInit
v250, v251, v252 = v249, nil, nil
[internal control] = v252
-- end GenericForInit
    local v253, v_u_254
    -- GenericForNext
v253, v_u_254 = v250(v251, [internal control])
if v253 ~= nil
[internal control] = v253
-- end GenericForNext
    -- block 2
    goto l49
    ::l4::
    if not p246 then
        local v255 = v_u_16.myKey == nil and not (v_u_16.menuOpen or v_u_16.guide)
        if v255 then
            v255 = v_u_25:GetAttribute("ProgressLoaded") == true
        end
        if not v255 then
            return false
        end
        for _, v256 in v_u_26.blockers do
            if not v256() then
                continue
            end
            v257 = true
        end
        local v257 = false
        if v257 or v_u_58 then
            return false
        end
    end
    local v258, v_u_259 = pcall(function()
        -- upvalues: (copy) v_u_254
        return v_u_254.Id
    end)
    local v_u_260 = false
    local function v261()
        -- upvalues: (ref) v_u_260, (copy) v_u_254
        v_u_260 = v_u_254.HasStarted == true
    end
    pcall(v261)
    if not v258 or (type(v_u_259) ~= "string" or v_u_260) then
        continue
    end
    local function v262()
        -- upvalues: (ref) v_u_7, (copy) v_u_259
        return v_u_7:GetEventRsvpStatusAsync(v_u_259)
    end
    local v263, v264 = pcall(v262)
    if not v263 or v264 ~= Enum.RsvpStatus.None then
        continue
    end
    local v265 = v_u_11.startOf(v_u_254)
    if not p246 and v_u_34("event", {
        ["id"] = nil,
        ["start"] = nil,
        ["peek"] = true,
        ["id"] = v_u_259,
        ["start"] = v265
    }).due ~= true then
        continue
    end
    if p246 then
        v_u_245(v_u_259, v_u_11.title(v_u_254, v_u_259), v_u_235(v_u_254), false)
        if not p246 then
            task.spawn(v_u_34, "event", {
                ["id"] = v_u_259,
                ["start"] = v265
            })
        end
        return true
    end
    local v266 = v_u_16.myKey == nil and not (v_u_16.menuOpen or v_u_16.guide)
    if v266 then
        v266 = v_u_25:GetAttribute("ProgressLoaded") == true
    end
    if not v266 then
        return false
    end
    for _, v267 in v_u_26.blockers do
        if not v267() then
            continue
        end
        v268 = true
    end
    local v268 = false
    if v268 or v_u_58 then
        return false
    end
    v_u_245(v_u_259, v_u_11.title(v_u_254, v_u_259), v_u_235(v_u_254), false)
    if not p246 then
        task.spawn(v_u_34, "event", {
            ["id"] = v_u_259,
            ["start"] = v265
        })
    end
    return true
    -- block 5
    goto l4
    ::l49::
    if not p246 then
        return false
    end
    v_u_245("test", "Cup Day", "Sat 5 PM", true)
    return true
end
local v_u_270 = 0
local v_u_271 = false
local function v_u_276() -- name: stepEvent
    -- upvalues: (copy) v_u_16, (copy) v_u_25, (ref) v_u_270, (ref) v_u_58, (copy) v_u_22, (copy) v_u_26, (ref) v_u_271, (ref) v_u_59, (ref) v_u_60, (copy) v_u_24, (copy) v_u_269, (ref) v_u_184, (ref) v_u_185
    local v272 = v_u_16.myKey == nil and not (v_u_16.menuOpen or v_u_16.guide)
    if v272 then
        v272 = v_u_25:GetAttribute("ProgressLoaded") == true
    end
    if v272 then
        if v_u_270 == 0 then
            v_u_270 = os.clock()
        end
        for _, v273 in v_u_26.blockers do
            if not v273() then
                continue
            end
            v274 = true
        end
        local v274 = false
        if v274 then
            v_u_270 = os.clock()
        end
        if not v_u_271 and (not v_u_59 and (not v_u_60 and (not v_u_58 and os.clock() - v_u_270 >= v_u_24.EventDelay))) then
            v_u_271 = true
            task.spawn(function()
                -- upvalues: (ref) v_u_269, (ref) v_u_59, (ref) v_u_184, (ref) v_u_185
                if v_u_269(false) then
                    v_u_59 = true
                    if v_u_184 == "on" then
                        v_u_185 = v_u_185 + 1
                    end
                end
            end)
        end
    else
        v_u_270 = 0
        if v_u_58 and v_u_58.kind == "event" then
            local v275 = v_u_58
            if not v275 then
                return
            end
            v_u_58 = nil
            if v275.log and not v275.answered then
                v_u_22.social(v275.log, "Closed")
            end
            v275.spot.close()
        end
        return
    end
end
local function v_u_281() -- name: devKeys
    -- upvalues: (copy) v_u_21, (copy) v_u_34, (copy) v_u_202, (copy) v_u_206, (copy) v_u_177, (copy) v_u_269, (ref) v_u_59, (ref) v_u_60, (ref) v_u_271, (copy) v_u_8
    if v_u_21.on() then
        v_u_21.add("PREVIEWS", "FAVORITE CARD", function()
            -- upvalues: (ref) v_u_21, (ref) v_u_34
            v_u_21.close()
            v_u_34("devSocial", {
                ["what"] = "favorite"
            })
            return nil
        end)
        v_u_21.add("PREVIEWS", "CLUB CHIP", function()
            -- upvalues: (ref) v_u_202, (ref) v_u_21, (ref) v_u_206
            v_u_202.preview = not v_u_202.preview
            if v_u_202.preview then
                v_u_21.close()
                task.delay(0.6, v_u_206)
            end
            return v_u_202.preview and "the club chip shows in the Hub (again to hide it)" or "the club chip is back to normal"
        end)
        v_u_21.add("PREVIEWS", "FUN CHECK", function()
            -- upvalues: (ref) v_u_21, (ref) v_u_34
            v_u_21.close()
            v_u_34("devSocial", {
                ["what"] = "fun"
            })
            return nil
        end)
        v_u_21.add("PREVIEWS", "ALERTS CARD", function()
            -- upvalues: (ref) v_u_21, (ref) v_u_177
            v_u_21.close()
            task.spawn(v_u_177, true)
            return nil
        end)
        v_u_21.add("PREVIEWS", "EVENT CARD", function()
            -- upvalues: (ref) v_u_21, (ref) v_u_269
            v_u_21.close()
            task.spawn(v_u_269, true)
            return nil
        end)
        v_u_21.add("PREVIEWS", "GIFT AGAIN", function()
            -- upvalues: (ref) v_u_34
            v_u_34("devSocial", {
                ["what"] = "gift"
            })
            return "today\'s gift is unclaimed (FREE in SHOP)"
        end)
        v_u_21.add("PREVIEWS", "SATURDAY GIFT", function()
            -- upvalues: (ref) v_u_34
            v_u_34("devSocial", {
                ["what"] = "saturday"
            })
            return "Saturday\'s gift was claimed for you"
        end)
        v_u_21.add("PREVIEWS", "RESET ASKS", function()
            -- upvalues: (ref) v_u_59, (ref) v_u_60, (ref) v_u_271, (ref) v_u_34
            v_u_59 = false
            v_u_60 = false
            v_u_271 = false
            v_u_34("devSocial", {
                ["what"] = "reset"
            })
            return "every ask is fresh; the club goal taken back"
        end)
        v_u_8.InputBegan:Connect(function(p277, p278)
            -- upvalues: (ref) v_u_8, (ref) v_u_34, (ref) v_u_177, (ref) v_u_269, (ref) v_u_59, (ref) v_u_60, (ref) v_u_271
            if p278 then
                return
            else
                local v279 = p277.KeyCode
                if v279 == Enum.KeyCode.Seven and v_u_8:IsKeyDown(Enum.KeyCode.LeftControl) then
                    print("[SocialAsks] DEV: the fun check (its answers count)")
                    v_u_34("devSocial", {
                        ["what"] = "fun"
                    })
                    return
                elseif v279 == Enum.KeyCode.Seven and v_u_8:IsKeyDown(Enum.KeyCode.LeftShift) then
                    print("[SocialAsks] DEV: the alerts card (Roblox\'s own check skipped)")
                    task.spawn(v_u_177, true)
                    return
                elseif v279 == Enum.KeyCode.Seven then
                    print("[SocialAsks] DEV: the favorite card")
                    v_u_34("devSocial", {
                        ["what"] = "favorite"
                    })
                    return
                elseif v279 == Enum.KeyCode.Eight then
                    local v280 = v_u_8:IsKeyDown(Enum.KeyCode.LeftShift)
                    print((("[SocialAsks] DEV: %*"):format(v280 and "Saturday\'s gift (claimed)" or "today\'s gift again")))
                    v_u_34("devSocial", {
                        ["what"] = v280 and "saturday" or "gift"
                    })
                    return
                elseif v279 == Enum.KeyCode.Nine then
                    print("[SocialAsks] DEV: an event card")
                    task.spawn(v_u_269, true)
                elseif v279 == Enum.KeyCode.Zero then
                    print("[SocialAsks] DEV: every ask reset (the club goal taken back)")
                    v_u_59 = false
                    v_u_60 = false
                    v_u_271 = false
                    v_u_34("devSocial", {
                        ["what"] = "reset"
                    })
                end
            end
        end)
    end
end
function v_u_26.start() -- name: start
    -- upvalues: (copy) v_u_19, (copy) v_u_25, (ref) v_u_44, (ref) v_u_45, (copy) v_u_12, (ref) v_u_109, (copy) v_u_1, (copy) v_u_34, (copy) v_u_22, (copy) v_u_6, (ref) v_u_58, (copy) v_u_120, (copy) v_u_16, (copy) v_u_190, (copy) v_u_169, (copy) v_u_276, (copy) v_u_225, (copy) v_u_281
    local _, v282 = v_u_19.screen("SocialAsks", 45, "none", v_u_25:WaitForChild("PlayerGui"))
    v_u_44 = v282.Parent
    v_u_45 = v282
    v_u_19.freeMouseWhile(v_u_44)
    v_u_44.Enabled = false
    v_u_12.ShopEvent.OnClientEvent:Connect(function(p283, p284)
        -- upvalues: (ref) v_u_109
        if p283 == "favorite" and type(p284) == "table" then
            local v285 = {
                ["wins"] = nil,
                ["test"] = nil,
                ["sawUp"] = false,
                ["fun"] = nil,
                ["fav"] = nil
            }
            local v286 = p284.wins
            v285.wins = tonumber(v286) or 0
            v285.test = p284.test == true
            v285.fun = p284.fun == true
            v285.fav = p284.fav == true
            v_u_109 = v285
        end
    end)
    v_u_1.PromptSetFavoriteCompleted:Connect(function(p287)
        -- upvalues: (ref) v_u_34, (ref) v_u_22
        if p287 == Enum.AvatarPromptResult.Success then
            task.spawn(v_u_34, "favYes")
            v_u_22.social("Favorite", "Done")
        elseif p287 == Enum.AvatarPromptResult.Failed then
            warn("[SocialAsks] the favorite prompt failed (PlaceId as an Asset is unconfirmed)")
        end
    end)
    v_u_6.Heartbeat:Connect(function()
        -- upvalues: (ref) v_u_58, (ref) v_u_120, (ref) v_u_16, (ref) v_u_22, (ref) v_u_190, (ref) v_u_169, (ref) v_u_276, (ref) v_u_225, (ref) v_u_44, (ref) v_u_45
        local v288 = v_u_58 and not v_u_120[v_u_58.kind] and (v_u_16.myKey ~= nil and v_u_58)
        if v288 then
            v_u_58 = nil
            if v288.log and not v288.answered then
                v_u_22.social(v288.log, "Closed")
            end
            v288.spot.close()
        end
        v_u_190()
        v_u_169()
        v_u_276()
        v_u_225()
        v_u_44.Enabled = v_u_58 ~= nil and true or v_u_45:FindFirstChild("Spotlight") ~= nil
    end)
    v_u_281()
end
return v_u_26
