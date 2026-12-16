local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v_u_3 = game:GetService("GuiService")
local v_u_4 = game:GetService("TextChatService")
local v_u_5 = game:GetService("MarketplaceService")
local v_u_6 = game:GetService("ReplicatedStorage")
local v7 = v_u_6:WaitForChild("Shared")
local v_u_8 = require(v7.Config)
local v_u_9 = require(v7.Shop)
local v_u_10 = require(v7.Looks)
local v_u_11 = require(v7.LookFit)
local v_u_12 = require(v7.Net)
local v_u_13 = require(script.Parent.State)
local v_u_14 = require(script.Parent.Camera)
local v_u_15 = require(script.Parent.Anim)
local v_u_16 = require(script.Parent.Sfx)
local v_u_17 = require(script.Parent.UIKit)
local v_u_18 = require(script.Parent.Admin)
local v_u_19 = require(script.Parent.ShopIcons)
local v_u_20 = require(script.Parent.ShopFx)
local v_u_21 = require(script.Parent.Packs)
local v_u_22 = require(script.Parent.StreakCard)
local v_u_23 = require(script.Parent.MatchIntro)
local v_u_24 = require(script.Parent.LockerGuide)
local v_u_25 = require(script.Parent.PurchaseJoy)
local v_u_26 = require(script.Parent.Storefront)
local v_u_27 = require(script.Parent.Seen)
local v_u_28 = require(script.Parent.Gifting)
local v_u_29 = require(script.Parent.LockerRoom)
local v_u_30 = require(script.Parent.RoadScreen)
local v_u_31 = require(script.Parent.SocialAsks)
local v_u_32 = require(script.Parent.ShopAsk)
local v_u_33 = require(v7.Titles)
local v_u_34 = v_u_17.C
local v_u_35 = v_u_17.M
local v_u_36 = v_u_17.words
local v_u_37 = v_u_17.MIN_TEXT
local v_u_38 = v_u_19.ROBUX
local v_u_39 = {}
local v_u_40 = v_u_1.LocalPlayer
local function v_u_42(p41) -- name: attr
    -- upvalues: (copy) v_u_40
    return v_u_40:GetAttribute(p41)
end
local v_u_43 = ""
local v_u_44 = {}
local function v_u_48(p45) -- name: owns
    -- upvalues: (copy) v_u_40, (ref) v_u_43, (ref) v_u_44, (copy) v_u_9
    local v46 = v_u_40:GetAttribute("Owned")
    if type(v46) ~= "string" then
        return false
    end
    if v46 ~= v_u_43 then
        v_u_43 = v46
        v_u_44 = {}
        for v47 in string.gmatch(v46, "[^,]+") do
            v_u_44[v47] = true
        end
    end
    return v_u_44[p45] == true and true or v_u_9.free(p45)
end
local function v_u_51(p49) -- name: equipped
    -- upvalues: (copy) v_u_9, (copy) v_u_42, (copy) v_u_40
    if p49 == "dance" then
        return v_u_9.danceOf(v_u_42("EquipDance"))
    end
    if p49 == "blast" then
        return v_u_9.blastOf(v_u_42("EquipBlast"))
    end
    local v50 = v_u_40:GetAttribute(p49 == "goal" and "EquipGoal" or "EquipGlove")
    return type(v50) ~= "string" and "" or v50
end
local function v_u_53() -- name: coins
    -- upvalues: (copy) v_u_40
    local v52 = v_u_40:GetAttribute("Coins")
    return type(v52) ~= "number" and 0 or v52
end
local function v_u_57(p54) -- name: fmt
    local v55 = math.floor(p54)
    local v56 = tostring(v55)
    return string.reverse((string.gsub(string.reverse(v56), "(%d%d%d)", "%1,"))):gsub("^,", "")
end
local function v_u_63(p_u_58, p_u_59) -- name: ask
    -- upvalues: (copy) v_u_12
    local function v60()
        -- upvalues: (ref) v_u_12, (copy) p_u_58, (copy) p_u_59
        return v_u_12.ShopRequest:InvokeServer(p_u_58, p_u_59)
    end
    local v61, v62 = pcall(v60)
    return (not v61 or type(v62) ~= "table") and {
        ["ok"] = false,
        ["why"] = "net"
    } or v62
end
local v_u_64 = {}
local v_u_65 = Instance.new("Folder")
v_u_65.Name = "LockerFx"
v_u_65.Parent = workspace
local v_u_66 = nil
local v_u_67 = false
local function v_u_84() -- name: buildKeeper
    -- upvalues: (ref) v_u_67, (ref) v_u_66, (copy) v_u_40, (copy) v_u_29, (copy) v_u_10, (ref) v_u_64, (copy) v_u_15
    if v_u_67 then
        return
    else
        v_u_67 = true
        if v_u_66 then
            v_u_66:Destroy()
            v_u_66 = nil
        end
        local v_u_68 = v_u_40.Character
        local v69
        if v_u_68 then
            v69 = v_u_68:FindFirstChildOfClass("Humanoid")
        else
            v69 = v_u_68
        end
        if v_u_68 and (v69 and v69.RigType == Enum.HumanoidRigType.R15) then
            local v70 = v_u_68.Archivable
            v_u_68.Archivable = true
            local v71, v_u_72 = pcall(function()
                -- upvalues: (copy) v_u_68
                return v_u_68:Clone()
            end)
            v_u_68.Archivable = v70
            if v71 and v_u_72 then
                v_u_72.Name = "LockerKeeper"
                local v73 = v_u_72:FindFirstChild("Gloves")
                if v73 then
                    v73:Destroy()
                end
                for _, v74 in v_u_72:GetDescendants() do
                    if v74:IsA("BaseScript") or (v74:IsA("ModuleScript") or (v74:IsA("ForceField") or v74:IsA("BillboardGui"))) then
                        v74:Destroy()
                    else
                        if not v74:IsA("BasePart") then
                            continue
                        end
                        v74.CanCollide = false
                        v74.CanQuery = false
                        v74.CanTouch = false
                        v74.LocalTransparencyModifier = 0
                    end
                end
                local v_u_75 = v_u_72:FindFirstChildOfClass("Humanoid")
                local v76 = v_u_72:FindFirstChild("HumanoidRootPart")
                if v_u_75 and v76 then
                    v_u_75.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                    v_u_75.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
                    pcall(function()
                        -- upvalues: (copy) v_u_75
                        v_u_75.EvaluateStateMachine = false
                    end)
                    if not v_u_75:FindFirstChildOfClass("Animator") then
                        Instance.new("Animator").Parent = v_u_75
                    end
                    v76.Anchored = true
                    local v77 = v_u_29.spot().Position
                    local v78 = v_u_75.HipHeight + v76.Size.Y / 2
                    local v79 = v77 + Vector3.new(0, v78, 0)
                    v76.CFrame = CFrame.lookAt(v79, v79 + v_u_29.spot().LookVector)
                    v_u_72.Parent = v_u_29.get().model
                    v_u_66 = v_u_72
                    v_u_29.setKeeper(v_u_72)
                    local v80 = v_u_10.dressGloves
                    local v81 = v_u_64.glove
                    if v81 == nil then
                        local v82 = v_u_40:GetAttribute("EquipGlove")
                        v81 = type(v82) ~= "string" and "" or v82
                    end
                    v80(v_u_72, v81)
                    task.spawn(function()
                        -- upvalues: (ref) v_u_15, (copy) v_u_72, (ref) v_u_66
                        local v83 = v_u_15.new(v_u_72)
                        if v83 and v_u_66 == v_u_72 then
                            v_u_15.setActive(v83, true)
                        end
                    end)
                    v_u_67 = false
                else
                    v_u_72:Destroy()
                    v_u_67 = false
                end
            else
                v_u_67 = false
                return
            end
        else
            v_u_67 = false
            return
        end
    end
end
local v_u_85 = { "LeftHand", "RightHand" }
local v_u_86 = {
    ["Attachment"] = true,
    ["SpecialMesh"] = true,
    ["SurfaceAppearance"] = true,
    ["Decal"] = true
}
local v_u_87 = nil
local v_u_88 = nil
local v_u_89 = false
local v_u_90 = 0
local function v_u_123(p91, p92, p93, p94) -- name: wristAt
    -- upvalues: (copy) v_u_8
    local v95 = v_u_8.Locker.Gloves
    local v96 = CFrame.Angles
    local v97 = v95.Splay
    local v98 = v96(0, 0, -math.rad(v97))
    local v99 = v98:VectorToWorldSpace(Vector3.new(0, 0, 1))
    local v100 = v98:VectorToWorldSpace(Vector3.new(0, -1, 0))
    local v101 = CFrame.fromMatrix
    local v102 = v95.X * p93
    local v103 = v95.Y * p93
    local v104 = v95.Z * p93
    local v105 = v101(Vector3.new(v102, v103, v104), v99, v100)
    if p92 < 0 then
        local v106, v107, v108, v109, v110, v111, v112, v113, v114, v115, v116, v117 = v105:GetComponents()
        v105 = CFrame.new(-v106, v107, v108, v109, -v110, -v111, -v112, v113, v114, -v115, v116, v117)
    end
    local v118 = v95.Beside
    local v119
    if p94 then
        local v120 = v118.Shift
        local v121 = -v118.Drop
        v119 = Vector3.new(v120, v121, 0)
    else
        local v122 = v95.Shift
        v119 = Vector3.new(v122, 0, 0)
    end
    return p91 * CFrame.new(v119 * p93) * v105
end
local v_u_124 = 1
local function v_u_161(p125, p126) -- name: showHands
    -- upvalues: (ref) v_u_88, (ref) v_u_87, (ref) v_u_66, (copy) v_u_8, (copy) v_u_85, (copy) v_u_86, (copy) v_u_11, (ref) v_u_124, (copy) v_u_123, (ref) v_u_90, (copy) v_u_65, (copy) v_u_10, (ref) v_u_64, (copy) v_u_40, (copy) v_u_2
    if v_u_88 then
        v_u_88:Disconnect()
        v_u_88 = nil
    end
    if v_u_87 then
        v_u_87:Destroy()
        v_u_87 = nil
    end
    local v127 = v_u_66
    if v127 then
        local v_u_128 = v_u_8.Locker.Gloves
        local v129 = Instance.new("Model")
        v129.Name = "LockerHands"
        local v130 = {}
        for _, v131 in v_u_85 do
            local v132 = v127:FindFirstChild(v131)
            if not (v132 and v132:IsA("BasePart")) then
                v129:Destroy()
                return
            end
            local v133 = v132:Clone()
            for _, v134 in v133:GetChildren() do
                if v_u_86[v134.ClassName] then
                    continue
                end
                v134:Destroy()
            end
            v133.Anchored = true
            v133.CanCollide = false
            v133.CanQuery = false
            v133.CanTouch = false
            v133.CastShadow = false
            v133.LocalTransparencyModifier = 0
            v133.Parent = v129
            v130[v131] = v133
        end
        local v_u_135 = {}
        for _, v136 in { -1, 1 } do
            local v137 = v136 < 0 and "Left" or "Right"
            local v138 = v130[v137 .. "Hand"]
            local v139 = v_u_11.gloveScale(v138.Size)
            v_u_124 = v139
            local v140 = v138:FindFirstChild((("%*WristRigAttachment"):format(v137)))
            local v141
            if v140 and v140:IsA("Attachment") then
                v141 = v140.Position
            else
                local v142 = v138.Size.Y / 2
                v141 = Vector3.new(0, v142, 0)
            end
            local v143 = CFrame.new(0, -v_u_128.Peg * v139, 0)
            local v144 = {
                ["side"] = nil,
                ["hand"] = nil,
                ["wrist"] = nil,
                ["peg"] = nil,
                ["top"] = nil,
                ["middle"] = Vector3.new(0, 0, 0),
                ["side"] = v136,
                ["hand"] = v138,
                ["wrist"] = v_u_123(p125, v136, v139, p126),
                ["peg"] = v143,
                ["top"] = CFrame.new(-v141)
            }
            table.insert(v_u_135, v144)
        end
        v_u_90 = 0
        local v_u_145 = p125.UpVector
        local function v_u_155(p146) -- name: pose
            -- upvalues: (copy) v_u_145, (ref) v_u_90, (copy) v_u_135, (copy) v_u_128
            local v147 = CFrame.fromAxisAngle(v_u_145, v_u_90)
            for _, v148 in v_u_135 do
                local v149 = v_u_128.Sway
                local v150 = math.rad(v149)
                local v151 = 6.283185307179586 * p146 / v_u_128.Period + (v148.side < 0 and 0 or v_u_128.Step)
                local v152 = v150 * math.sin(v151)
                local v153 = v148.wrist * v148.peg * CFrame.Angles(v152, 0, 0) * v148.peg:Inverse() * v148.top
                local v154 = v148.hand
                if v_u_90 ~= 0 then
                    v153 = CFrame.new(v148.middle) * v147 * CFrame.new(-v148.middle) * v153
                end
                v154.CFrame = v153
            end
        end
        v_u_155(0)
        for _, v156 in v_u_135 do
            v156.middle = v156.hand.Position
        end
        v129.Parent = v_u_65
        local v157 = v_u_10.dressGloves
        local v158 = v_u_64.glove
        if v158 == nil then
            local v159 = v_u_40:GetAttribute("EquipGlove")
            v158 = type(v159) ~= "string" and "" or v159
        end
        v157(v129, v158)
        v_u_87 = v129
        local v_u_160 = os.clock()
        v_u_88 = v_u_2.RenderStepped:Connect(function()
            -- upvalues: (copy) v_u_155, (copy) v_u_160
            v_u_155(os.clock() - v_u_160)
        end)
    end
end
local function v_u_171() -- name: refreshSpot
    -- upvalues: (copy) v_u_1, (copy) v_u_29, (ref) v_u_64, (copy) v_u_40, (copy) v_u_10, (ref) v_u_87, (ref) v_u_66
    local v162 = v_u_1.LocalPlayer.UserId
    local v163 = v_u_29.get()
    for _, v164 in { v163.goal, v163.big } do
        if not v164.Parent or v164 ~= v163.big and v163.big.Parent ~= nil then
            continue
        end
        local v165 = v_u_64.goal
        if v165 == nil then
            local v166 = v_u_40:GetAttribute("EquipGoal")
            v165 = type(v166) ~= "string" and "" or v166
        end
        if v_u_10.wears(v164, v165, v162) then
            continue
        end
        v_u_10.goalSkin(v164, v165, v162)
    end
    if v_u_87 and v_u_87.Parent then
        local v167 = v_u_64.glove
        if v167 == nil then
            local v168 = v_u_40:GetAttribute("EquipGlove")
            v167 = type(v168) ~= "string" and "" or v168
        end
        if v_u_87:GetAttribute("Gloves") ~= v167 then
            v_u_10.dressGloves(v_u_87, v167)
        end
    end
    if v_u_66 and v_u_66.Parent then
        local v169 = v_u_64.glove
        if v169 == nil then
            local v170 = v_u_40:GetAttribute("EquipGlove")
            v169 = type(v170) ~= "string" and "" or v170
        end
        if v_u_66:GetAttribute("Gloves") ~= v169 then
            v_u_10.dressGloves(v_u_66, v169)
            v_u_29.setKeeper(v_u_66)
        end
    end
end
local function v_u_184(p172) -- name: view
    -- upvalues: (copy) v_u_29, (copy) v_u_8, (ref) v_u_66
    local v173 = v_u_29.spot().Position
    if p172 ~= "glove" then
        return v_u_29.view("goals")
    end
    local v174 = v_u_8.Locker.Gloves
    local v175 = v_u_66
    if v175 then
        v175 = v_u_66:FindFirstChild("Head")
    end
    local v176
    if v175 then
        local v177 = v175.Position
        local v178 = v174.EyeUp
        v176 = v177 + Vector3.new(0, v178, 0)
    else
        v176 = v173 + Vector3.new(0, 4.6, 0)
    end
    local v179 = v_u_29.spot().LookVector
    local v180 = {}
    local v181 = CFrame.lookAt(v176, v176 + v179)
    local v182 = CFrame.Angles
    local v183 = v174.Pitch
    v180.cframe = v181 * v182(-math.rad(v183), 0, 0)
    v180.fov = v174.Fov
    return v180
end
local function v_u_190(p185, p186, p187, p188) -- name: pill
    -- upvalues: (copy) v_u_17
    p185.BackgroundColor3 = p186
    p185.BackgroundTransparency = 0
    local v189 = Instance.new("UICorner")
    v189.CornerRadius = UDim.new(0.5, 0)
    v189.Parent = p185
    v_u_17.border(p185, p188, p187, Enum.LineJoinMode.Round)
end
local function v_u_204(p191, p_u_192, p193, p_u_194, p195, p196, p_u_197) -- name: iconWords
    -- upvalues: (copy) v_u_17
    local v_u_198 = v_u_17.text(p191, p193, p_u_194, {
        ["colour"] = p195,
        ["font"] = v_u_17.BODY
    })
    v_u_198.AnchorPoint = Vector2.new(0, 0.5)
    v_u_198.TextXAlignment = Enum.TextXAlignment.Left
    local v_u_199
    if p196 then
        v_u_199 = p196(p191)
    else
        v_u_199 = nil
    end
    local function v203() -- name: place
        -- upvalues: (ref) v_u_17, (copy) v_u_198, (copy) v_u_199, (copy) p_u_197, (copy) p_u_192, (copy) p_u_194
        local v200 = v_u_17.textWidth(v_u_198)
        local v201 = not v_u_199 and 0 or v_u_199.Size.X.Offset + (p_u_197 or 6)
        local v202 = (p_u_192 - (v200 + v201)) / 2
        if v_u_199 then
            v_u_199.Position = UDim2.new(0, v202 + v_u_199.Size.X.Offset / 2, 0.5, 0)
        end
        v_u_198.Size = UDim2.fromOffset(v200 + 4, p_u_194)
        v_u_198.Position = UDim2.new(0, v202 + v201, 0.5, 0)
    end
    v_u_198:GetPropertyChangedSignal("TextBounds"):Connect(v203)
    v203()
    return v_u_198
end
local v_u_205 = {
    ["open"] = false,
    ["tab"] = "locker",
    ["kind"] = "glove",
    ["sel"] = nil,
    ["modal"] = nil,
    ["short"] = nil,
    ["trying"] = nil,
    ["revealing"] = false,
    ["switch"] = nil,
    ["SWITCH_H"] = 46,
    ["GS"] = nil,
    ["PP"] = nil,
    ["infoBottom"] = 0,
    ["blastOn"] = nil,
    ["switch"] = {},
    ["GS"] = require(script.Parent.GlassShop),
    ["PP"] = require(script.Parent.ProductPrice)
}
local function v_u_212(p206, p207, p208, p209, p210, p211) -- name: rectButton
    -- upvalues: (copy) v_u_205
    return v_u_205.GS.wireButton(p206, p207, p208, p209, p210, p211)
end
local v_u_213 = nil
local v_u_214 = nil
local v_u_215 = nil
local v_u_216 = nil
local v_u_217 = ""
local v_u_218 = nil
local v_u_219 = nil
local v_u_220 = nil
local v_u_221 = {}
local v_u_222 = {}
local v_u_223 = nil
local v_u_224 = nil
local v_u_225 = nil
local v_u_226 = nil
local v_u_227 = nil
local v_u_228 = nil
local v_u_229 = nil
local v_u_230 = false
local v_u_231 = {
    ["glove"] = 1,
    ["goal"] = 2,
    ["dance"] = 3,
    ["title"] = 4,
    ["power"] = 5
}
local v_u_232 = 0
local function v_u_235(p233) -- name: say
    -- upvalues: (ref) v_u_232, (ref) v_u_225, (copy) v_u_205, (copy) v_u_17, (ref) v_u_226, (copy) v_u_35
    v_u_232 = v_u_232 + 1
    local v_u_234 = v_u_232
    v_u_225.Text = p233
    v_u_205.noteChip.holder.Visible = true
    v_u_17.pop(v_u_226, v_u_35.call0, v_u_35.callPeak, v_u_35.callTime)
    task.delay(2.2, function()
        -- upvalues: (copy) v_u_234, (ref) v_u_232, (ref) v_u_205
        if v_u_234 == v_u_232 then
            v_u_205.noteChip.holder.Visible = false
        end
    end)
end
local function v_u_249(p236, p237) -- name: besidePanel
    -- upvalues: (copy) v_u_17, (ref) v_u_214
    local v238 = workspace.CurrentCamera
    local v239
    if v238 then
        v239 = v238.ViewportSize
    else
        v239 = Vector2.new(v_u_17.W, v_u_17.H)
    end
    local v240 = v239.X
    local v241 = v239.Y
    local v242 = v240 / math.max(v241, 1)
    local v243 = v_u_214.Size.X.Offset
    local v244 = math.max(v243, 1)
    local v245 = (1 - (v244 - 62 - 420) / 2 / v244 * 2) * p237
    local v246 = p236.fov
    local v247 = math.rad(v246) / 2
    local v248 = v245 * math.tan(v247) * v242
    return {
        ["cframe"] = p236.cframe * CFrame.new(v248, 0, 0),
        ["fov"] = p236.fov
    }
end
local function v_u_260() -- name: lockerView
    -- upvalues: (copy) v_u_8, (copy) v_u_29, (copy) v_u_249
    local v250 = v_u_8.Locker.Goals
    local v251 = v_u_8.Locker.Side
    local v252 = v_u_29.spot()
    local v253 = (v252 * CFrame.new(0, v250.Eye, -v251.Back)).Position
    local v254 = v_u_249
    local v255 = {}
    local v256 = CFrame.lookAt
    local v257 = v252.Position
    local v258 = v250.Look
    v255.cframe = v256(v253, v257 + Vector3.new(0, v258, 0))
    v255.fov = v250.Fov
    local v259 = v254(v255, v251.Back)
    return {
        ["cframe"] = v259.cframe * CFrame.new(-v251.Shift, 0, 0),
        ["fov"] = v259.fov
    }
end
function v_u_205.blastOn()
    -- upvalues: (copy) v_u_205
    local v261 = v_u_205.open and not v_u_205.revealing
    if v261 then
        local v262
        if v_u_205.tab == "shop" and v_u_205.trying == nil then
            v262 = not v_u_205.revealing
        else
            v262 = false
        end
        v261 = not v262
        if v261 then
            v261 = v_u_205.kind == "blast"
        end
    end
    return v261
end
local function v_u_296() -- name: setCamera
    -- upvalues: (copy) v_u_205, (ref) v_u_89, (copy) v_u_29, (ref) v_u_88, (ref) v_u_87, (copy) v_u_14, (copy) v_u_8, (copy) v_u_17, (ref) v_u_214, (copy) v_u_249, (ref) v_u_64, (copy) v_u_40, (copy) v_u_260, (copy) v_u_184, (copy) v_u_161, (ref) v_u_124
    local v263
    if v_u_205.tab == "shop" and v_u_205.trying == nil then
        v263 = not v_u_205.revealing
    else
        v263 = false
    end
    if v263 then
        v_u_89 = false
        v_u_29.hideKeeper("gloves", false)
        if v_u_88 then
            v_u_88:Disconnect()
            v_u_88 = nil
        end
        if v_u_87 then
            v_u_87:Destroy()
            v_u_87 = nil
        end
        if v_u_14.override == nil then
            local v264 = v_u_14
            local _ = v_u_29.spot().Position
            v264.override = v_u_29.view("goals")
        end
        return
    elseif v_u_205.blastOn() then
        v_u_89 = false
        v_u_29.hideKeeper("gloves", false)
        if v_u_88 then
            v_u_88:Disconnect()
            v_u_88 = nil
        end
        if v_u_87 then
            v_u_87:Destroy()
            v_u_87 = nil
        end
        local v265 = v_u_8.GoalCam
        local v266 = v265.Out
        local v267
        if v_u_205.tab == "locker" and v_u_205.trying == nil then
            v267 = not v_u_205.revealing
        else
            v267 = false
        end
        if v267 then
            local v268 = workspace.CurrentCamera
            local v269
            if v268 then
                v269 = v268.ViewportSize
            else
                v269 = Vector2.new(v_u_17.W, v_u_17.H)
            end
            local v270 = v_u_214.Size.X.Offset
            local v271 = math.max(v270, 1)
            local v272 = (v271 - 62 - 420) / v271
            local v273 = math.max(v272, 0.1)
            local v274 = v265.Fov
            local v275 = math.rad(v274) / 2
            local v276 = math.tan(v275) * 2 * v269.X
            local v277 = v269.Y
            local v278 = v276 / math.max(v277, 1) * v273
            local v279 = v_u_8.Locker.Blast.Fit / v278
            v266 = math.max(v266, v279)
        end
        local v280 = require(script.Parent.BlastView).view(v_u_29.goalFrame(), v266)
        local v281 = v_u_14
        local v282
        if v_u_205.tab == "locker" and v_u_205.trying == nil then
            v282 = not v_u_205.revealing
        else
            v282 = false
        end
        if v282 then
            v280 = v_u_249(v280, v266)
        end
        v281.override = v280
    else
        if v_u_205.kind == "glove" then
            local v283 = v_u_64.glove
            if v283 == nil then
                local v284 = v_u_40:GetAttribute("EquipGlove")
                v283 = type(v284) ~= "string" and "" or v284
            end
            if v283 ~= "" then
                local v285 = v_u_184("glove")
                v_u_89 = true
                v_u_29.hideKeeper("gloves", true)
                local v286 = v_u_161
                local v287 = v285.cframe
                local v288
                if v_u_205.tab == "locker" and v_u_205.trying == nil then
                    v288 = not v_u_205.revealing
                else
                    v288 = false
                end
                v286(v287, v288)
                local v289 = v_u_14
                local v290
                if v_u_205.tab == "locker" and v_u_205.trying == nil then
                    v290 = not v_u_205.revealing
                else
                    v290 = false
                end
                if v290 then
                    local v291 = v_u_249
                    local v292 = v_u_8.Locker.Gloves.Z
                    v285 = v291(v285, math.abs(v292) * v_u_124)
                end
                v289.override = v285
                return
            end
        end
        v_u_89 = false
        v_u_29.hideKeeper("gloves", false)
        if v_u_88 then
            v_u_88:Disconnect()
            v_u_88 = nil
        end
        if v_u_87 then
            v_u_87:Destroy()
            v_u_87 = nil
        end
        local v293 = v_u_14
        local v294
        if v_u_205.tab == "locker" and v_u_205.trying == nil then
            v294 = not v_u_205.revealing
        else
            v294 = false
        end
        local v295
        if v294 then
            v295 = v_u_260()
        else
            local _ = v_u_29.spot().Position
            v295 = v_u_29.view("goals")
        end
        v293.override = v295
    end
end
local function v_u_302() -- name: applyTry
    -- upvalues: (copy) v_u_205, (copy) v_u_9, (ref) v_u_64, (copy) v_u_8, (copy) v_u_171
    local v297 = v_u_205.sel
    if v297 == nil or (v297 == v_u_9.STARTER or v297 == v_u_9.VIP_VIEW) then
        v_u_64 = {}
        local v298
        if v297 == v_u_9.STARTER then
            v298 = v_u_8.Shop.Starter.Items
        else
            v298 = v297 ~= v_u_9.VIP_VIEW and {} or v_u_8.Passes.VIP.Items
        end
        for _, v299 in v298 do
            local v300 = v_u_9.item(v299)
            if not v300 or v300.kind ~= "goal" and v300.kind ~= "glove" then
                continue
            end
            v_u_64[v300.kind] = v299
        end
    elseif v297 == "none" then
        v_u_64 = {
            [v_u_205.kind] = ""
        }
    else
        local v301 = v_u_9.item(v297)
        v_u_64 = v301 and {
            [v301.kind] = v297
        } or {}
    end
    v_u_171()
end
local function v_u_305(p303) -- name: pick
    -- upvalues: (copy) v_u_205, (copy) v_u_9, (copy) v_u_48, (copy) v_u_51, (copy) v_u_16, (copy) v_u_63, (copy) v_u_302, (ref) v_u_228, (copy) v_u_24
    v_u_205.sel = p303
    local v304
    if p303 then
        v304 = v_u_9.item(p303)
    else
        v304 = p303
    end
    if v304 and (v_u_48(v304.id) and v_u_51(v304.kind) ~= v304.id) then
        v_u_16.play("found", {
            ["speed"] = 1.18,
            ["volume"] = 0.28
        })
        task.spawn(v_u_63, "equip", {
            ["id"] = v304.id
        })
    elseif p303 == "none" and v_u_51(v_u_205.kind) ~= "" then
        v_u_16.play("found", {
            ["speed"] = 0.96,
            ["volume"] = 0.24
        })
        task.spawn(v_u_63, "unequip", {
            ["kind"] = v_u_205.kind
        })
    end
    v_u_302()
    v_u_228()
    if p303 then
        v_u_24.picked(p303)
    end
end
local function v_u_310(p_u_306) -- name: robux
    -- upvalues: (copy) v_u_9, (copy) v_u_2, (copy) v_u_8, (copy) v_u_63, (copy) v_u_235, (copy) v_u_25, (copy) v_u_5, (copy) v_u_40
    local v_u_307 = v_u_9.productId(p_u_306)
    if v_u_307 == 0 and (v_u_2:IsStudio() and (v_u_8.Shop.DailySpin.Offers[p_u_306] or (v_u_9.ladderOfKey(p_u_306) or (v_u_9.limitedOfKey(p_u_306) or (p_u_306 == v_u_9.OFFER or (v_u_9.topUpOfKey(p_u_306) or p_u_306 == v_u_9.COINRUSH)))))) then
        task.spawn(function()
            -- upvalues: (ref) v_u_63, (copy) p_u_306, (ref) v_u_235
            local v308 = v_u_63("devFirstBuy", {
                ["what"] = "buy",
                ["key"] = nil,
                ["key"] = p_u_306
            })
            if not v308.ok then
                v_u_235(v308.why == "soldout" and "Sold out" or (v308.why == "held" and "All held, try again soon" or "Try again soon"))
            end
        end)
        return
    elseif v_u_307 == 0 then
        v_u_235("Coming soon")
        return
    elseif not require(script.Parent.TestBuy).product(v_u_307) then
        v_u_25.prompted()
        local function v309()
            -- upvalues: (ref) v_u_5, (ref) v_u_40, (copy) v_u_307
            v_u_5:PromptProductPurchase(v_u_40, v_u_307)
        end
        if not pcall(v309) then
            v_u_25.promptFailed()
            v_u_235("Try again soon")
        end
    end
end
local function v_u_314() -- name: buyLimited
    -- upvalues: (copy) v_u_9, (copy) v_u_310, (copy) v_u_63, (copy) v_u_235
    local v311 = v_u_9.limited()
    if v311 then
        local v_u_312 = v_u_9.limitedKey(v311.id)
        if v_u_9.productId(v_u_312) == 0 then
            v_u_310(v_u_312)
        else
            task.spawn(function()
                -- upvalues: (ref) v_u_63, (ref) v_u_310, (copy) v_u_312, (ref) v_u_235
                local v313 = v_u_63("limitedHold", {})
                if v313.ok then
                    v_u_310(v_u_312)
                    return
                elseif v313.why == "soldout" then
                    v_u_235("Sold out")
                    return
                elseif v313.why == "ended" then
                    v_u_235("No longer on sale")
                    return
                elseif v313.why == "held" then
                    v_u_235("All held, try again soon")
                    return
                elseif v313.why == "owned" then
                    v_u_235("Already yours")
                else
                    v_u_235("Try again soon")
                end
            end)
        end
    else
        return
    end
end
local v_u_315 = 0
local v_u_316 = {}
local v_u_317 = nil
local v_u_318 = nil
local function v_u_326(p319, p320) -- name: tileFrame
    -- upvalues: (ref) v_u_215, (copy) v_u_205, (ref) v_u_315, (copy) v_u_17
    local v321 = v_u_215
    local v322 = UDim2.new()
    local v323 = v_u_205.GS.wireButton(v321, p319, 88, v322, nil, p320)
    v_u_205.GS.role(v323, "tile")
    v_u_315 = v_u_315 + 1
    v323.hit.LayoutOrder = v_u_315
    local v324 = v323.face
    v324.BackgroundColor3 = v_u_17.G.glass
    v324.BackgroundTransparency = 1
    local v325 = Instance.new("UICorner")
    v325.CornerRadius = UDim.new(0, 12)
    v325.Parent = v324
    return v323, v324
end
function v_u_205.glassTile(p327)
    p327.BackgroundTransparency = 0.35
end
local function v_u_337(p328, p329, p330, p331, p332) -- name: ringTile
    -- upvalues: (copy) v_u_205, (copy) v_u_17
    local v333 = v_u_205.GS.ring(p328, 12)
    v333.Visible = p329
    local v334 = v_u_17.box(p328, UDim2.fromScale(1, 1), UDim2.new())
    v334.Name = "Rim"
    local v335 = Instance.new("UICorner")
    v335.CornerRadius = UDim.new(0, 12)
    v335.Parent = v334
    v_u_17.border(v334, 2, Color3.new(1, 1, 1)).Transparency = 0.72
    v334.ZIndex = 6
    v334.Visible = not p329
    if v_u_205.tileRows then
        local v336 = v_u_205.tileRows
        table.insert(v336, {
            ["wasOn"] = p329,
            ["ring"] = v333,
            ["rim"] = v334,
            ["checkOn"] = p330,
            ["tick"] = p331,
            ["checkTick"] = p332
        })
    end
end
local function v_u_346(p_u_338) -- name: itemTile
    -- upvalues: (copy) v_u_205, (copy) v_u_51, (copy) v_u_326, (copy) v_u_305, (copy) v_u_316, (copy) v_u_19, (copy) v_u_337
    local v_u_339 = p_u_338.id
    local function v340() -- name: checkOn
        -- upvalues: (ref) v_u_205, (copy) v_u_339, (ref) v_u_51, (copy) p_u_338
        if v_u_205.sel then
            return v_u_205.sel == v_u_339
        else
            return v_u_51(p_u_338.kind) == v_u_339
        end
    end
    local v341, v342 = v_u_326(88, function()
        -- upvalues: (ref) v_u_305, (copy) v_u_339
        v_u_305(v_u_339)
    end)
    v_u_316[v_u_339] = v341.hit
    v_u_19.item(v342, 88, 88, UDim2.new(), p_u_338, p_u_338.kind, 12).ZIndex = 1
    local v343 = v_u_19.tick(v342, 24)
    v343.Position = UDim2.new(1, -15, 0, 18)
    v343.ZIndex = 5
    v343.Visible = v_u_51(p_u_338.kind) == v_u_339
    local v344 = v_u_337
    local v345
    if v_u_205.sel then
        v345 = v_u_205.sel == v_u_339
    else
        v345 = v_u_51(p_u_338.kind) == v_u_339
    end
    v344(v342, v345, v340, v343, function()
        -- upvalues: (ref) v_u_51, (copy) p_u_338, (copy) v_u_339
        return v_u_51(p_u_338.kind) == v_u_339
    end)
end
local function v_u_360(p347) -- name: teaserTile
    -- upvalues: (copy) v_u_9, (copy) v_u_48, (copy) v_u_40, (copy) v_u_326, (copy) v_u_235, (copy) v_u_205, (copy) v_u_19, (copy) v_u_37, (copy) v_u_337
    local v348 = {}
    for _, v349 in v_u_9.list(p347, true) do
        v348[v349.id] = v_u_48(v349.id)
    end
    local v350 = v_u_40:GetAttribute("Level")
    local v351, v_u_352 = v_u_9.nextLevelItem(p347, type(v350) ~= "number" and 1 or v350, v348)
    if v351 and v_u_352 then
        local _, v353 = v_u_326(88, function()
            -- upvalues: (ref) v_u_235, (copy) v_u_352
            v_u_235((("Reach level %*"):format(v_u_352)))
        end)
        v_u_205.glassTile(v353)
        local v354 = p347 == "goal" and 0 or 4
        local v355 = v_u_19.render(v353, v351.id, p347, v354, 4, 88 - v354 * 2, 56)
        if v355 then
            v355.ImageColor3 = Color3.new(0, 0, 0)
            v355.ImageTransparency = 0.3
            v355.ZIndex = 1
        end
        local v356 = ("Lv %*"):format(v_u_352)
        local function v358(p357)
            -- upvalues: (ref) v_u_19
            return v_u_19.lock(p357, 16)
        end
        local v359 = v_u_205.GS.foot(v353, 88, 28, 12)
        v_u_205.GS.iconWords(v359, 88, v356, v_u_37, false, v358, 4).ZIndex = 5
        v_u_337(v353, false)
    end
end
local function v_u_365(p_u_361) -- name: shopTile
    -- upvalues: (copy) v_u_326, (copy) v_u_26, (ref) v_u_229, (copy) v_u_205, (copy) v_u_19, (copy) v_u_37
    local _, v362 = v_u_326(88, function()
        -- upvalues: (ref) v_u_26, (copy) p_u_361, (ref) v_u_229
        v_u_26.select(p_u_361)
        v_u_229("shop")
    end)
    v_u_205.GS.skin(v362, "glass", 12)
    local v363 = v_u_19.bag(v362, 44)
    v363.Position = UDim2.fromOffset(44, 34)
    v363.ZIndex = 2
    local v364 = v_u_205.GS.words(v362, "Shop", v_u_37)
    v364.Size = UDim2.fromOffset(88, v_u_37)
    v364.Position = UDim2.fromOffset(0, 88 - v_u_37 - 8)
end
local v_u_367 = setmetatable({}, {
    ["__index"] = function(_, p366) -- name: __index
        -- upvalues: (copy) v_u_42
        return v_u_42(p366)
    end
})
local function v_u_370(p368) -- name: pickTitle
    -- upvalues: (copy) v_u_205, (copy) v_u_33, (copy) v_u_367, (copy) v_u_40, (copy) v_u_16, (copy) v_u_63, (ref) v_u_228
    v_u_205.sel = p368
    if v_u_33.earned(v_u_367, p368) then
        local v369 = v_u_40:GetAttribute("Title")
        if type(v369) ~= "string" or not v_u_33.get(v369) then
            v369 = v_u_33.START
        end
        if v369 ~= p368 then
            v_u_16.play("found", {
                ["speed"] = 1.18,
                ["volume"] = 0.28
            })
            task.spawn(v_u_63, "title", {
                ["id"] = p368
            })
        end
    end
    v_u_228()
end
local function v_u_391(p_u_371) -- name: titleTile
    -- upvalues: (copy) v_u_33, (copy) v_u_367, (copy) v_u_205, (copy) v_u_40, (copy) v_u_326, (copy) v_u_370, (copy) v_u_34, (copy) v_u_17, (copy) v_u_37, (copy) v_u_19, (copy) v_u_57, (copy) v_u_337
    local v372 = v_u_33.earned(v_u_367, p_u_371.id)
    local function v374() -- name: checkOn
        -- upvalues: (ref) v_u_205, (copy) p_u_371, (ref) v_u_40, (ref) v_u_33
        if v_u_205.sel then
            return v_u_205.sel == p_u_371.id
        end
        local v373 = v_u_40:GetAttribute("Title")
        if type(v373) ~= "string" or not v_u_33.get(v373) then
            v373 = v_u_33.START
        end
        return v373 == p_u_371.id
    end
    local _, v375 = v_u_326(160, function()
        -- upvalues: (ref) v_u_370, (copy) p_u_371
        v_u_370(p_u_371.id)
    end)
    local v376
    if v372 then
        if p_u_371.tier > 0 then
            v376 = v_u_34.tiers[p_u_371.tier]
        else
            v376 = v_u_34.cream
        end
    else
        v376 = v_u_34.well
    end
    v375.BackgroundColor3 = v376
    v375.BackgroundTransparency = 0
    local v377 = v_u_17.text
    local v378 = p_u_371.name
    local v379 = v_u_37
    local v380 = {
        ["colour"] = nil,
        ["font"] = nil,
        ["shadow"] = 0
    }
    local v381
    if v372 then
        v381 = v_u_34.ink
    else
        v381 = v_u_34.key
    end
    v380.colour = v381
    v380.font = v_u_17.BODY
    local v382 = v377(v375, v378, v379, v380)
    v382.TextWrapped = true
    v382.Size = UDim2.fromOffset(144, 2 * v_u_37 + 4)
    v382.Position = UDim2.fromOffset(8, v372 and 22 or 8)
    v382.ZIndex = 2
    local v383 = nil
    if v372 then
        v383 = v_u_19.tick(v375, 24)
        v383.Position = UDim2.new(1, -15, 0, 15)
        v383.ZIndex = 5
        local v384 = v_u_40:GetAttribute("Title")
        if type(v384) ~= "string" or not v_u_33.get(v384) then
            v384 = v_u_33.START
        end
        v383.Visible = v384 == p_u_371.id
    else
        local v385 = v_u_57(p_u_371.need) .. " " .. string.lower(p_u_371.stat or "")
        local v386 = v_u_205.GS.foot(v375, 160, 28, 12)
        v_u_205.GS.iconWords(v386, 160, v385, v_u_37, false, nil, 4).ZIndex = 5
    end
    local v387 = v_u_337
    local v388
    if v_u_205.sel then
        v388 = v_u_205.sel == p_u_371.id
    else
        local v389 = v_u_40:GetAttribute("Title")
        if type(v389) ~= "string" or not v_u_33.get(v389) then
            v389 = v_u_33.START
        end
        v388 = v389 == p_u_371.id
    end
    v387(v375, v388, v374, v383, v372 and function()
        -- upvalues: (ref) v_u_40, (ref) v_u_33, (copy) p_u_371
        local v390 = v_u_40:GetAttribute("Title")
        if type(v390) ~= "string" or not v_u_33.get(v390) then
            v390 = v_u_33.START
        end
        return v390 == p_u_371.id
    end or nil)
end
local v_u_392 = nil
local function v_u_406() -- name: refreshTitleTag
    -- upvalues: (copy) v_u_205, (copy) v_u_29, (ref) v_u_392, (copy) v_u_17, (ref) v_u_214, (copy) v_u_23, (copy) v_u_34, (copy) v_u_22, (copy) v_u_1, (copy) v_u_42, (copy) v_u_33, (copy) v_u_40
    local v393 = v_u_205.open
    if v393 then
        if v_u_205.tab == "locker" and v_u_205.kind == "title" then
            v393 = not v_u_205.revealing
        else
            v393 = false
        end
    end
    v_u_29.hideKeeper("titles", v393)
    if v393 and not v_u_392 then
        local v394 = v_u_17.box(v_u_214, UDim2.fromOffset(0, 0), UDim2.new(0.5, -241, 0.5, 14), Vector2.new(0.5, 0.5), nil)
        local v_u_395 = v_u_23.plate(v394)
        v_u_395.f.AnchorPoint = Vector2.new(0, 0.5)
        local v_u_396 = v_u_17.slam(v394, "VS", 56, v_u_34.volt).frame
        v_u_395.f:GetPropertyChangedSignal("Size"):Connect(function() -- name: place
            -- upvalues: (copy) v_u_395, (copy) v_u_396
            local v397 = (v_u_395.w + 42 + 32) / 2
            v_u_395.f.Position = UDim2.fromOffset(-v397, 0)
            v_u_396.Position = UDim2.fromOffset(-v397 + v_u_395.w + 42, 0)
        end)
        local v398 = (v_u_395.w + 42 + 32) / 2
        v_u_395.f.Position = UDim2.fromOffset(-v398, 0)
        v_u_396.Position = UDim2.fromOffset(-v398 + v_u_395.w + 42, 0)
        v_u_392 = {
            ["box"] = v394,
            ["plate"] = v_u_395,
            ["vs"] = v_u_396
        }
    end
    if v_u_392 then
        v_u_392.box.Visible = v393
        if v393 then
            local v399 = v_u_22.liveOf(v_u_1.LocalPlayer)
            local v400 = v_u_23.fill
            local v401 = v_u_392.plate
            local v402 = {
                ["name"] = "YOU",
                ["trophies"] = nil,
                ["title"] = nil,
                ["vip"] = nil,
                ["streak"] = nil,
                ["run"] = nil
            }
            local v403 = v_u_42
            v402.trophies = tonumber(v403("Trophies")) or 0
            local v404
            if v_u_205.kind == "title" and (v_u_205.sel and v_u_33.get(v_u_205.sel)) then
                v404 = v_u_205.sel
            else
                v404 = v_u_40:GetAttribute("Title")
                if type(v404) ~= "string" or not v_u_33.get(v404) then
                    v404 = v_u_33.START
                end
            end
            v402.title = v404
            v402.vip = v_u_40:GetAttribute("VIP") == true
            v402.streak = v399
            local v405 = v_u_42
            v402.run = tonumber(v405("WinRun")) or 0
            v400(v401, v402)
        end
    end
end
local v_u_407 = false
local v_u_408 = {}
local v_u_409 = nil
local function v_u_412() -- name: countEarned
    -- upvalues: (copy) v_u_33, (copy) v_u_367
    local v410 = 0
    for _, v411 in v_u_33.list() do
        if not v_u_33.earned(v_u_367, v411.id) then
            continue
        end
        v410 = v410 + 1
    end
    return v410
end
local function v_u_415() -- name: checkNewTitles
    -- upvalues: (copy) v_u_40, (copy) v_u_412, (ref) v_u_409, (ref) v_u_407, (copy) v_u_408
    if v_u_40:GetAttribute("ProgressLoaded") == true then
        local v413 = v_u_412()
        if v_u_409 and v_u_409 < v413 then
            v_u_407 = true
            for _, v414 in v_u_408 do
                v414.Visible = v_u_407
            end
        end
        v_u_409 = v413
    end
end
local function v_u_421() -- name: noneTile
    -- upvalues: (copy) v_u_205, (copy) v_u_51, (copy) v_u_326, (copy) v_u_305, (copy) v_u_19, (copy) v_u_17, (copy) v_u_37, (copy) v_u_337
    local function v416() -- name: checkOn
        -- upvalues: (ref) v_u_205, (ref) v_u_51
        if v_u_205.sel then
            return v_u_205.sel == "none"
        else
            return v_u_51(v_u_205.kind) == ""
        end
    end
    local _, v417 = v_u_326(88, function()
        -- upvalues: (ref) v_u_305
        v_u_305("none")
    end)
    v_u_205.glassTile(v417)
    v_u_19.none(v417, 30, v_u_17.G.sub).Position = UDim2.fromOffset(44, 32)
    local v418 = v_u_205.GS.words(v417, "None", v_u_37, {
        ["colour"] = v_u_17.G.sub
    })
    v418.Size = UDim2.fromOffset(88, v_u_37)
    v418.Position = UDim2.fromOffset(0, 54)
    local v419 = v_u_337
    local v420
    if v_u_205.sel then
        v420 = v_u_205.sel == "none"
    else
        v420 = v_u_51(v_u_205.kind) == ""
    end
    v419(v417, v420, v416)
end
local v_u_422 = false
local function v_u_435(p423, p424, p425, p426, _) -- name: infoLine
    -- upvalues: (copy) v_u_205, (ref) v_u_220, (copy) v_u_34, (copy) v_u_17, (ref) v_u_422
    local v427 = v_u_205.GS.words
    local v428 = v_u_220
    local v429 = {}
    if p426 == v_u_34.key then
        p426 = v_u_17.G.sub
    end
    v429.colour = p426
    v429.left = v_u_422
    local v430 = v427(v428, p423, p424, v429)
    local v431
    if v_u_422 then
        v431 = Enum.TextXAlignment.Left
    else
        v431 = Enum.TextXAlignment.Right
    end
    v430.TextXAlignment = v431
    v430.Position = UDim2.fromOffset(0, p425)
    v430.Size = UDim2.new(1, 0, 0, p424)
    local v432 = v_u_205
    local v433 = v_u_205.infoBottom
    local v434 = p425 + p424
    v432.infoBottom = math.max(v433, v434)
    return v430
end
local function v_u_441(p436, p_u_437) -- name: tickLine
    -- upvalues: (copy) v_u_435, (copy) v_u_19, (ref) v_u_220, (ref) v_u_422, (copy) v_u_17
    local v_u_438 = v_u_435(p436, 22, p_u_437)
    local v_u_439 = v_u_19.tick(v_u_220, 26)
    v_u_439.ZIndex = 3
    if v_u_422 then
        local function v440() -- name: place
            -- upvalues: (copy) v_u_439, (ref) v_u_17, (copy) v_u_438, (copy) p_u_437
            v_u_439.Position = UDim2.fromOffset(v_u_17.textWidth(v_u_438) + 20, p_u_437 + 11)
        end
        v_u_438:GetPropertyChangedSignal("TextBounds"):Connect(v440)
        v_u_439.Position = UDim2.fromOffset(v_u_17.textWidth(v_u_438) + 20, p_u_437 + 11)
    else
        v_u_438.Size = UDim2.new(1, -34, 0, 22)
        v_u_439.Position = UDim2.new(1, -13, 0, p_u_437 + 11)
    end
end
local function v_u_458(p442, p443, p_u_444, p445) -- name: priceButton
    -- upvalues: (ref) v_u_220, (copy) v_u_205, (copy) v_u_9, (copy) v_u_8, (copy) v_u_57, (copy) v_u_19, (copy) v_u_38
    local v446 = p443 == "robux" and 46 or 48
    local v447 = v_u_220
    local v448 = UDim2.new(1, 0, 0, p442)
    local v449 = Vector2.new(1, 0)
    local v450 = v_u_205.GS.wireButton(v447, 170, v446, v448, v449, p445)
    v450.hit.ZIndex = 3
    local v451 = v_u_205
    local v452 = v_u_205.infoBottom
    local v453 = p442 + v446
    v451.infoBottom = math.max(v452, v453)
    if type(p_u_444) == "number" then
        v_u_205.PP.key(v_u_9.STARTER)
        for _, v454 in v_u_8.Shop.Short.TopUp do
            v_u_205.PP.key(v454.Key)
        end
        v_u_205.GS.skin(v450.face, "volt")
        v_u_205.GS.iconWords(v450.face, 170, v_u_57(p_u_444), 22, true, function(p455)
            -- upvalues: (ref) v_u_19
            return v_u_19.coin(p455, 21, true)
        end, 8)
    else
        local function v456() -- name: words
            -- upvalues: (ref) v_u_205, (ref) v_u_38, (copy) p_u_444
            return v_u_205.PP.words(v_u_38, p_u_444())
        end
        local v457
        if p443 == "robux" then
            v_u_205.GS.skin(v450.face, "glass")
            v457 = v_u_205.GS.iconWords(v450.face, 170, v_u_205.PP.words(v_u_38, p_u_444()), 21)
        else
            v_u_205.GS.skin(v450.face, "volt")
            v457 = v_u_205.GS.iconWords(v450.face, 170, v_u_205.PP.words(v_u_38, p_u_444()), 22, true)
        end
        v_u_205.PP.bind(v457, v456)
    end
end
local function v_u_465() -- name: titleInfo
    -- upvalues: (copy) v_u_33, (copy) v_u_205, (copy) v_u_40, (copy) v_u_435, (copy) v_u_36, (copy) v_u_17, (copy) v_u_37, (copy) v_u_34, (copy) v_u_8, (copy) v_u_367, (copy) v_u_441, (copy) v_u_57
    local v459 = v_u_33.get
    local v460
    if v_u_205.kind == "title" and (v_u_205.sel and v_u_33.get(v_u_205.sel)) then
        v460 = v_u_205.sel
    else
        v460 = v_u_40:GetAttribute("Title")
        if type(v460) ~= "string" or not v_u_33.get(v460) then
            v460 = v_u_33.START
        end
    end
    local v461 = v459(v460)
    if v461 then
        v_u_435(v_u_36(v461.name), 24, 0, v_u_17.titleColour(v461.tier))
        if v461.stat == nil then
            v_u_435("Everyone\'s first", v_u_37, 30, v_u_34.key, 2.5)
        else
            v_u_435(v_u_8.Progress.Tiers[v461.tier], v_u_37, 30, v_u_17.titleColour(v461.tier), 3)
        end
        if v_u_33.earned(v_u_367, v461.id) then
            local v462 = v_u_441
            local v463 = v_u_40:GetAttribute("Title")
            if type(v463) ~= "string" or not v_u_33.get(v463) then
                v463 = v_u_33.START
            end
            v462(v463 == v461.id and "Wearing" or "Owned", 60)
        else
            local v464 = v461.stat
            v_u_435(("%* / %*"):format(v_u_57(v_u_33.count(v_u_367, v464)), (v_u_57(v461.need))), 22, 60)
            v_u_435(("%*%* to earn it"):format(string.upper(v464:sub(1, 1)), (string.lower(v464:sub(2)))), v_u_37, 88, nil, 2.5)
        end
    else
        return
    end
end
local v_u_466 = {
    ["ads"] = nil,
    ["adPreview"] = false,
    ["shortLog"] = nil,
    ["starterLog"] = nil,
    ["offerLog"] = nil,
    ["offer"] = nil,
    ["call"] = nil,
    ["winter"] = nil,
    ["first"] = nil,
    ["offerCard"] = nil,
    ["maybeOffer"] = nil,
    ["preview"] = false,
    ["card"] = nil,
    ["topUpFor"] = nil,
    ["logs"] = nil,
    ["ads"] = require(v7.Ads),
    ["offer"] = require(script.Parent.FirstOffer),
    ["call"] = require(script.Parent.ShopCall),
    ["winter"] = require(script.Parent.WinterGift),
    ["first"] = require(v7.FirstFive)
}
require(script.Parent.AdWatch).onResult("TopUp", function(p467)
    -- upvalues: (copy) v_u_466
    if p467 ~= "ShowCompleted" then
        v_u_466.topUpFor = nil
    end
end)
local function v_u_477(p468, p469, p470) -- name: coinsShort
    -- upvalues: (copy) v_u_9, (copy) v_u_32, (copy) v_u_235, (copy) v_u_40, (copy) v_u_466, (copy) v_u_205, (ref) v_u_228
    local v471 = v_u_9.item(p468)
    local v472
    if v471 then
        v472 = v_u_9.price(v471)
    else
        v472 = v471
    end
    if v471 and v472 then
        local v473 = v_u_32.shortOpen(v471.rarity, p469)
        if v473 then
            if v_u_466.shortLog then
                v_u_466.shortLog.closed()
            end
            v_u_466.shortLog = v473
            v_u_466.preview = p469 == true
            v_u_466.adPreview = p470 == true
            v_u_205.short = p468
            v_u_205.modal = "short"
            v_u_228()
        else
            local v474 = v_u_235
            local v475 = v_u_32.shortLine
            local v476 = v_u_40:GetAttribute("Coins")
            v474(v475(v472, type(v476) ~= "number" and 0 or v476))
        end
    else
        return
    end
end
local function v_u_481(p478) -- name: buyCoins
    -- upvalues: (copy) v_u_9, (copy) v_u_27, (copy) v_u_40, (copy) v_u_477, (copy) v_u_205, (ref) v_u_228
    local v479 = v_u_9.item(p478)
    if v479 then
        v479 = v_u_9.price(v479)
    end
    if v479 then
        v_u_27.press("price")
        local v480 = v_u_40:GetAttribute("Coins")
        if (type(v480) ~= "number" and 0 or v480) < v479 then
            v_u_477(p478)
        else
            v_u_205.sel = p478
            v_u_205.modal = "confirm"
            v_u_228()
        end
    else
        return
    end
end
function v_u_205.infoPlate()
    -- upvalues: (copy) v_u_205, (ref) v_u_220, (ref) v_u_422, (copy) v_u_17
    if v_u_205.infoBottom > 0 then
        local v_u_482 = v_u_220.Size.X.Offset
        local v483 = v_u_205.GS.panel(v_u_220, v_u_482 + 28, v_u_205.infoBottom + 24, UDim2.fromOffset(-14, -12), nil, 16)
        local v_u_484 = v483.Parent
        v_u_484.ZIndex = 0
        v483.ZIndex = 0
        local v_u_485 = v_u_422
        local function v492() -- name: fit
            -- upvalues: (copy) v_u_484, (ref) v_u_220, (ref) v_u_17, (copy) v_u_485, (copy) v_u_482, (ref) v_u_205
            if v_u_484.Parent then
                local v486 = 0
                for _, v487 in v_u_220:GetChildren() do
                    if v487:IsA("TextLabel") then
                        local v488 = v_u_17.textWidth
                        v486 = math.max(v486, v488(v487))
                    else
                        if not v487:IsA("TextButton") and (not v487:IsA("Frame") or v487 == v_u_484) then
                            continue
                        end
                        local v489 = v487.Size.X.Offset + (not v_u_485 and 0 or v487.Position.X.Offset)
                        v486 = math.max(v486, v489)
                    end
                end
                local v490 = v_u_482
                local v491 = math.clamp(v486, 120, v490) + 28
                v_u_484.Size = UDim2.fromOffset(v491, v_u_205.infoBottom + 24)
                v_u_484.Position = UDim2.fromOffset(v_u_485 and -14 or v_u_482 + 14 - v491, -12)
            end
        end
        task.defer(v492)
        for _, v493 in v_u_220:GetChildren() do
            if not v493:IsA("TextLabel") then
                continue
            end
            v493:GetPropertyChangedSignal("TextBounds"):Connect(v492)
        end
    end
end
function v_u_205.fillInfoWords()
    -- upvalues: (copy) v_u_205, (copy) v_u_465, (copy) v_u_435, (copy) v_u_42, (copy) v_u_37, (copy) v_u_34, (copy) v_u_51, (copy) v_u_9, (copy) v_u_19, (copy) v_u_48, (copy) v_u_8, (copy) v_u_57, (copy) v_u_40, (copy) v_u_458, (copy) v_u_310, (ref) v_u_220, (copy) v_u_441, (copy) v_u_6, (copy) v_u_2, (copy) v_u_314, (copy) v_u_10, (copy) v_u_481
    if v_u_205.kind == "title" then
        v_u_465()
        return
    elseif v_u_205.tab == "locker" and v_u_205.kind == "power" then
        v_u_435("Powers", 24, 0)
        local v494 = v_u_42
        v_u_435((tonumber(v494("Level")) or 1) < v_u_205.PL.saveLevel() and "Every full meter is your SHOT power" or "SHOT and SAVE each have a meter", v_u_37, 30, v_u_34.key, 2.5)
        return
    elseif v_u_205.tab == "locker" then
        local v495 = v_u_205.sel or v_u_51(v_u_205.kind)
        local v496 = v_u_9.item(v495)
        if v496 then
            v_u_435(v496.name, 24, 0)
            v_u_435(v496.rarity, v_u_37, 30, v_u_19.RARITY[v496.rarity], 3)
        elseif v_u_205.kind == "glove" then
            v_u_435("No gloves yet", 24, 0)
            v_u_435("Level up or shop", v_u_37, 30, v_u_34.key, 2.5)
        else
            v_u_435("None", 24, 0)
        end
        local v497 = 0
        local v498 = 0
        for _, v499 in v_u_9.list(v_u_205.kind, true) do
            if not v_u_9.exclusive(v499) and v499.season == nil or v_u_48(v499.id) then
                v498 = v498 + 1
            end
            if not v_u_48(v499.id) then
                continue
            end
            v497 = v497 + 1
        end
        v_u_435(("%* / %* %*"):format(v497, v498, v_u_205.kind == "goal" and "goals" or (v_u_205.kind == "dance" and "dances" or (v_u_205.kind ~= "blast" and "gloves" or string.lower(v_u_8.Shop.Blast.Word)))), v_u_37, 58, v_u_34.key, 2.5)
        return
    else
        local v_u_500 = v_u_205.sel or v_u_205.trying
        if v_u_500 == nil then
            return
        elseif v_u_500 == "none" then
            v_u_435("None", 26, 0)
            return
        elseif v_u_500 == v_u_9.STARTER then
            local v501 = v_u_8.Shop.Starter
            v_u_435("Starter pack", 24, 0)
            v_u_435(v501.Value:sub(1, 1) .. v501.Value:sub(2):lower(), v_u_37, 30, v_u_34.volt, 2.5)
            v_u_435("Gloves + goal", v_u_37, 56, nil, 2.5)
            v_u_435(("+%* coins"):format((v_u_57(v501.Coins))), v_u_37, 80, nil, 2.5)
            if v_u_40:GetAttribute("StarterBought") == true then
                v_u_435("Owned", 22, 112)
            else
                v_u_458(110, "volt", function()
                    -- upvalues: (ref) v_u_205, (ref) v_u_9
                    return v_u_205.PP.key(v_u_9.STARTER)
                end, function()
                    -- upvalues: (ref) v_u_310, (ref) v_u_9
                    v_u_310(v_u_9.STARTER)
                end)
                if v501.Was and v501.Was > v501.Robux then
                    local v502 = v_u_19.was(v_u_220, v501.Was, 0, 122, 22, 0)
                    v502.AnchorPoint = Vector2.new(1, 0)
                    v502.Position = UDim2.new(1, -182, 0, 122)
                    v502.Size = UDim2.fromOffset(80, 22)
                    v502.ZIndex = 3
                end
            end
        elseif v_u_500 == v_u_9.VIP_VIEW then
            local v_u_503 = require(script.Parent.Passes)
            v_u_435("VIP", 24, 0)
            v_u_435("Gold name + VIP set", v_u_37, 30, v_u_34.coin, 2.5)
            v_u_435("Gloves + goal", v_u_37, 56, nil, 2.5)
            if v_u_503.has("VIP") then
                v_u_435("Owned", 22, 88)
            else
                v_u_458(86, "volt", function()
                    -- upvalues: (ref) v_u_205, (copy) v_u_503
                    return v_u_205.PP.pass(v_u_503.id("VIP"))
                end, function()
                    -- upvalues: (copy) v_u_503
                    v_u_503.prompt("VIP")
                end)
            end
        else
            local v_u_504 = v_u_9.item(v_u_500)
            if v_u_504 then
                v_u_435(v_u_504.name, 24, 0)
                v_u_435(v_u_504.rarity, v_u_37, 30, v_u_19.RARITY[v_u_504.rarity], 3)
                if v_u_48(v_u_500) then
                    v_u_441(v_u_51(v_u_504.kind) == v_u_500 and "Wearing" or "Owned", 60)
                    local v505
                    if v_u_504.only == "limited" then
                        v505 = v_u_9.serialFrom(v_u_40:GetAttribute("Serials"), v_u_500)
                    else
                        v505 = nil
                    end
                    if v505 then
                        v_u_435(("#%* of %*"):format(v505, v_u_8.Shop.Limited.Made), v_u_37, 94, v_u_34.volt, 2.5)
                    end
                    return
                else
                    local v506 = 58
                    if v_u_504.starterOnly then
                        v_u_435("In the starter pack", v_u_37, v506, v_u_34.key, 2.5)
                        return
                    elseif v_u_504.only == "limited" then
                        local v507 = v_u_8.Shop.Limited
                        local v508 = v_u_9.limitedUntil()
                        local v509 = v_u_435
                        local v510
                        if v508 then
                            v510 = ("Limited \194\183 until %*"):format(v508)
                        else
                            v510 = ("Limited: %* made"):format(v507.Made)
                        end
                        v509(v510, v_u_37, v506, v_u_34.key, 2.5)
                        local v511 = v_u_6
                        if v_u_9.limitedLeft(tonumber(v511:GetAttribute("LimitedSold")) or 0) <= 0 then
                            v_u_435("Sold out", v_u_37, v506 + 26, v_u_34.key, 2.5)
                        elseif v_u_9.limitedShown(v_u_504, v_u_2:IsStudio(), workspace:GetServerTimeNow()) then
                            v_u_458(v506 + 26, "volt", function()
                                -- upvalues: (ref) v_u_205, (ref) v_u_9, (copy) v_u_504
                                return v_u_205.PP.key(v_u_9.limitedKey(v_u_504.id))
                            end, v_u_314)
                        end
                    elseif v_u_504.only then
                        v_u_435(v_u_504.only == "club" and "Free for club members" or (v_u_504.only == "vip" and "VIP only" or (v_u_504.only == "winter" and "A winter gift" or (v_u_504.only == "advent" and "Advent calendar" or "A Saturday gift"))), v_u_37, v506, v_u_34.key, 2.5)
                        return
                    else
                        v_u_435("Trying on", v_u_37, v506, v_u_34.key, 2.5)
                        local v512 = v506 + 26
                        if v_u_9.forSale(v_u_504, v_u_10.ready(v_u_504)) then
                            local v513 = v_u_9.price(v_u_504)
                            local function v514() -- name: robuxPrice
                                -- upvalues: (ref) v_u_205, (copy) v_u_500
                                return v_u_205.PP.key(v_u_500)
                            end
                            if v513 then
                                v_u_458(v512, "coin", v513, function()
                                    -- upvalues: (ref) v_u_481, (copy) v_u_500
                                    v_u_481(v_u_500)
                                end)
                                if not v_u_9.coinsOnly(v_u_504) then
                                    v_u_458(v512 + 54, "robux", v514, function()
                                        -- upvalues: (ref) v_u_310, (copy) v_u_500
                                        v_u_310(v_u_500)
                                    end)
                                end
                            else
                                v_u_458(v512, "volt", v514, function()
                                    -- upvalues: (ref) v_u_310, (copy) v_u_500
                                    v_u_310(v_u_500)
                                end)
                                return
                            end
                        else
                            v_u_435("Coming soon", v_u_37, v512, v_u_34.key, 2.5)
                            return
                        end
                    end
                end
            else
                return
            end
        end
    end
end
local function v_u_516() -- name: fillInfo
    -- upvalues: (ref) v_u_220, (copy) v_u_205
    for _, v515 in v_u_220:GetChildren() do
        v515:Destroy()
    end
    v_u_205.infoBottom = 0
    v_u_205.fillInfoWords()
    v_u_205.infoPlate()
end
local function v_u_517() -- name: closeModal
    -- upvalues: (copy) v_u_205, (ref) v_u_228
    v_u_205.modal = nil
    v_u_228()
end
function v_u_466.logs()
    -- upvalues: (copy) v_u_466, (copy) v_u_205
    if v_u_466.shortLog and v_u_205.modal ~= "short" then
        v_u_466.shortLog.closed()
        v_u_466.shortLog = nil
    end
    if v_u_466.starterLog and v_u_205.modal ~= "starter" then
        v_u_466.starterLog.closed()
        v_u_466.starterLog = nil
    end
    if v_u_466.offerLog and v_u_205.modal ~= "offer" then
        v_u_466.offerLog.closed()
        v_u_466.offerLog = nil
    end
end
local function v_u_525() -- name: confirmCard
    -- upvalues: (copy) v_u_9, (copy) v_u_205, (copy) v_u_17, (ref) v_u_227, (copy) v_u_19, (copy) v_u_37, (copy) v_u_57, (copy) v_u_34, (copy) v_u_16, (ref) v_u_228, (copy) v_u_63, (copy) v_u_25, (copy) v_u_302, (copy) v_u_477, (copy) v_u_235
    local v_u_518 = v_u_9.item(v_u_205.sel or "")
    if v_u_518 then
        local v519 = v_u_9.price(v_u_518) or 0
        v_u_17.spotDim(v_u_227)
        local _, v520 = v_u_17.spotCard(v_u_227, 320, 196, UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5))
        v_u_19.item(v520, 90, 72, UDim2.fromOffset(16, 16), v_u_518, v_u_518.kind, 9).ZIndex = 2
        v_u_205.GS.line(v520, v_u_518.name, v_u_37, 120, 22, 190).TextTruncate = Enum.TextTruncate.AtEnd
        local v521 = v_u_17.box(v520, UDim2.fromOffset(190, 30), UDim2.fromOffset(120, 50))
        v_u_19.coin(v521, 26, false).Position = UDim2.fromOffset(13, 15)
        v_u_205.GS.line(v521, v_u_57(v519), 26, 34, 2, 150, {
            ["colour"] = v_u_34.coin
        })
        v_u_205.GS.cardButton(v520, 116, 54, UDim2.fromOffset(16, 124), nil, "glass", "No", v_u_37, function()
            -- upvalues: (ref) v_u_16, (ref) v_u_205, (ref) v_u_228
            v_u_16.play("tap")
            v_u_205.modal = nil
            v_u_228()
        end)
        local v_u_522 = false
        v_u_205.GS.cardButton(v520, 160, 54, UDim2.fromOffset(144, 124), nil, "volt", "Yes", 22, function()
            -- upvalues: (ref) v_u_16, (ref) v_u_522, (copy) v_u_518, (ref) v_u_63, (ref) v_u_205, (ref) v_u_25, (ref) v_u_302, (ref) v_u_477, (ref) v_u_235, (ref) v_u_228
            v_u_16.play("tap")
            if not v_u_522 then
                v_u_522 = true
                local v523 = v_u_518.id
                local v524 = v_u_63("buy", {
                    ["id"] = v523
                })
                v_u_522 = false
                v_u_205.modal = nil
                if v524.ok then
                    v_u_25.granted({
                        ["items"] = nil,
                        ["coins"] = 0,
                        ["now"] = true,
                        ["items"] = { v523 }
                    })
                    v_u_63("equip", {
                        ["id"] = v523
                    })
                    v_u_205.sel = v523
                    v_u_302()
                elseif v524.why == "coins" then
                    v_u_477(v523)
                elseif v524.why ~= "owned" then
                    v_u_235("Try again soon")
                end
                v_u_228()
            end
        end)
    end
end
function v_u_466.card()
    -- upvalues: (copy) v_u_9, (copy) v_u_205, (copy) v_u_40, (copy) v_u_466, (copy) v_u_48, (ref) v_u_227, (copy) v_u_2, (copy) v_u_10, (copy) v_u_32, (copy) v_u_19, (ref) v_u_228, (copy) v_u_310, (copy) v_u_517
    local v_u_526 = v_u_9.item(v_u_205.short or "")
    local v527
    if v_u_526 then
        v527 = v_u_9.price(v_u_526)
    else
        v527 = v_u_526
    end
    local v528 = v_u_40:GetAttribute("Coins")
    local v529 = type(v528) ~= "number" and 0 or v528
    if v_u_526 and (v527 and v_u_466.preview) then
        local v530 = v527 - 250
        v529 = math.max(0, v530)
    end
    if v_u_526 and (v527 and (v_u_9.short(v527, v529) ~= 0 and (not v_u_48(v_u_526.id) or v_u_466.preview))) then
        local v_u_531 = v_u_466.shortLog
        local v_u_532 = v_u_526.id
        local v533
        if v_u_40:GetAttribute("StarterBought") == true then
            v533 = false
        else
            v533 = v_u_9.productId(v_u_9.STARTER) ~= 0 and true or v_u_2:IsStudio()
        end
        local v_u_535 = v_u_9.shortOffer(v_u_526, v529, v_u_10.ready(v_u_526), function(p534)
            -- upvalues: (ref) v_u_9, (ref) v_u_2
            return v_u_9.productId(p534) ~= 0 and true or v_u_2:IsStudio()
        end, v533, v_u_205.PP.key)
        local v536 = v_u_32.shortDraw
        local v537 = v_u_227
        local v539 = {
            ["name"] = v_u_526.name,
            ["pic"] = function(p538) -- name: pic
                -- upvalues: (ref) v_u_19, (copy) v_u_526
                v_u_19.item(p538, 90, 72, UDim2.fromOffset(16, 16), v_u_526, v_u_526.kind, 9).ZIndex = 2
            end,
            ["price"] = v527,
            ["coins"] = v529
        }
        local v540
        if v_u_535 then
            v540 = v_u_535.robux
        else
            v540 = v_u_535
        end
        v539.robux = v540
        local v541
        if v_u_535 then
            v541 = v_u_535.key
        else
            v541 = v_u_535
        end
        v539.key = v541
        local v542
        if v_u_535 then
            v542 = v_u_535.coins
        else
            v542 = v_u_535
        end
        v539.topUp = v542
        local v543
        if v_u_535 == nil then
            v543 = false
        else
            v543 = v_u_535.starter == true
        end
        v539.starter = v543
        function v539.onRobux() -- name: onRobux
            -- upvalues: (copy) v_u_535, (copy) v_u_531, (ref) v_u_466, (copy) v_u_532, (ref) v_u_205, (ref) v_u_228, (ref) v_u_310
            if v_u_535 then
                if v_u_531 then
                    v_u_531.robux(v_u_535.key)
                end
                local v544 = v_u_466
                local v545
                if v_u_535.coins and not v_u_535.starter then
                    v545 = v_u_532
                else
                    v545 = nil
                end
                v544.topUpFor = v545
                v_u_205.modal = nil
                v_u_228()
                v_u_310(v_u_535.key)
            end
        end
        v539.close = v_u_517
        v539.ad = (v_u_466.adPreview or v_u_466.ads.topUpFits(v_u_9.short(v527, v529))) and {
            ["item"] = v_u_532,
            ["coins"] = v_u_466.ads.topUpCoins(),
            ["preview"] = v_u_466.adPreview,
            ["onPress"] = function() -- name: onPress
                -- upvalues: (copy) v_u_531, (ref) v_u_466, (copy) v_u_532, (ref) v_u_205, (ref) v_u_228
                if v_u_531 then
                    v_u_531.closed()
                end
                v_u_466.topUpFor = v_u_532
                v_u_205.modal = nil
                v_u_228()
            end
        } or nil
        v536(v537, v539)
    else
        v_u_205.modal = nil
        v_u_227.Visible = false
    end
end
function v_u_466.offerCard()
    -- upvalues: (copy) v_u_32, (copy) v_u_466, (copy) v_u_9, (copy) v_u_8, (copy) v_u_205, (ref) v_u_228, (copy) v_u_17, (ref) v_u_227, (copy) v_u_310, (copy) v_u_517
    local v546, v547 = v_u_32.deal()
    if v_u_466.preview and v546 ~= 1 then
        v547 = v_u_9.item(v_u_8.Shop.Ladder.Steps[1].Items[1])
        v546 = 1
    end
    if v546 == nil or v547 == nil then
        v_u_205.modal = nil
        v_u_228()
    else
        local v_u_548 = v_u_9.ladderKey(v546)
        local v549 = v_u_32.DEAL_W
        local v550 = v_u_32.DEAL_H
        v_u_17.spotDim(v_u_227)
        local _, v551 = v_u_17.spotCard(v_u_227, v549, v550, UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5))
        v_u_32.dealBody(v551, v546, v547, function()
            -- upvalues: (ref) v_u_466, (copy) v_u_548, (ref) v_u_205, (ref) v_u_228, (ref) v_u_310
            if v_u_466.offerLog then
                v_u_466.offerLog.robux(v_u_548)
            end
            v_u_205.modal = nil
            v_u_228()
            v_u_310(v_u_548)
        end, v_u_517)
    end
end
v_u_205.PL = require(v7.PowerList)
v_u_205.POWER_ROW = 56
function v_u_205.powerSet(p552)
    -- upvalues: (copy) v_u_40
    local v553 = {}
    local v554 = v_u_40:GetAttribute(p552)
    if type(v554) == "string" then
        for v555 in string.gmatch(v554, "[^,]+") do
            v553[v555] = true
        end
    end
    return v553
end
function v_u_205.powerRows()
    -- upvalues: (copy) v_u_205, (copy) v_u_40, (ref) v_u_315, (ref) v_u_215, (copy) v_u_63, (copy) v_u_37
    local v556 = v_u_205.powerSet("PowerPool")
    local v557 = v_u_205.powerSet("PowerLoadout")
    local v558 = v_u_40:GetAttribute("Level")
    local v559 = v_u_205.PL.saveLevel()
    for _, v560 in {
        {
            ["kind"] = "shot",
            ["word"] = "SHOT"
        },
        {
            ["kind"] = "save",
            ["word"] = "SAVE"
        }
    } do
        local v561
        if v560.kind == "save" then
            v561 = type(v558) ~= "number" and true or v558 < v559
        else
            v561 = false
        end
        local v562 = "Empty"
        for _, v563 in v_u_205.PL.shown() do
            if v563.kind ~= v560.kind or not v557[v563.id] then
                continue
            end
            v562 = v563.name
        end
        local v564 = Instance.new("Frame")
        v564.BackgroundTransparency = 1
        v_u_315 = v_u_315 + 1
        v564.LayoutOrder = v_u_315
        v564.Parent = v_u_215
        v_u_205.GS.skin(v564, "glass", 12)
        local v565 = v_u_205.GS.line
        local v566 = "%*:  %*"
        local v567 = v560.word
        if v561 then
            v562 = ("Level %*"):format(v559)
        end
        v565(v564, v566:format(v567, v562), 22, 14, 16, 370)
        if v561 then
            break
        end
        for _, v568 in v_u_205.PL.shown() do
            if v568.kind ~= v560.kind or not v556[v568.id] then
                continue
            end
            local v_u_569 = v568.id
            local v_u_570 = v557[v568.id] == true
            local v571 = v_u_215
            local v572 = v_u_205.POWER_ROW
            local v573 = UDim2.new()
            local function v575()
                -- upvalues: (copy) v_u_570, (ref) v_u_63, (copy) v_u_569
                if not v_u_570 then
                    local v574 = {
                        ["id"] = v_u_569
                    }
                    task.spawn(v_u_63, "equip", v574)
                end
            end
            local v576 = v_u_205.GS.wireButton(v571, 398, v572, v573, nil, v575)
            v_u_315 = v_u_315 + 1
            v576.hit.LayoutOrder = v_u_315
            v_u_205.GS.skin(v576.face, v_u_570 and "volt" or "glass", 12)
            local v577 = v_u_205.GS.words
            local v578 = v576.face
            local v579
            if v_u_570 then
                v579 = ("%*  (equipped)"):format(v568.name)
            else
                v579 = v568.name
            end
            v577(v578, v579, v_u_37, {
                ["ink"] = v_u_570
            })
        end
    end
end
local function v_u_605() -- name: drawGrid
    -- upvalues: (copy) v_u_205, (copy) v_u_42, (ref) v_u_409, (ref) v_u_215, (ref) v_u_217, (ref) v_u_315, (copy) v_u_316, (ref) v_u_216, (copy) v_u_33, (copy) v_u_391, (copy) v_u_421, (copy) v_u_9, (copy) v_u_48, (copy) v_u_346, (copy) v_u_360, (copy) v_u_365
    local v_u_580 = v_u_205.kind
    local v581
    if v_u_580 == "power" then
        v581 = ""
    elseif v_u_580 == "title" then
        local v582 = v_u_42
        local v583 = v_u_409
        local v584 = v_u_42
        local v585 = v_u_42
        local v586 = v_u_42
        v581 = ("title|%*|%*|%*|%*|%*"):format(tostring(v582("ProgressLoaded")), tostring(v583), tostring(v584("Saves")), tostring(v585("Goals")), (tostring(v586("Wins"))))
    else
        local v587 = v_u_42
        local v588 = v_u_42
        local v589 = v_u_42
        v581 = ("%*|%*|%*|%*"):format(v_u_580, tostring(v587("Owned")), tostring(v588("Level")), (tostring(v589("StarterBought"))))
    end
    if v581 == "" or (v581 ~= v_u_205.gridSig or not (v_u_205.tileRows and (v_u_205.tileRows[1] and v_u_205.tileRows[1].ring:IsDescendantOf(v_u_215)))) then
        v_u_205.gridSig = v581
        v_u_205.tileRows = v581 ~= "" and {} or nil
        local v_u_590
        if v_u_580 == v_u_217 then
            v_u_590 = v_u_215.CanvasPosition
        else
            v_u_590 = Vector2.zero
        end
        v_u_217 = v_u_580
        for _, v591 in v_u_215:GetChildren() do
            if not v591:IsA("GuiObject") then
                continue
            end
            v591:Destroy()
        end
        v_u_315 = 0
        local v592 = v_u_316
        table.clear(v592)
        local v593 = v_u_205.kind == "title" and 160 or (v_u_205.kind == "power" and 398 or 88)
        local v594 = v_u_205.kind ~= "power" and 88 or v_u_205.POWER_ROW
        v_u_216.CellSize = UDim2.fromOffset(v593, v594)
        if v_u_205.kind == "title" then
            for _, v595 in v_u_33.list() do
                v_u_391(v595)
            end
        elseif v_u_205.kind == "power" then
            v_u_205.powerRows()
        else
            if v_u_205.kind ~= "glove" and (v_u_205.kind ~= "dance" and v_u_205.kind ~= "blast") then
                v_u_421()
            end
            for _, v596 in v_u_9.list(v_u_205.kind, true) do
                if not v_u_48(v596.id) then
                    continue
                end
                v_u_346(v596)
            end
            v_u_360(v_u_205.kind)
            v_u_365(v_u_205.kind)
        end
        local v597 = 406 / (v593 + 8)
        local v598 = math.floor(v597)
        local v599 = math.max(1, v598)
        local v600 = v_u_215
        local v601 = UDim2.fromOffset
        local v602 = v_u_315 / v599
        v600.CanvasSize = v601(0, 6 + math.ceil(v602) * (v594 + 8))
        v_u_215.CanvasPosition = v_u_590
        task.defer(function()
            -- upvalues: (ref) v_u_217, (copy) v_u_580, (ref) v_u_215, (copy) v_u_590
            if v_u_217 == v_u_580 then
                v_u_215.CanvasPosition = v_u_590
            end
        end)
    else
        for _, v603 in v_u_205.tileRows do
            local v604
            if v603.checkOn then
                v604 = v603.checkOn()
            else
                v604 = false
            end
            if v604 ~= v603.wasOn then
                v603.wasOn = v604
                v603.ring.Visible = v604
                v603.rim.Visible = not v604
                if v604 then
                    v_u_205.GS.ringPop(v603.ring)
                end
            end
            if not (v603.tick and v603.checkTick) then
                continue
            end
            v603.tick.Visible = v603.checkTick()
        end
    end
end
v_u_228 = function() -- name: render
    -- upvalues: (copy) v_u_205, (ref) v_u_64, (ref) v_u_66, (copy) v_u_9, (copy) v_u_42, (copy) v_u_29, (copy) v_u_171, (copy) v_u_40, (copy) v_u_27, (copy) v_u_26, (copy) v_u_466, (copy) v_u_221, (ref) v_u_218, (ref) v_u_215, (copy) v_u_222, (copy) v_u_17, (ref) v_u_219, (ref) v_u_220, (ref) v_u_422, (ref) v_u_223, (copy) v_u_57, (copy) v_u_605, (copy) v_u_516, (copy) v_u_406, (copy) v_u_21, (ref) v_u_230, (ref) v_u_227, (copy) v_u_525, (copy) v_u_32, (copy) v_u_517, (copy) v_u_310
    local v606 = v_u_205.open and not v_u_205.revealing
    if v606 then
        if v_u_64.dance == nil then
            if v_u_205.tab == "locker" then
                v606 = v_u_205.kind == "dance"
            else
                v606 = false
            end
        else
            v606 = true
        end
    end
    local v607 = require(script.Parent.DancePlay).set
    local v608 = v_u_66
    local v609
    if v606 then
        local v610 = v_u_9.danceOf
        local v611 = v_u_64.dance
        if v611 == nil then
            v611 = v_u_9.danceOf(v_u_42("EquipDance"))
        end
        v609 = v610(v611)
    else
        v609 = nil
    end
    v607(v608, v609, true)
    local v612 = v_u_205.blastOn()
    v_u_29.bigGoal(v612)
    if v612 then
        v_u_171()
    end
    if v612 then
        local v613 = require(script.Parent.BlastView).set
        local v614 = v_u_64.blast
        if v614 == nil then
            v614 = v_u_9.blastOf(v_u_42("EquipBlast"))
        end
        local v615 = v_u_29.goalFrame()
        local v616 = v_u_64.glove
        if v616 == nil then
            local v617 = v_u_40:GetAttribute("EquipGlove")
            v616 = type(v617) ~= "string" and "" or v617
        end
        v613(v614, v615, v616)
    else
        require(script.Parent.BlastView).set(nil)
    end
    if v_u_205.open then
        v_u_27.screen(v_u_205.tab ~= "shop" and "locker" or ("shop:%*"):format((v_u_26.section())))
        v_u_27.cardAt("locker", ({
            ["starter"] = "Starter",
            ["offer"] = "FirstOffer",
            ["short"] = "CoinsShort"
        })[v_u_205.modal or ""])
        if v_u_205.tab ~= "locker" then
            v_u_205.tab = "shop"
            v_u_466.call.opened()
        end
        local v618
        if v_u_205.tab == "locker" and v_u_205.trying == nil then
            v618 = not v_u_205.revealing
        else
            v618 = false
        end
        local v619
        if v_u_205.tab == "shop" and v_u_205.trying ~= nil then
            v619 = not v_u_205.revealing
        else
            v619 = false
        end
        local v620
        if v_u_205.tab == "shop" and v_u_205.trying == nil then
            v620 = not v_u_205.revealing
        else
            v620 = false
        end
        for v621, v622 in v_u_221 do
            v_u_205.GS.setLit(v622.b.face, v621 == v_u_205.tab, v622.word)
        end
        v_u_218.Visible = v618
        v_u_215.Visible = v618
        for v623, v624 in v_u_222 do
            v624.b.hit.Visible = v618
            local v625
            if v623 == v_u_205.kind then
                v625 = true
            elseif v623 == "goal" then
                v625 = v_u_205.kind == "blast"
            else
                v625 = false
            end
            v_u_205.GS.setLit(v624.b.face, v625, v624.word)
        end
        local v626
        if v618 then
            v626 = v_u_205.kind == "goal" and true or v_u_205.kind == "blast"
        else
            v626 = v618
        end
        for v627, v628 in v_u_205.switch do
            v628.b.hit.Visible = v626
            v_u_205.GS.setLit(v628.b.face, v_u_205.kind == v627, v628.word)
        end
        local v629 = 128 + (not v626 and 0 or v_u_205.SWITCH_H)
        v_u_215.Position = UDim2.new(1, -471, 0, v629)
        v_u_215.Size = UDim2.fromOffset(398, v_u_17.H - v629 - 20)
        v_u_219.hit.Visible = v619
        v_u_220.Visible = v618 or v619
        v_u_422 = v618
        if v618 then
            v_u_220.AnchorPoint = Vector2.zero
            v_u_220.Position = UDim2.fromOffset(62, 64)
            v_u_220.Size = UDim2.fromOffset(300, 90)
        else
            v_u_220.AnchorPoint = Vector2.new(1, 0)
            v_u_220.Position = UDim2.new(1, -68, 0.5, -108.5)
            v_u_220.Size = UDim2.fromOffset(240, 200)
        end
        local v630 = v_u_223
        local v631 = v_u_57
        local v632 = v_u_40:GetAttribute("Coins")
        v630.Text = v631(type(v632) ~= "number" and 0 or v632)
        if v618 then
            v_u_605()
        end
        v_u_516()
        v_u_406()
        v_u_26.show(v620)
        if not v_u_205.revealing then
            if v620 then
                v620 = v_u_26.packsUp()
            end
            if v620 then
                local v633, v634, v635 = v_u_26.packsPlace()
                v_u_21.place(v633, v634, v635)
            end
            if v620 == v_u_230 then
                if v620 then
                    v_u_21.render()
                end
            else
                v_u_230 = v620
                v_u_21.show(v620)
            end
        end
        for _, v636 in v_u_227:GetChildren() do
            v636:Destroy()
        end
        v_u_227.Visible = v_u_205.modal ~= nil
        if v_u_205.modal == "confirm" then
            v_u_525()
        elseif v_u_205.modal == "starter" then
            local v637 = v_u_32.STARTER_W
            local v638 = v_u_32.STARTER_H
            v_u_17.spotDim(v_u_227)
            local _, v639 = v_u_17.spotCard(v_u_227, v637, v638, UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5))
            v_u_32.starterBody(v639, v_u_517, function()
                -- upvalues: (ref) v_u_466, (ref) v_u_9, (ref) v_u_310
                if v_u_466.starterLog then
                    v_u_466.starterLog.robux(v_u_9.STARTER)
                end
                v_u_310(v_u_9.STARTER)
            end)
        elseif v_u_205.modal == "offer" and v_u_466.offerCard then
            v_u_466.offerCard()
        elseif v_u_205.modal == "short" and v_u_466.card then
            v_u_466.card()
        end
        if v_u_205.modal ~= nil and v_u_205.modal == v_u_205.drawnModal then
            v_u_17.spotSettle(v_u_227)
        end
        v_u_205.drawnModal = v_u_205.modal
        if v_u_466.logs then
            v_u_466.logs()
        end
    end
end
local v_u_640 = {}
local v_u_641 = {}
local v_u_642 = nil
local v_u_643 = nil
local v_u_644 = nil
local v_u_645 = nil
local v_u_646 = {}
local function v_u_653(p647) -- name: setCharactersHidden
    -- upvalues: (copy) v_u_646, (copy) v_u_1
    if not p647 then
        for v648 in v_u_646 do
            v648.LocalTransparencyModifier = 0
        end
        local v649 = v_u_646
        table.clear(v649)
    end
    for _, v650 in v_u_1:GetPlayers() do
        local v651 = v650.Character
        if not v651 then
            continue
        end
        for _, v652 in v651:GetDescendants() do
            if not (v652:IsA("BasePart") or v652:IsA("Decal")) then
                continue
            end
            v652.LocalTransparencyModifier = p647 and 1 or 0
            if not p647 then
                continue
            end
            v_u_646[v652] = true
        end
    end
end
local function v_u_659() -- name: getControls
    -- upvalues: (ref) v_u_642, (copy) v_u_40
    if v_u_642 == nil then
        local v654 = v_u_40:FindFirstChild("PlayerScripts")
        if v654 then
            v654 = v654:FindFirstChild("PlayerModule")
        end
        local v655, v656
        if v654 and v654:IsA("ModuleScript") then
            local v657 = require
            v655, v656 = pcall(v657, v654)
        else
            v655 = false
            v656 = nil
        end
        local v658
        if v655 and v656 then
            v658 = v656:GetControls()
        else
            v658 = false
        end
        v_u_642 = v658
    end
    return v_u_642 or nil
end
local v_u_660 = nil
local v_u_661 = 0
local function v_u_669() -- name: enterMenu
    -- upvalues: (ref) v_u_661, (copy) v_u_13, (copy) v_u_640, (copy) v_u_40, (ref) v_u_213, (ref) v_u_645, (copy) v_u_641, (copy) v_u_4, (copy) v_u_659, (ref) v_u_660, (ref) v_u_643, (copy) v_u_2, (ref) v_u_653
    v_u_661 = v_u_661 + 1
    if v_u_661 <= 1 then
        v_u_13.menuOpen = true
        local v662 = v_u_640
        table.clear(v662)
        for _, v663 in v_u_40:WaitForChild("PlayerGui"):GetChildren() do
            if not v663:IsA("ScreenGui") or (v663 == v_u_213 or (v663 == v_u_645 or (v663.Name == "LockerGuide" or not v663.Enabled))) then
                continue
            end
            v663.Enabled = false
            local v664 = v_u_640
            table.insert(v664, v663)
        end
        local function v665()
            -- upvalues: (ref) v_u_641, (ref) v_u_4
            v_u_641.window = v_u_4.ChatWindowConfiguration.Enabled
            v_u_641.bar = v_u_4.ChatInputBarConfiguration.Enabled
            v_u_4.ChatWindowConfiguration.Enabled = false
            v_u_4.ChatInputBarConfiguration.Enabled = false
        end
        pcall(v665)
        local v666 = v_u_659()
        if v666 then
            local v667 = v666.Disable
            pcall(v667, v666)
        end
        local v668 = v_u_40.Character
        if v668 then
            v668 = v668:FindFirstChild("HumanoidRootPart")
        end
        if v668 and (v668:IsA("BasePart") and not v668.Anchored) then
            v668.Anchored = true
            v_u_660 = v668
        end
        v_u_643 = v_u_2.RenderStepped:Connect(function()
            -- upvalues: (ref) v_u_653
            v_u_653(true)
        end)
    end
end
local function v_u_676() -- name: leaveMenu
    -- upvalues: (ref) v_u_661, (copy) v_u_13, (ref) v_u_643, (ref) v_u_653, (copy) v_u_640, (copy) v_u_641, (copy) v_u_4, (copy) v_u_659, (ref) v_u_660, (copy) v_u_14
    local v670 = v_u_661 - 1
    v_u_661 = math.max(v670, 0)
    if v_u_661 <= 0 then
        v_u_13.menuOpen = false
        if v_u_643 then
            v_u_643:Disconnect()
            v_u_643 = nil
        end
        v_u_653(false)
        for _, v671 in v_u_640 do
            v671.Enabled = true
        end
        local v672 = v_u_640
        table.clear(v672)
        local function v673()
            -- upvalues: (ref) v_u_641, (ref) v_u_4
            if v_u_641.window ~= nil then
                v_u_4.ChatWindowConfiguration.Enabled = v_u_641.window
            end
            if v_u_641.bar ~= nil then
                v_u_4.ChatInputBarConfiguration.Enabled = v_u_641.bar
            end
        end
        pcall(v673)
        local v674 = v_u_659()
        if v674 then
            local v675 = v674.Enable
            pcall(v675, v674)
        end
        if v_u_660 then
            v_u_660.Anchored = false
            v_u_660 = nil
        end
        v_u_14.override = nil
    end
end
local function v_u_678() -- name: maybeStarter
    -- upvalues: (copy) v_u_9, (copy) v_u_40, (copy) v_u_205, (copy) v_u_466, (copy) v_u_32, (copy) v_u_63
    local v677 = v_u_9.starterAsk("locker", {
        ["bought"] = nil,
        ["seen"] = nil,
        ["wonLast"] = false,
        ["live"] = true,
        ["bought"] = v_u_40:GetAttribute("StarterBought") == true,
        ["seen"] = v_u_40:GetAttribute("StarterSeen") == true
    })
    if v_u_205.tab == "locker" and (v_u_205.modal == nil and v677) then
        v_u_205.modal = "starter"
        v_u_466.starterLog = v_u_32.log("Starter", "Locker")
        v_u_40:SetAttribute("StarterSeen", true)
        task.spawn(v_u_63, "starterSeen", {})
    end
end
function v_u_466.maybeOffer(p679)
    -- upvalues: (copy) v_u_205, (copy) v_u_466, (copy) v_u_32
    if v_u_205.tab == "shop" and v_u_205.modal == nil then
        v_u_466.preview = p679 == true
        if p679 then
            v_u_205.modal = "offer"
            return
        elseif v_u_32.dealDue() then
            v_u_205.modal = "offer"
            v_u_466.offerLog = v_u_32.log("Ladder", "Shop")
            v_u_32.dealShown()
        end
    else
        return
    end
end
function v_u_39.isOpen() -- name: isOpen
    -- upvalues: (copy) v_u_205
    return v_u_205.open
end
local v_u_680 = game:GetService("ContentProvider")
local v_u_681 = {}
local v_u_682 = false
local function v_u_695(p683, p_u_684) -- name: preloadLooks
    -- upvalues: (copy) v_u_6, (copy) v_u_681, (copy) v_u_9, (copy) v_u_680
    local v685 = v_u_6:FindFirstChild("Assets")
    if v685 then
        v685 = v685:FindFirstChild("Looks")
    end
    if v685 then
        local v_u_686 = {}
        local v687 = v685:FindFirstChild("Glove")
        if v687 and not (v_u_681[v687] or table.find(v_u_686, v687)) then
            table.insert(v_u_686, v687)
        end
        for _, v688 in { p683 or "glove", p683 == "goal" and "glove" or "goal" } do
            for _, v689 in v_u_9.list(v688) do
                local v690 = v685:FindFirstChild(v689.id)
                if not v690 or (v_u_681[v690] or table.find(v_u_686, v690)) then
                    continue
                end
                table.insert(v_u_686, v690)
            end
        end
        for _, v691 in v685:GetChildren() do
            if not v691 or (v_u_681[v691] or table.find(v_u_686, v691)) then
                continue
            end
            table.insert(v_u_686, v691)
        end
        task.spawn(function()
            -- upvalues: (copy) v_u_686, (ref) v_u_681, (ref) v_u_680, (copy) p_u_684
            for _, v692 in v_u_686 do
                if v_u_681[v692] then
                    continue
                end
                v_u_681[v692] = true
                local v693 = v_u_680.PreloadAsync
                local v694 = v_u_680
                pcall(v693, v694, { v692 })
                if p_u_684 <= 0 then
                    continue
                end
                task.wait(p_u_684)
            end
        end)
    end
end
local function v_u_698() -- name: glovesDefault
    -- upvalues: (copy) v_u_205, (copy) v_u_40, (copy) v_u_9, (copy) v_u_48, (ref) v_u_64
    if v_u_205.kind == "glove" and v_u_205.tab == "locker" then
        local v696 = v_u_40:GetAttribute("EquipGlove")
        if (type(v696) ~= "string" and "" or v696) == "" then
            for _, v697 in v_u_9.list("glove", true) do
                if not v_u_48(v697.id) then
                    continue
                end
                v_u_205.sel = v697.id
                v_u_64 = {
                    ["glove"] = v697.id
                }
                return
            end
        end
    end
end
function v_u_39.open(p699, p700) -- name: open
    -- upvalues: (copy) v_u_205, (copy) v_u_13, (copy) v_u_39, (copy) v_u_695, (ref) v_u_682, (copy) v_u_20, (copy) v_u_680, (copy) v_u_24, (ref) v_u_407, (copy) v_u_408, (copy) v_u_26, (copy) v_u_21, (copy) v_u_9, (ref) v_u_64, (copy) v_u_698, (copy) v_u_669, (ref) v_u_66, (copy) v_u_84, (copy) v_u_171, (copy) v_u_296, (ref) v_u_213, (copy) v_u_678, (copy) v_u_466, (ref) v_u_228
    if not v_u_205.open and (not v_u_13.myKey or v_u_39.onCard()) then
        v_u_695("glove", 0)
        if not v_u_682 then
            v_u_682 = true
            task.spawn(function()
                -- upvalues: (ref) v_u_20, (ref) v_u_680
                local v701 = require(script.Parent.PackStage)
                local v702 = {
                    v_u_20.burst.image,
                    v_u_20.wisps.image,
                    v_u_20.goal.image,
                    v701.BEAM_TEXTURE
                }
                for _, v703 in { v701.FX, v701.PRINTS } do
                    for _, v704 in v703 do
                        table.insert(v702, v704)
                    end
                end
                local v705 = v_u_680.PreloadAsync
                local v706 = v_u_680
                pcall(v705, v706, v702)
            end)
        end
        v_u_205.open = true
        v_u_205.kind = "glove"
        local v707
        if p699 == "locker" then
            v707 = v_u_24.on()
        else
            v707 = false
        end
        if not v707 and (p699 == "locker" and v_u_407) then
            v_u_205.kind = "title"
            v_u_407 = false
            for _, v708 in v_u_408 do
                v708.Visible = v_u_407
            end
        end
        v_u_205.sel = nil
        v_u_205.modal = nil
        v_u_205.trying = nil
        v_u_205.revealing = false
        local v709 = p699 == "packs"
        local v710 = p699 == "coins"
        if v709 then
            v_u_26.select(v_u_21.allowed() and "packs" or "featured")
            p699 = "shop"
        elseif v710 then
            v_u_26.coins("Hub")
            p699 = "shop"
        end
        if p700 then
            p700 = v_u_9.item(p700)
        end
        if p699 == "shop" and not (v709 or v710) then
            if p700 and p700.only ~= "limited" then
                v_u_26.select(p700.kind, p700.id)
            else
                v_u_26.select("featured")
            end
        end
        v_u_205.tab = p699
        v_u_64 = {}
        if p700 and p700.kind ~= "power" then
            v_u_205.kind = p700.kind
            v_u_205.sel = p700.id
            v_u_64 = {
                [p700.kind] = p700.id
            }
        elseif not (p700 or v707) then
            v_u_698()
        end
        v_u_669()
        if not (v_u_66 and v_u_66.Parent) then
            v_u_84()
        end
        v_u_171()
        v_u_296()
        v_u_213.Enabled = true
        if not (v707 or v710) then
            v_u_678()
            if v_u_466.maybeOffer then
                v_u_466.maybeOffer()
            end
        end
        v_u_228()
        if p699 == "locker" then
            v_u_24.tapped("locker")
        end
    end
end
function v_u_39.onCard() -- name: onCard
    -- upvalues: (copy) v_u_13
    local v711
    if v_u_13.myKey == nil then
        v711 = false
    else
        v711 = v_u_13.phase == "over"
    end
    return v711
end
function v_u_39.close() -- name: close
    -- upvalues: (copy) v_u_205, (ref) v_u_66, (copy) v_u_29, (copy) v_u_466, (copy) v_u_25, (copy) v_u_28, (copy) v_u_21, (ref) v_u_230, (copy) v_u_26, (copy) v_u_27, (ref) v_u_213, (ref) v_u_89, (ref) v_u_88, (ref) v_u_87, (ref) v_u_64, (copy) v_u_171, (copy) v_u_406, (copy) v_u_676, (copy) v_u_24
    if v_u_205.open then
        v_u_205.open = false
        require(script.Parent.DancePlay).set(v_u_66, nil)
        require(script.Parent.BlastView).set(nil)
        v_u_29.bigGoal(false)
        v_u_205.modal = nil
        if v_u_466.logs then
            v_u_466.logs()
        end
        v_u_205.trying = nil
        v_u_205.revealing = false
        v_u_25.stop()
        v_u_28.close()
        v_u_21.abort()
        v_u_230 = false
        v_u_21.show(false)
        v_u_26.show(false)
        v_u_27.screen("")
        v_u_27.cardAt("locker", nil)
        v_u_213.Enabled = false
        v_u_89 = false
        v_u_29.hideKeeper("gloves", false)
        if v_u_88 then
            v_u_88:Disconnect()
            v_u_88 = nil
        end
        if v_u_87 then
            v_u_87:Destroy()
            v_u_87 = nil
        end
        v_u_64 = {}
        v_u_171()
        v_u_406()
        v_u_676()
        v_u_24.tapped("close")
    end
end
v_u_229 = function(p712) -- name: setTab
    -- upvalues: (copy) v_u_21, (copy) v_u_205, (ref) v_u_64, (copy) v_u_698, (copy) v_u_171, (copy) v_u_296, (copy) v_u_24, (copy) v_u_678, (copy) v_u_466, (ref) v_u_228
    if not v_u_21.busy() and (v_u_205.tab ~= p712 or v_u_205.trying ~= nil) then
        v_u_205.tab = p712
        v_u_205.trying = nil
        v_u_205.sel = nil
        v_u_64 = {}
        v_u_698()
        v_u_171()
        v_u_296()
        if not v_u_24.on() then
            v_u_678()
            if v_u_466.maybeOffer then
                v_u_466.maybeOffer()
            end
        end
        v_u_228()
    end
end
local function v_u_715(p713) -- name: startTry
    -- upvalues: (copy) v_u_27, (copy) v_u_205, (copy) v_u_9, (copy) v_u_302, (copy) v_u_296, (ref) v_u_228
    v_u_27.press("view")
    v_u_205.trying = p713
    v_u_205.sel = p713
    local v714 = v_u_9.item(p713)
    v_u_205.kind = not v714 and "goal" or v714.kind
    v_u_302()
    v_u_296()
    v_u_228()
end
local function v_u_718(p716) -- name: wearNow
    -- upvalues: (copy) v_u_9, (copy) v_u_205, (copy) v_u_305, (copy) v_u_296
    local v717 = v_u_9.item(p716)
    if v717 then
        v_u_205.tab = "locker"
        v_u_205.trying = nil
        v_u_205.kind = v717.kind
        v_u_305(p716)
        v_u_296()
    end
end
local function v_u_721(p719) -- name: setKind
    -- upvalues: (copy) v_u_205, (ref) v_u_64, (copy) v_u_698, (copy) v_u_24, (ref) v_u_407, (copy) v_u_408, (copy) v_u_171, (copy) v_u_296, (ref) v_u_228
    if v_u_205.kind ~= p719 then
        v_u_205.kind = p719
        v_u_205.sel = nil
        v_u_64 = {}
        v_u_698()
        if p719 == "goal" then
            v_u_24.tapped("goalsTab")
        end
        if p719 == "title" and v_u_407 then
            v_u_407 = false
            for _, v720 in v_u_408 do
                v720.Visible = v_u_407
            end
        end
        v_u_171()
        v_u_296()
        v_u_228()
    end
end
local v_u_722 = {}
local v_u_723 = false
local v_u_724 = v_u_8.Postmatch.LevelReveal
local v_u_725 = game:GetService("UserInputService")
local v_u_726 = require(script.Parent.PackStage)
local v_u_727 = nil
local function v_u_729() -- name: clearOverlay
    -- upvalues: (ref) v_u_645, (ref) v_u_727
    v_u_645.Enabled = false
    for _, v728 in v_u_727:GetChildren() do
        if not v728:IsA("GuiObject") then
            continue
        end
        v728:Destroy()
    end
end
local function v_u_734(p730) -- name: tierIndex
    -- upvalues: (copy) v_u_8
    local v731 = string.upper(p730)
    for v732, v733 in v_u_8.Road.Tiers do
        if not string.find(v731, string.upper(v733.name), 1, true) then
            continue
        end
        return v732
    end
    return 1
end
local function v_u_762() -- name: takeBatch
    -- upvalues: (copy) v_u_722, (copy) v_u_9, (copy) v_u_8, (copy) v_u_734
    local v735 = 0
    local v736 = 0
    local v737 = {}
    local v738 = nil
    for _, v739 in v_u_722 do
        for _, v740 in v739.rewards do
            if type(v740) ~= "table" or v739.title then
                continue
            end
            local v741 = v740.coins
            v735 = v735 + (tonumber(v741) or 0)
            local v742 = v740.level
            local v743 = tonumber(v742) or v739.level
            v736 = math.max(v736, v743)
            local v744 = v740.item
            local v745
            if type(v744) == "string" and not v740.swapped then
                v745 = v_u_9.item(v740.item)
            else
                v745 = nil
            end
            if not v745 then
                continue
            end
            table.insert(v737, {
                ["level"] = v743,
                ["item"] = v745
            })
        end
        if not v739.title then
            break
        end
        local v746 = v_u_8.Road.Tiers[v_u_734(v739.title)].at
        local v747 = v739.before
        if not v747 then
            local v748 = v746 - 15
            v747 = math.max(v748, 0)
        end
        local v749 = v739.after or v746 + 10
        local v750 = v739.best or v747
        if v738 then
            local v751 = {}
            local v752 = v738.from
            v751.from = math.min(v752, v747)
            local v753 = v738.to
            v751.to = math.max(v753, v749)
            local v754 = v738.best
            v751.best = math.min(v754, v750)
            v738 = v751
        else
            v738 = {
                ["from"] = v747,
                ["to"] = v749,
                ["best"] = v750
            }
        end
    end
    local v755 = v_u_722
    table.clear(v755)
    table.sort(v737, function(p756, p757)
        if p756.level ~= p757.level then
            return p756.level < p757.level
        end
        local v758
        if p756.item.kind == "glove" then
            v758 = p757.item.kind ~= "glove"
        else
            v758 = false
        end
        return v758
    end)
    local v759 = {}
    for _, v760 in v737 do
        local v761 = {
            ["title"] = ("Level %*!"):format(v760.level),
            ["item"] = v760.item
        }
        table.insert(v759, v761)
    end
    return v759, v735, v736, v738
end
local function v_u_765(p763) -- name: stillModel
    for _, v764 in p763:GetDescendants() do
        if not v764:IsA("BasePart") then
            continue
        end
        v764.CanCollide = false
        v764.CanQuery = false
        v764.CanTouch = false
        v764.CastShadow = false
        v764.Anchored = true
    end
end
local function v_u_804(p_u_766) -- name: rewardModel
    -- upvalues: (ref) v_u_66, (copy) v_u_724, (copy) v_u_10, (copy) v_u_765, (copy) v_u_29, (copy) v_u_40
    if p_u_766.kind ~= "dance" then
        if p_u_766.kind == "glove" then
            local v_u_767 = Instance.new("Model")
            v_u_767.Name = "LevelGloves"
            for v768, v769 in {
                ["LeftHand"] = -0.7,
                ["RightHand"] = 0.7
            } do
                local v770 = Instance.new("Part")
                v770.Name = v768
                v770.Size = Vector3.new(1, 1, 1)
                v770.Transparency = 1
                v770.Anchored = true
                v770.CFrame = CFrame.new(v769, 0, 0) * CFrame.Angles(0, 0, 3.141592653589793) * CFrame.Angles(0, 3.141592653589793, 0)
                v770.Parent = v_u_767
            end
            v_u_767.WorldPivot = CFrame.new()
            v_u_10.dressGloves(v_u_767, p_u_766.id)
            v_u_765(v_u_767)
            local v_u_771 = v_u_724.GloveHeight
            v_u_767.PrimaryPart = nil
            local v_u_772 = nil
            pcall(function()
                -- upvalues: (copy) v_u_767, (copy) v_u_771, (copy) v_u_772
                local v773 = v_u_767:GetExtentsSize()
                local v774
                if v_u_771 then
                    local v775 = v_u_771
                    local v776 = v773.Y
                    v774 = v775 / math.max(v776, 0.05)
                else
                    local v777 = v_u_772 or 1
                    local v778 = v773.X
                    v774 = v777 / math.max(v778, 0.05)
                end
                v_u_767:ScaleTo(v_u_767:GetScale() * v774)
            end)
            v_u_767.WorldPivot = v_u_767:GetBoundingBox()
            return v_u_767
        end
        local v_u_779 = v_u_29.get().goal:Clone()
        v_u_779:SetAttribute(v_u_10.LIT, nil)
        for _, v780 in v_u_779:GetDescendants() do
            if not (v780:IsA("BasePart") or v780:IsA("Decal")) then
                continue
            end
            v780.LocalTransparencyModifier = 0
        end
        local v781 = v_u_10.uprightPivot(v_u_779) or v_u_779:GetPivot()
        v_u_779.PrimaryPart = nil
        v_u_779.WorldPivot = v781
        v_u_10.goalSkin(v_u_779, p_u_766.id, v_u_40.UserId)
        v_u_765(v_u_779)
        local v_u_782 = v_u_724.GoalWidth
        v_u_779.PrimaryPart = nil
        local v_u_783 = nil
        pcall(function()
            -- upvalues: (copy) v_u_779, (copy) v_u_783, (copy) v_u_782
            local v784 = v_u_779:GetExtentsSize()
            local v785
            if v_u_783 then
                local v786 = v_u_783
                local v787 = v784.Y
                v785 = v786 / math.max(v787, 0.05)
            else
                local v788 = v_u_782 or 1
                local v789 = v784.X
                v785 = v788 / math.max(v789, 0.05)
            end
            v_u_779:ScaleTo(v_u_779:GetScale() * v785)
        end)
        v_u_779.WorldPivot = v_u_779:GetBoundingBox()
        return v_u_779
    end
    if not v_u_66 then
        return nil
    end
    local v790 = v_u_66.Archivable
    v_u_66.Archivable = true
    local v_u_791 = v_u_66:Clone()
    v_u_66.Archivable = v790
    v_u_791.Name = "LevelDance"
    for _, v792 in v_u_791:GetDescendants() do
        if v792:IsA("BasePart") or v792:IsA("Decal") then
            v792.LocalTransparencyModifier = 0
        end
        if not v792:IsA("BasePart") then
            continue
        end
        v792.CanCollide = false
        v792.CanQuery = false
        v792.CanTouch = false
        v792.Anchored = v792.Name == "HumanoidRootPart"
    end
    local v_u_793 = v_u_724.GloveHeight * 1.8
    v_u_791.PrimaryPart = nil
    local v_u_794 = nil
    pcall(function()
        -- upvalues: (copy) v_u_791, (copy) v_u_793, (copy) v_u_794
        local v795 = v_u_791:GetExtentsSize()
        local v796
        if v_u_793 then
            local v797 = v_u_793
            local v798 = v795.Y
            v796 = v797 / math.max(v798, 0.05)
        else
            local v799 = v_u_794 or 1
            local v800 = v795.X
            v796 = v799 / math.max(v800, 0.05)
        end
        v_u_791:ScaleTo(v_u_791:GetScale() * v796)
    end)
    v_u_791.WorldPivot = v_u_791:GetBoundingBox()
    local v_u_801 = nil
    local function v803() -- name: sync
        -- upvalues: (copy) v_u_791, (ref) v_u_801, (copy) p_u_766
        local v802 = v_u_791:IsDescendantOf(workspace)
        if v802 and not v_u_801 then
            v_u_801 = require(script.Parent.DancePlay).play(v_u_791, p_u_766.id, nil, true)
        elseif not v802 and v_u_801 then
            v_u_801.stop()
            v_u_801 = nil
        end
    end
    v_u_791.AncestryChanged:Connect(v803)
    return v_u_791
end
local function v_u_815(p805) -- name: stageAt
    -- upvalues: (copy) v_u_29
    local v806 = v_u_29.get()
    local v807 = p805.cframe.LookVector
    local v808 = v807.X
    local v809 = v807.Z
    local v810 = Vector3.new(v808, 0, v809)
    local v811 = v810.Magnitude <= 0.001 and Vector3.new(0, 0, -1) or v810.Unit
    local v812 = v806.stage.WorldPosition
    local v813 = v806.model:FindFirstChild("RevealFloor", true)
    local v814
    if v813 and v813:IsA("Attachment") then
        v814 = v813.WorldPosition.Y
    else
        v814 = v_u_29.floorY()
    end
    return CFrame.lookAt(v812, v812 + v811), v814
end
local v_u_816 = nil
local function v_u_890(p_u_817, p818, p819, p820, p821, p822) -- name: playBeat
    -- upvalues: (copy) v_u_815, (copy) v_u_19, (copy) v_u_34, (copy) v_u_804, (copy) v_u_726, (copy) v_u_13, (copy) v_u_205, (ref) v_u_727, (copy) v_u_17, (copy) v_u_8, (copy) v_u_37, (copy) v_u_204, (copy) v_u_57, (ref) v_u_645, (copy) v_u_724, (copy) v_u_35, (copy) v_u_16, (ref) v_u_816, (copy) v_u_2, (copy) v_u_729
    local v823, v824 = v_u_815(p818)
    local v825 = p819.item
    local v_u_826 = v825.rarity
    local v_u_827 = v_u_19.RARITY[v825.rarity] or v_u_34.frame
    if 0.3 * v_u_827.R + 0.59 * v_u_827.G + 0.11 * v_u_827.B < 0.35 then
        v_u_827 = v_u_827:Lerp(Color3.new(1, 1, 1), 0.5)
    end
    local v828 = v_u_804(v825)
    local v829 = v_u_726.new
    local v830 = {
        ["parent"] = nil,
        ["view"] = nil,
        ["floorY"] = nil,
        ["kind"] = nil,
        ["rarity"] = nil,
        ["colour"] = nil,
        ["item"] = nil,
        ["seed"] = nil,
        ["noPack"] = true,
        ["parent"] = workspace,
        ["view"] = v823,
        ["floorY"] = v824,
        ["kind"] = v825.kind == "dance" and "glove" or v825.kind,
        ["rarity"] = v_u_826,
        ["colour"] = v_u_827,
        ["item"] = v828,
        ["seed"] = #v825.id
    }
    local v831, v_u_832 = pcall(v829, v830)
    if not v831 then
        warn((("[Locker] the level-up stage failed: %*"):format(v_u_832)))
        if v828 then
            v828:Destroy()
        end
        return v_u_13.myKey == nil and not v_u_205.open and true or false
    end
    p_u_817.stage = v_u_832
    local v_u_833 = v_u_832.b
    local v834 = v_u_19.reducedMotion()
    local v835 = v_u_833.f1 - 0.03
    v_u_832:skipTo(v835)
    v_u_832:update(v835, os.clock())
    local v836 = Instance.new("TextButton")
    v836.Size = UDim2.fromScale(1, 1)
    v836.BackgroundTransparency = 1
    v836.AutoButtonColor = false
    v836.Text = ""
    v836.Parent = v_u_727
    local v_u_837 = v_u_17.box(v_u_727, UDim2.fromScale(1, 1), UDim2.new(), nil, Color3.new(1, 1, 1))
    v_u_837.BackgroundTransparency = 1
    v_u_837.ZIndex = 8
    local v_u_838 = {}
    local v_u_839 = v_u_17.slam(v_u_727, v_u_17.cased(p819.title), 46, Color3.new(1, 1, 1))
    v_u_839.frame.Position = UDim2.new(0.5, 0, 0, 37)
    v_u_839.frame.ZIndex = 9
    v_u_839.frame.Visible = false
    local v_u_840 = v_u_17.glass(v_u_727, 40, 40, UDim2.new(0.5, 0, 0, 72), Vector2.new(0.5, 0), "glass", 20)
    v_u_840.holder.ZIndex = 9
    v_u_840.holder.Visible = false
    local v841 = v_u_19.RARITY[v825.rarity] or v_u_34.frame
    v_u_17.rimColour(v_u_840.face, v841, 0.2)
    local v842 = v825.kind == "goal" and "goal" or (v825.kind == "dance" and "dance" or (v825.kind ~= "blast" and "gloves" or string.lower(v_u_8.Shop.Blast.One)))
    local v843
    if string.find(string.lower(v825.name), v842 .. "$") then
        v843 = v825.name
    else
        v843 = ("%* %*"):format(v825.name, v842)
    end
    local v_u_844 = v_u_17.text(v_u_840.face, v843, 22)
    local v_u_845 = v_u_17.text(v_u_840.face, v825.rarity, v_u_37, {
        ["colour"] = v841,
        ["font"] = v_u_17.BODY
    })
    for _, v846 in { v_u_844, v_u_845 } do
        v846.AnchorPoint = Vector2.new(0, 0.5)
        v846.TextXAlignment = Enum.TextXAlignment.Left
        v846.Size = UDim2.fromOffset(400, 24)
        v846.ZIndex = 2
    end
    local function v849() -- name: fit
        -- upvalues: (ref) v_u_17, (copy) v_u_844, (copy) v_u_845, (copy) v_u_840
        local v847 = v_u_17.textWidth(v_u_844)
        local v848 = v_u_17.textWidth(v_u_845)
        v_u_844.Position = UDim2.new(0, 18, 0.5, 0)
        v_u_845.Position = UDim2.new(0, 18 + v847 + 10, 0.5, 1)
        v_u_840.holder.Size = UDim2.fromOffset(18 + v847 + 10 + v848 + 18, 40)
    end
    v_u_844:GetPropertyChangedSignal("TextBounds"):Connect(v849)
    v_u_845:GetPropertyChangedSignal("TextBounds"):Connect(v849)
    v849()
    local v_u_850
    if p820 and p820 > 0 then
        v_u_850 = v_u_17.box(v_u_727, UDim2.fromOffset(300, 30), UDim2.new(0.5, 0, 1, -24), Vector2.new(0.5, 1))
        v_u_850.ZIndex = 9
        local v852 = v_u_204(v_u_850, 300, ("+%*"):format((v_u_57(p820))), 26, v_u_34.coin, function(p851)
            -- upvalues: (ref) v_u_19
            return v_u_19.coin(p851, 28, false)
        end, 8)
        v852.ZIndex = 9
        table.insert(v_u_838, v852)
        v_u_850.Visible = false
    else
        v_u_850 = nil
    end
    local v_u_853
    if p822 then
        v_u_853 = v_u_17.glassButton(v_u_727, 270, 60, UDim2.new(0.5, 0, 1, -22), Vector2.new(0.5, 1), "volt")
        local v854 = v_u_17.text(v_u_853.face, "Put them on!", 24, {
            ["colour"] = nil,
            ["shadow"] = 0,
            ["colour"] = v_u_17.G.ink
        })
        v854.Size = UDim2.fromScale(1, 1)
        v854.ZIndex = 11
    else
        v_u_853 = v_u_17.glassButton(v_u_727, 170, 52, UDim2.new(1, -40, 1, -22), Vector2.new(1, 1), "volt")
        local v855 = v_u_17.text(v_u_853.face, "Nice!", 22, {
            ["colour"] = nil,
            ["shadow"] = 0,
            ["colour"] = v_u_17.G.ink
        })
        v855.Size = UDim2.fromScale(1, 1)
        v855.ZIndex = 2
    end
    v_u_853.hit.ZIndex = 10
    local v_u_856 = Instance.new("UIScale")
    v_u_856.Parent = v_u_853.hit
    v_u_853.hit.Visible = false
    for _, v857 in v_u_838 do
        v_u_17.fade(v857, 1)
    end
    v_u_645.Enabled = true
    local v_u_858 = false
    local v_u_859 = v834 and "calm" or "play"
    local v860 = os.clock()
    local v861
    if p821 then
        v861 = v_u_724.Hold
    else
        v861 = v_u_724.Between
    end
    local v_u_862 = v860 + v861
    local v_u_863 = v835
    local v_u_864 = nil
    local v_u_865 = 0
    local v_u_866 = false
    local v_u_867 = false
    local function v868() -- name: goOn
        -- upvalues: (ref) v_u_858, (ref) v_u_16
        if not v_u_858 then
            v_u_16.play("tap")
            v_u_858 = true
        end
    end
    v_u_853.tap.Activated:Connect(v868)
    v836.Activated:Connect(function()
        -- upvalues: (ref) v_u_816, (copy) p_u_817, (ref) v_u_858, (copy) v_u_859, (ref) v_u_16, (ref) v_u_862, (ref) v_u_863, (copy) v_u_833, (ref) v_u_864, (copy) v_u_832, (copy) v_u_826
        if v_u_816 == p_u_817 and not v_u_858 then
            if v_u_859 == "calm" then
                if not v_u_858 then
                    v_u_16.play("tap")
                    v_u_858 = true
                end
                return
            else
                local v869 = os.clock() - v_u_862 + v_u_863
                if v869 < v_u_833.rise then
                    local v870 = v_u_833.settle - 0.05
                    v_u_862 = os.clock()
                    v_u_863 = v870
                    v_u_864 = v870
                    v_u_832:skipTo(v870)
                    v_u_16.play((("packSting%*"):format(v_u_826)))
                elseif v_u_833.settle <= v869 and not v_u_858 then
                    v_u_16.play("tap")
                    v_u_858 = true
                end
            end
        else
            return
        end
    end)
    if v834 then
        v_u_832:calm()
        v_u_16.play((("packSting%*"):format(v_u_826)))
        if not v_u_866 then
            v_u_866 = true
            v_u_839.frame.Visible = true
            v_u_839.play()
            v_u_840.holder.Visible = true
            v_u_17.dropIn(v_u_840.holder, 0.12)
            if v_u_850 then
                v_u_850.Visible = true
            end
        end
        for _, v871 in v_u_838 do
            v_u_17.fade(v871, 0)
        end
        if not v_u_867 then
            v_u_867 = true
            v_u_853.hit.Visible = true
            v_u_17.pop(v_u_856, v_u_35.pop0, v_u_35.popPeak, v_u_35.popTime)
        end
    end
    local function v_u_882() -- name: step
        -- upvalues: (copy) v_u_859, (ref) v_u_862, (ref) v_u_863, (copy) v_u_832, (ref) v_u_16, (ref) v_u_865, (copy) v_u_826, (ref) v_u_726, (copy) v_u_833, (ref) v_u_864, (copy) v_u_837, (ref) v_u_827, (ref) v_u_866, (copy) v_u_839, (copy) v_u_840, (ref) v_u_17, (ref) v_u_850, (copy) v_u_838, (ref) v_u_867, (ref) v_u_853, (copy) v_u_856, (ref) v_u_35
        if v_u_859 ~= "calm" and os.clock() >= v_u_862 then
            local v872 = os.clock() - v_u_862 + v_u_863
            for _, v873 in v_u_832:update(v872, os.clock()) do
                if v873 == "burst" then
                    v_u_16.play("packBurst")
                elseif v873 == "burst2" then
                    v_u_16.play("packBurst2")
                elseif v873 == "ring" then
                    v_u_865 = v_u_865 + 1
                    local v874 = v_u_865
                    v_u_16.play((("packRing%*"):format((math.min(v874, 5)))))
                else
                    if v873 ~= "rise" then
                        continue
                    end
                    v_u_16.play((("packSting%*"):format(v_u_826)))
                end
            end
            local v875 = v_u_726.flash(v872, v_u_833, v_u_826)
            if v_u_864 then
                local v876 = v872 - v_u_864
                local v877
                if v876 >= 0 then
                    local v878 = -v876 / 0.08
                    v877 = math.exp(v878) * 0.8
                else
                    v877 = 0
                end
                v875 = math.max(v875, v877)
            end
            v_u_837.BackgroundTransparency = 1 - v875
            v_u_837.BackgroundColor3 = Color3.new(1, 1, 1):Lerp(v_u_827, 0.22)
            if v_u_833.name <= v872 then
                if not v_u_866 then
                    v_u_866 = true
                    v_u_839.frame.Visible = true
                    v_u_839.play()
                    v_u_840.holder.Visible = true
                    v_u_17.dropIn(v_u_840.holder, 0.12)
                    if v_u_850 then
                        v_u_850.Visible = true
                    end
                end
                local v879 = (v872 - v_u_833.name) / 0.3
                local v880 = math.clamp(v879, 0, 1)
                for _, v881 in v_u_838 do
                    v_u_17.fade(v881, 1 - v880)
                end
            end
            if v_u_833.settle <= v872 then
                if v_u_867 then
                    return
                end
                v_u_867 = true
                v_u_853.hit.Visible = true
                v_u_17.pop(v_u_856, v_u_35.pop0, v_u_35.popPeak, v_u_35.popTime)
            end
        end
    end
    p_u_817.conn = v_u_2.RenderStepped:Connect(function()
        -- upvalues: (ref) v_u_816, (copy) p_u_817, (ref) v_u_858, (ref) v_u_13, (ref) v_u_205, (copy) v_u_882
        if v_u_816 == p_u_817 and not v_u_858 then
            if v_u_13.myKey ~= nil or v_u_205.open then
                v_u_858 = true
            else
                local v883 = v_u_882
                local v884, v885 = pcall(v883)
                if not v884 then
                    warn((("[Locker] the level-up reveal stopped: %*"):format(v885)))
                    v_u_858 = true
                end
            end
        else
            return
        end
    end)
    while not v_u_858 and v_u_816 == p_u_817 and (v_u_13.myKey == nil and not v_u_205.open) do
        task.wait()
    end
    if p_u_817.conn then
        p_u_817.conn:Disconnect()
        p_u_817.conn = nil
    end
    local v886 = p_u_817.stage
    p_u_817.stage = nil
    if v886 then
        local v887 = v886.destroy
        pcall(v887, v886)
    end
    v_u_729()
    local v888
    if v_u_816 == p_u_817 then
        local v889 = v_u_13.myKey ~= nil or v_u_205.open
        v888 = not v889
    else
        v888 = false
    end
    return v888
end
local function v_u_911(p891, p892) -- name: revealLevels
    -- upvalues: (copy) v_u_40, (ref) v_u_816, (copy) v_u_27, (copy) v_u_729, (copy) v_u_29, (copy) v_u_676, (copy) v_u_669, (copy) v_u_14, (copy) v_u_890, (copy) v_u_24, (copy) v_u_466
    local v893 = v_u_40:GetAttribute("FirstKit") == true
    local v894 = v_u_816
    if v894 then
        v_u_816 = nil
        v_u_27.cardAt("reveal", nil)
        if v894.conn then
            v894.conn:Disconnect()
            v894.conn = nil
        end
        local v895 = v894.stage
        v894.stage = nil
        if v895 then
            local v896 = v895.destroy
            pcall(v896, v895)
        end
        v_u_729()
        v_u_29.dim(false)
        v_u_29.keeper(true)
        v_u_676()
    end
    v_u_669()
    local v897 = {
        ["conn"] = nil,
        ["stage"] = nil
    }
    v_u_816 = v897
    v_u_27.cardAt("reveal", "LevelUp")
    local v898 = v_u_29.view("reveal")
    v_u_14.override = v898
    v_u_29.dim(true)
    v_u_29.keeper(false)
    for v899, v900 in p891 do
        if v_u_816 == v897 then
            local v901 = v_u_890
            local v902
            if v899 == #p891 then
                v902 = p892
            else
                v902 = nil
            end
            local v903 = v899 == 1
            local v904
            if v893 then
                v904 = v899 == #p891
            else
                v904 = v893
            end
            if v901(v897, v898, v900, v902, v903, v904) then
                continue
            end
        end
    end
    if v_u_816 == v897 then
        local v905 = v_u_816
        if v905 then
            v_u_816 = nil
            v_u_27.cardAt("reveal", nil)
            if v905.conn then
                v905.conn:Disconnect()
                v905.conn = nil
            end
            local v906 = v905.stage
            v905.stage = nil
            if v906 then
                local v907 = v906.destroy
                pcall(v907, v906)
            end
            v_u_729()
            v_u_29.dim(false)
            v_u_29.keeper(true)
            v_u_676()
        end
        if v893 then
            v_u_24.revealed()
            return
        end
        if v_u_466.first.straight() then
            local v908 = {}
            for _, v909 in p891 do
                local v910 = v909.item.id
                table.insert(v908, v910)
            end
            if v_u_466.first.kitReveal(v908) then
                v_u_24.hint()
            end
        end
    end
end
local function v_u_930(p912, p913) -- name: coinsLine
    -- upvalues: (copy) v_u_729, (copy) v_u_17, (ref) v_u_727, (copy) v_u_724, (copy) v_u_19, (copy) v_u_57, (copy) v_u_34, (ref) v_u_645, (copy) v_u_16, (copy) v_u_13, (copy) v_u_205, (ref) v_u_816
    v_u_729()
    local v914 = v_u_17.glass(v_u_727, 52, 52, UDim2.new(0.5, 0, 0, v_u_724.LineY), Vector2.new(0.5, 0), "glass", 26)
    local v_u_915 = v914.holder
    local v_u_916 = v_u_17.icon(v914.face, "badge", 40)
    v_u_916.AnchorPoint = Vector2.new(0.5, 0.5)
    v_u_916.ZIndex = 2
    local v917 = v_u_17.text(v_u_916, tostring(p912), 17, {
        ["font"] = v_u_17.BODY
    })
    v917.Size = UDim2.fromScale(1, 1)
    v917.Position = UDim2.fromScale(0, 0.04)
    v917.ZIndex = 3
    local v_u_918 = v_u_17.text(v914.face, ("Level %*"):format(p912), 24)
    local v_u_919 = v_u_17.box(v914.face, UDim2.fromOffset(2, 24), UDim2.new(), Vector2.new(0, 0.5), Color3.new(1, 1, 1))
    v_u_919.BackgroundTransparency = 0.8
    v_u_919.ZIndex = 2
    local v_u_920 = v_u_19.coin(v914.face, 26, false)
    v_u_920.ZIndex = 2
    local v_u_921 = v_u_17.text(v914.face, ("+%*"):format((v_u_57(p913))), 24, {
        ["colour"] = v_u_34.coin,
        ["font"] = v_u_17.BODY
    })
    for _, v922 in { v_u_918, v_u_921 } do
        v922.AnchorPoint = Vector2.new(0, 0.5)
        v922.TextXAlignment = Enum.TextXAlignment.Left
        v922.Size = UDim2.fromOffset(200, 26)
        v922.ZIndex = 2
    end
    local function v928() -- name: fit
        -- upvalues: (copy) v_u_916, (copy) v_u_918, (ref) v_u_17, (copy) v_u_919, (copy) v_u_920, (copy) v_u_921, (copy) v_u_915
        local v923 = 10
        v_u_916.Position = UDim2.new(0, v923 + 20, 0.5, 0)
        local v924 = v923 + 52
        v_u_918.Position = UDim2.new(0, v924, 0.5, 0)
        local v925 = v924 + (v_u_17.textWidth(v_u_918) + 12)
        v_u_919.Position = UDim2.new(0, v925, 0.5, 0)
        local v926 = v925 + 14
        v_u_920.Position = UDim2.new(0, v926 + 13, 0.5, 0)
        local v927 = v926 + 34
        v_u_921.Position = UDim2.new(0, v927, 0.5, 0)
        v_u_915.Size = UDim2.fromOffset(v927 + v_u_17.textWidth(v_u_921) + 20, 52)
    end
    v_u_918:GetPropertyChangedSignal("TextBounds"):Connect(v928)
    v_u_921:GetPropertyChangedSignal("TextBounds"):Connect(v928)
    v928()
    v_u_17.dropIn(v_u_915)
    v_u_645.Enabled = true
    v_u_16.play("perfect")
    local v929 = os.clock() + v_u_724.Line
    while os.clock() < v929 and (v_u_13.myKey == nil and (not v_u_205.open and v_u_816 == nil)) do
        task.wait(0.1)
    end
    if v_u_816 == nil then
        v_u_729()
    end
end
local function v_u_1041() -- name: levelKeys
    -- upvalues: (copy) v_u_18, (copy) v_u_8, (copy) v_u_9, (copy) v_u_722, (ref) v_u_723, (copy) v_u_13, (copy) v_u_205, (copy) v_u_21, (copy) v_u_40, (copy) v_u_724, (copy) v_u_762, (copy) v_u_911, (copy) v_u_930, (copy) v_u_30, (ref) v_u_816, (copy) v_u_27, (copy) v_u_729, (copy) v_u_29, (copy) v_u_676, (copy) v_u_725
    if v_u_18.on() then
        local v_u_931 = v_u_8.Shop.LevelCoins
        local function v_u_939(...) -- name: reward
            -- upvalues: (ref) v_u_9, (copy) v_u_931
            local v932 = {}
            for _, v933 in { ... } do
                local v934 = v_u_9.levelItems(v933)
                for v935, v936 in v934 do
                    local v937 = {
                        ["level"] = v933,
                        ["coins"] = v935 ~= 1 and 0 or v_u_931,
                        ["item"] = v936
                    }
                    table.insert(v932, v937)
                end
                if #v934 ~= 0 then
                    break
                end
                local v938 = {
                    ["level"] = v933,
                    ["coins"] = v_u_931
                }
                table.insert(v932, v938)
            end
            return v932
        end
        local function v_u_1038(p940) -- name: preview
            -- upvalues: (ref) v_u_8, (copy) v_u_939, (ref) v_u_722, (ref) v_u_723, (ref) v_u_13, (ref) v_u_205, (ref) v_u_21, (ref) v_u_40, (ref) v_u_724, (ref) v_u_762, (ref) v_u_911, (ref) v_u_930, (ref) v_u_30, (ref) v_u_816, (ref) v_u_27, (ref) v_u_729, (ref) v_u_29, (ref) v_u_676
            local v941 = v_u_8.Road.TierCoins
            if p940 then
                local v942 = {
                    ["level"] = 5,
                    ["rewards"] = nil,
                    ["rewards"] = v_u_939(4, 5)
                }
                local v943 = v_u_722
                table.insert(v943, v942)
                if not v_u_723 then
                    v_u_723 = true
                    task.spawn(function()
                        -- upvalues: (ref) v_u_722, (ref) v_u_13, (ref) v_u_205, (ref) v_u_21, (ref) v_u_40, (ref) v_u_724, (ref) v_u_762, (ref) v_u_911, (ref) v_u_930, (ref) v_u_30, (ref) v_u_816, (ref) v_u_27, (ref) v_u_729, (ref) v_u_29, (ref) v_u_676, (ref) v_u_723
                        while true do
                            if #v_u_722 <= 0 then
                                v_u_723 = false
                                return
                            end
                            if v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy()) then
                                break
                            end
                            local v944 = task.wait
                            local v945
                            if v_u_40:GetAttribute("FirstKit") == true then
                                v945 = v_u_724.KitAfter
                            else
                                v945 = v_u_724.After
                            end
                            v944(v945)
                            if v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy()) then
                                continue
                            end
                            local function v951()
                                -- upvalues: (ref) v_u_762, (ref) v_u_911, (ref) v_u_930, (ref) v_u_13, (ref) v_u_205, (ref) v_u_21, (ref) v_u_724, (ref) v_u_30
                                local v946, v947, v948, v949 = v_u_762()
                                if #v946 > 0 then
                                    v_u_911(v946, v947)
                                elseif v947 > 0 and v948 > 0 then
                                    v_u_930(v948, v947)
                                end
                                if v949 then
                                    local v950 = os.clock() + 10
                                    while (v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy())) and (v_u_13.myKey == nil and os.clock() < v950) do
                                        task.wait(0.1)
                                    end
                                    if #v946 > 0 and v_u_13.myKey == nil then
                                        task.wait(v_u_724.ClimbAfter)
                                    end
                                    if v_u_13.myKey == nil and (v_u_13.myKey == nil and not v_u_205.open and not (v_u_13.menuOpen or v_u_21.busy())) then
                                        v_u_30.playClimb(v949.from, v949.to, v949.best)
                                    end
                                end
                            end
                            local v952, v953 = pcall(v951)
                            if v952 then
                                break
                            end
                            warn((("[Locker] the level-up reveal stopped: %*"):format(v953)))
                            local v954 = v_u_816
                            if v954 then
                                v_u_816 = nil
                                v_u_27.cardAt("reveal", nil)
                                if v954.conn then
                                    v954.conn:Disconnect()
                                    v954.conn = nil
                                end
                                local v955 = v954.stage
                                v954.stage = nil
                                if v955 then
                                    local v956 = v955.destroy
                                    pcall(v956, v955)
                                end
                                v_u_729()
                                v_u_29.dim(false)
                                v_u_29.keeper(true)
                                v_u_676()
                            end
                            v_u_729()
                            if v_u_30.isOpen() then
                                v_u_30.close()
                            end
                            local v957 = v_u_722
                            table.clear(v957)
                        end
                        task.wait(v_u_40:GetAttribute("FirstKit") == true and 0.05 or 0.25)
                        continue
                    end)
                end
                local v958 = {
                    ["level"] = 3,
                    ["rewards"] = nil,
                    ["rewards"] = v_u_939(2, 3)
                }
                local v959 = v_u_722
                table.insert(v959, v958)
                if not v_u_723 then
                    v_u_723 = true
                    task.spawn(function()
                        -- upvalues: (ref) v_u_722, (ref) v_u_13, (ref) v_u_205, (ref) v_u_21, (ref) v_u_40, (ref) v_u_724, (ref) v_u_762, (ref) v_u_911, (ref) v_u_930, (ref) v_u_30, (ref) v_u_816, (ref) v_u_27, (ref) v_u_729, (ref) v_u_29, (ref) v_u_676, (ref) v_u_723
                        while true do
                            if #v_u_722 <= 0 then
                                v_u_723 = false
                                return
                            end
                            if v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy()) then
                                break
                            end
                            local v960 = task.wait
                            local v961
                            if v_u_40:GetAttribute("FirstKit") == true then
                                v961 = v_u_724.KitAfter
                            else
                                v961 = v_u_724.After
                            end
                            v960(v961)
                            if v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy()) then
                                continue
                            end
                            local function v967()
                                -- upvalues: (ref) v_u_762, (ref) v_u_911, (ref) v_u_930, (ref) v_u_13, (ref) v_u_205, (ref) v_u_21, (ref) v_u_724, (ref) v_u_30
                                local v962, v963, v964, v965 = v_u_762()
                                if #v962 > 0 then
                                    v_u_911(v962, v963)
                                elseif v963 > 0 and v964 > 0 then
                                    v_u_930(v964, v963)
                                end
                                if v965 then
                                    local v966 = os.clock() + 10
                                    while (v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy())) and (v_u_13.myKey == nil and os.clock() < v966) do
                                        task.wait(0.1)
                                    end
                                    if #v962 > 0 and v_u_13.myKey == nil then
                                        task.wait(v_u_724.ClimbAfter)
                                    end
                                    if v_u_13.myKey == nil and (v_u_13.myKey == nil and not v_u_205.open and not (v_u_13.menuOpen or v_u_21.busy())) then
                                        v_u_30.playClimb(v965.from, v965.to, v965.best)
                                    end
                                end
                            end
                            local v968, v969 = pcall(v967)
                            if v968 then
                                break
                            end
                            warn((("[Locker] the level-up reveal stopped: %*"):format(v969)))
                            local v970 = v_u_816
                            if v970 then
                                v_u_816 = nil
                                v_u_27.cardAt("reveal", nil)
                                if v970.conn then
                                    v970.conn:Disconnect()
                                    v970.conn = nil
                                end
                                local v971 = v970.stage
                                v970.stage = nil
                                if v971 then
                                    local v972 = v971.destroy
                                    pcall(v972, v971)
                                end
                                v_u_729()
                                v_u_29.dim(false)
                                v_u_29.keeper(true)
                                v_u_676()
                            end
                            v_u_729()
                            if v_u_30.isOpen() then
                                v_u_30.close()
                            end
                            local v973 = v_u_722
                            table.clear(v973)
                        end
                        task.wait(v_u_40:GetAttribute("FirstKit") == true and 0.05 or 0.25)
                        continue
                    end)
                end
                local v974 = {
                    ["level"] = 0,
                    ["title"] = "CLUB TIER!",
                    ["rewards"] = nil,
                    ["rewards"] = {
                        {
                            ["coins"] = v941
                        }
                    }
                }
                local v975 = v_u_722
                table.insert(v975, v974)
                if not v_u_723 then
                    v_u_723 = true
                    task.spawn(function()
                        -- upvalues: (ref) v_u_722, (ref) v_u_13, (ref) v_u_205, (ref) v_u_21, (ref) v_u_40, (ref) v_u_724, (ref) v_u_762, (ref) v_u_911, (ref) v_u_930, (ref) v_u_30, (ref) v_u_816, (ref) v_u_27, (ref) v_u_729, (ref) v_u_29, (ref) v_u_676, (ref) v_u_723
                        while true do
                            if #v_u_722 <= 0 then
                                v_u_723 = false
                                return
                            end
                            if v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy()) then
                                break
                            end
                            local v976 = task.wait
                            local v977
                            if v_u_40:GetAttribute("FirstKit") == true then
                                v977 = v_u_724.KitAfter
                            else
                                v977 = v_u_724.After
                            end
                            v976(v977)
                            if v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy()) then
                                continue
                            end
                            local function v983()
                                -- upvalues: (ref) v_u_762, (ref) v_u_911, (ref) v_u_930, (ref) v_u_13, (ref) v_u_205, (ref) v_u_21, (ref) v_u_724, (ref) v_u_30
                                local v978, v979, v980, v981 = v_u_762()
                                if #v978 > 0 then
                                    v_u_911(v978, v979)
                                elseif v979 > 0 and v980 > 0 then
                                    v_u_930(v980, v979)
                                end
                                if v981 then
                                    local v982 = os.clock() + 10
                                    while (v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy())) and (v_u_13.myKey == nil and os.clock() < v982) do
                                        task.wait(0.1)
                                    end
                                    if #v978 > 0 and v_u_13.myKey == nil then
                                        task.wait(v_u_724.ClimbAfter)
                                    end
                                    if v_u_13.myKey == nil and (v_u_13.myKey == nil and not v_u_205.open and not (v_u_13.menuOpen or v_u_21.busy())) then
                                        v_u_30.playClimb(v981.from, v981.to, v981.best)
                                    end
                                end
                            end
                            local v984, v985 = pcall(v983)
                            if v984 then
                                break
                            end
                            warn((("[Locker] the level-up reveal stopped: %*"):format(v985)))
                            local v986 = v_u_816
                            if v986 then
                                v_u_816 = nil
                                v_u_27.cardAt("reveal", nil)
                                if v986.conn then
                                    v986.conn:Disconnect()
                                    v986.conn = nil
                                end
                                local v987 = v986.stage
                                v986.stage = nil
                                if v987 then
                                    local v988 = v987.destroy
                                    pcall(v988, v987)
                                end
                                v_u_729()
                                v_u_29.dim(false)
                                v_u_29.keeper(true)
                                v_u_676()
                            end
                            v_u_729()
                            if v_u_30.isOpen() then
                                v_u_30.close()
                            end
                            local v989 = v_u_722
                            table.clear(v989)
                        end
                        task.wait(v_u_40:GetAttribute("FirstKit") == true and 0.05 or 0.25)
                        continue
                    end)
                end
                local v990 = {
                    ["level"] = 0,
                    ["title"] = "PRO TIER!",
                    ["rewards"] = nil,
                    ["rewards"] = {
                        {
                            ["coins"] = v941
                        }
                    }
                }
                local v991 = v_u_722
                table.insert(v991, v990)
                if not v_u_723 then
                    v_u_723 = true
                    task.spawn(function()
                        -- upvalues: (ref) v_u_722, (ref) v_u_13, (ref) v_u_205, (ref) v_u_21, (ref) v_u_40, (ref) v_u_724, (ref) v_u_762, (ref) v_u_911, (ref) v_u_930, (ref) v_u_30, (ref) v_u_816, (ref) v_u_27, (ref) v_u_729, (ref) v_u_29, (ref) v_u_676, (ref) v_u_723
                        while true do
                            if #v_u_722 <= 0 then
                                v_u_723 = false
                                return
                            end
                            if v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy()) then
                                break
                            end
                            local v992 = task.wait
                            local v993
                            if v_u_40:GetAttribute("FirstKit") == true then
                                v993 = v_u_724.KitAfter
                            else
                                v993 = v_u_724.After
                            end
                            v992(v993)
                            if v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy()) then
                                continue
                            end
                            local function v999()
                                -- upvalues: (ref) v_u_762, (ref) v_u_911, (ref) v_u_930, (ref) v_u_13, (ref) v_u_205, (ref) v_u_21, (ref) v_u_724, (ref) v_u_30
                                local v994, v995, v996, v997 = v_u_762()
                                if #v994 > 0 then
                                    v_u_911(v994, v995)
                                elseif v995 > 0 and v996 > 0 then
                                    v_u_930(v996, v995)
                                end
                                if v997 then
                                    local v998 = os.clock() + 10
                                    while (v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy())) and (v_u_13.myKey == nil and os.clock() < v998) do
                                        task.wait(0.1)
                                    end
                                    if #v994 > 0 and v_u_13.myKey == nil then
                                        task.wait(v_u_724.ClimbAfter)
                                    end
                                    if v_u_13.myKey == nil and (v_u_13.myKey == nil and not v_u_205.open and not (v_u_13.menuOpen or v_u_21.busy())) then
                                        v_u_30.playClimb(v997.from, v997.to, v997.best)
                                    end
                                end
                            end
                            local v1000, v1001 = pcall(v999)
                            if v1000 then
                                break
                            end
                            warn((("[Locker] the level-up reveal stopped: %*"):format(v1001)))
                            local v1002 = v_u_816
                            if v1002 then
                                v_u_816 = nil
                                v_u_27.cardAt("reveal", nil)
                                if v1002.conn then
                                    v1002.conn:Disconnect()
                                    v1002.conn = nil
                                end
                                local v1003 = v1002.stage
                                v1002.stage = nil
                                if v1003 then
                                    local v1004 = v1003.destroy
                                    pcall(v1004, v1003)
                                end
                                v_u_729()
                                v_u_29.dim(false)
                                v_u_29.keeper(true)
                                v_u_676()
                            end
                            v_u_729()
                            if v_u_30.isOpen() then
                                v_u_30.close()
                            end
                            local v1005 = v_u_722
                            table.clear(v1005)
                        end
                        task.wait(v_u_40:GetAttribute("FirstKit") == true and 0.05 or 0.25)
                        continue
                    end)
                end
            else
                local v1006 = {
                    ["level"] = 2,
                    ["rewards"] = nil,
                    ["rewards"] = v_u_939(2)
                }
                local v1007 = v_u_722
                table.insert(v1007, v1006)
                if not v_u_723 then
                    v_u_723 = true
                    task.spawn(function()
                        -- upvalues: (ref) v_u_722, (ref) v_u_13, (ref) v_u_205, (ref) v_u_21, (ref) v_u_40, (ref) v_u_724, (ref) v_u_762, (ref) v_u_911, (ref) v_u_930, (ref) v_u_30, (ref) v_u_816, (ref) v_u_27, (ref) v_u_729, (ref) v_u_29, (ref) v_u_676, (ref) v_u_723
                        while true do
                            if #v_u_722 <= 0 then
                                v_u_723 = false
                                return
                            end
                            if v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy()) then
                                break
                            end
                            local v1008 = task.wait
                            local v1009
                            if v_u_40:GetAttribute("FirstKit") == true then
                                v1009 = v_u_724.KitAfter
                            else
                                v1009 = v_u_724.After
                            end
                            v1008(v1009)
                            if v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy()) then
                                continue
                            end
                            local function v1015()
                                -- upvalues: (ref) v_u_762, (ref) v_u_911, (ref) v_u_930, (ref) v_u_13, (ref) v_u_205, (ref) v_u_21, (ref) v_u_724, (ref) v_u_30
                                local v1010, v1011, v1012, v1013 = v_u_762()
                                if #v1010 > 0 then
                                    v_u_911(v1010, v1011)
                                elseif v1011 > 0 and v1012 > 0 then
                                    v_u_930(v1012, v1011)
                                end
                                if v1013 then
                                    local v1014 = os.clock() + 10
                                    while (v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy())) and (v_u_13.myKey == nil and os.clock() < v1014) do
                                        task.wait(0.1)
                                    end
                                    if #v1010 > 0 and v_u_13.myKey == nil then
                                        task.wait(v_u_724.ClimbAfter)
                                    end
                                    if v_u_13.myKey == nil and (v_u_13.myKey == nil and not v_u_205.open and not (v_u_13.menuOpen or v_u_21.busy())) then
                                        v_u_30.playClimb(v1013.from, v1013.to, v1013.best)
                                    end
                                end
                            end
                            local v1016, v1017 = pcall(v1015)
                            if v1016 then
                                break
                            end
                            warn((("[Locker] the level-up reveal stopped: %*"):format(v1017)))
                            local v1018 = v_u_816
                            if v1018 then
                                v_u_816 = nil
                                v_u_27.cardAt("reveal", nil)
                                if v1018.conn then
                                    v1018.conn:Disconnect()
                                    v1018.conn = nil
                                end
                                local v1019 = v1018.stage
                                v1018.stage = nil
                                if v1019 then
                                    local v1020 = v1019.destroy
                                    pcall(v1020, v1019)
                                end
                                v_u_729()
                                v_u_29.dim(false)
                                v_u_29.keeper(true)
                                v_u_676()
                            end
                            v_u_729()
                            if v_u_30.isOpen() then
                                v_u_30.close()
                            end
                            local v1021 = v_u_722
                            table.clear(v1021)
                        end
                        task.wait(v_u_40:GetAttribute("FirstKit") == true and 0.05 or 0.25)
                        continue
                    end)
                end
                local v1022 = {
                    ["level"] = 0,
                    ["title"] = "PRO TIER!",
                    ["rewards"] = nil,
                    ["rewards"] = {
                        {
                            ["coins"] = v941
                        }
                    }
                }
                local v1023 = v_u_722
                table.insert(v1023, v1022)
                if not v_u_723 then
                    v_u_723 = true
                    task.spawn(function()
                        -- upvalues: (ref) v_u_722, (ref) v_u_13, (ref) v_u_205, (ref) v_u_21, (ref) v_u_40, (ref) v_u_724, (ref) v_u_762, (ref) v_u_911, (ref) v_u_930, (ref) v_u_30, (ref) v_u_816, (ref) v_u_27, (ref) v_u_729, (ref) v_u_29, (ref) v_u_676, (ref) v_u_723
                        while true do
                            if #v_u_722 <= 0 then
                                v_u_723 = false
                                return
                            end
                            if v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy()) then
                                break
                            end
                            local v1024 = task.wait
                            local v1025
                            if v_u_40:GetAttribute("FirstKit") == true then
                                v1025 = v_u_724.KitAfter
                            else
                                v1025 = v_u_724.After
                            end
                            v1024(v1025)
                            if v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy()) then
                                continue
                            end
                            local function v1031()
                                -- upvalues: (ref) v_u_762, (ref) v_u_911, (ref) v_u_930, (ref) v_u_13, (ref) v_u_205, (ref) v_u_21, (ref) v_u_724, (ref) v_u_30
                                local v1026, v1027, v1028, v1029 = v_u_762()
                                if #v1026 > 0 then
                                    v_u_911(v1026, v1027)
                                elseif v1027 > 0 and v1028 > 0 then
                                    v_u_930(v1028, v1027)
                                end
                                if v1029 then
                                    local v1030 = os.clock() + 10
                                    while (v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy())) and (v_u_13.myKey == nil and os.clock() < v1030) do
                                        task.wait(0.1)
                                    end
                                    if #v1026 > 0 and v_u_13.myKey == nil then
                                        task.wait(v_u_724.ClimbAfter)
                                    end
                                    if v_u_13.myKey == nil and (v_u_13.myKey == nil and not v_u_205.open and not (v_u_13.menuOpen or v_u_21.busy())) then
                                        v_u_30.playClimb(v1029.from, v1029.to, v1029.best)
                                    end
                                end
                            end
                            local v1032, v1033 = pcall(v1031)
                            if v1032 then
                                break
                            end
                            warn((("[Locker] the level-up reveal stopped: %*"):format(v1033)))
                            local v1034 = v_u_816
                            if v1034 then
                                v_u_816 = nil
                                v_u_27.cardAt("reveal", nil)
                                if v1034.conn then
                                    v1034.conn:Disconnect()
                                    v1034.conn = nil
                                end
                                local v1035 = v1034.stage
                                v1034.stage = nil
                                if v1035 then
                                    local v1036 = v1035.destroy
                                    pcall(v1036, v1035)
                                end
                                v_u_729()
                                v_u_29.dim(false)
                                v_u_29.keeper(true)
                                v_u_676()
                            end
                            v_u_729()
                            if v_u_30.isOpen() then
                                v_u_30.close()
                            end
                            local v1037 = v_u_722
                            table.clear(v1037)
                        end
                        task.wait(v_u_40:GetAttribute("FirstKit") == true and 0.05 or 0.25)
                        continue
                    end)
                end
            end
        end
        v_u_725.InputBegan:Connect(function(p1039, p1040)
            -- upvalues: (copy) v_u_1038, (ref) v_u_725
            if not p1040 and p1039.KeyCode == Enum.KeyCode.L then
                v_u_1038(v_u_725:IsKeyDown(Enum.KeyCode.LeftShift))
            end
        end)
        v_u_18.add("PREVIEWS", "LEVEL-UP + TIER", function()
            -- upvalues: (ref) v_u_18, (copy) v_u_1038
            v_u_18.close()
            v_u_1038(false)
            return nil
        end)
        v_u_18.add("PREVIEWS", "LEVELS 2-5 + TIERS", function()
            -- upvalues: (ref) v_u_18, (copy) v_u_1038
            v_u_18.close()
            v_u_1038(true)
            return nil
        end)
    end
end
local function v_u_1047() -- name: firstBuyKeys
    -- upvalues: (copy) v_u_2, (copy) v_u_8, (copy) v_u_725, (copy) v_u_63, (copy) v_u_235
    if v_u_2:IsStudio() then
        local v_u_1042 = v_u_8.Shop.Limited.Made
        local v_u_1043 = { 0, v_u_1042 - 3, v_u_1042 }
        local v_u_1044 = 0
        v_u_725.InputBegan:Connect(function(p1045, p1046)
            -- upvalues: (ref) v_u_725, (ref) v_u_63, (ref) v_u_235, (ref) v_u_1044, (copy) v_u_1043, (copy) v_u_1042
            if p1046 or p1045.KeyCode ~= Enum.KeyCode.N then
                return
            elseif v_u_725:IsKeyDown(Enum.KeyCode.LeftShift) then
                task.spawn(v_u_63, "devFirstBuy", {
                    ["what"] = "reset"
                })
                v_u_235("Ladder and limited reset")
            else
                v_u_1044 = v_u_1044 % #v_u_1043 + 1
                task.spawn(v_u_63, "devFirstBuy", {
                    ["what"] = "stock",
                    ["sold"] = nil,
                    ["sold"] = v_u_1043[v_u_1044]
                })
                v_u_235((("Limited: %* left"):format(v_u_1042 - v_u_1043[v_u_1044])))
            end
        end)
    end
end
local function v_u_1121(p1048) -- name: buildScreen
    -- upvalues: (copy) v_u_17, (ref) v_u_213, (ref) v_u_214, (copy) v_u_205, (copy) v_u_296, (ref) v_u_228, (ref) v_u_229, (copy) v_u_221, (copy) v_u_3, (ref) v_u_223, (ref) v_u_224, (copy) v_u_19, (copy) v_u_21, (copy) v_u_26, (copy) v_u_39, (ref) v_u_318, (copy) v_u_28, (ref) v_u_218, (copy) v_u_231, (copy) v_u_721, (copy) v_u_34, (ref) v_u_407, (copy) v_u_408, (copy) v_u_37, (copy) v_u_222, (copy) v_u_8, (ref) v_u_220, (ref) v_u_215, (ref) v_u_216, (ref) v_u_219, (ref) v_u_64, (copy) v_u_171, (ref) v_u_225, (ref) v_u_226, (ref) v_u_227, (copy) v_u_466, (copy) v_u_212, (copy) v_u_190, (copy) v_u_204, (copy) v_u_57, (copy) v_u_48, (copy) v_u_51, (copy) v_u_40, (copy) v_u_310, (copy) v_u_481, (copy) v_u_715, (copy) v_u_718, (copy) v_u_314, (copy) v_u_235, (copy) v_u_63, (copy) v_u_13, (ref) v_u_723, (copy) v_u_30, (copy) v_u_25, (copy) v_u_22, (copy) v_u_31, (copy) v_u_29, (copy) v_u_53, (ref) v_u_89, (ref) v_u_88, (ref) v_u_87
    local v1049, v1050, v_u_1051 = v_u_17.screen("Locker", 20, "none", p1048)
    v_u_213 = v1049
    v_u_214 = v1050
    v_u_213.Enabled = false
    v_u_214:GetPropertyChangedSignal("Size"):Connect(function()
        -- upvalues: (ref) v_u_205, (ref) v_u_296, (ref) v_u_228
        if v_u_205.open and not v_u_205.revealing then
            v_u_296()
            v_u_228()
        end
    end)
    local v_u_1052 = v_u_205.GS.panel(v_u_214, 228, 44, UDim2.new(0.5, -242, 0, 8), nil, 16).Parent
    v_u_1052.ZIndex = 4
    for v1053, v1054 in {
        { "locker", "Locker" },
        { "shop", "Shop" }
    } do
        local v_u_1055 = v1054[1]
        local v1056 = v1054[2]
        local v1057 = v_u_214
        local v1058 = UDim2.new(0.5, -238 + (v1053 - 1) * 112, 0, 12)
        local function v1059()
            -- upvalues: (ref) v_u_229, (copy) v_u_1055
            v_u_229(v_u_1055)
        end
        local v1060 = v_u_205.GS.wireButton(v1057, 108, 36, v1058, nil, v1059)
        v1060.hit.ZIndex = 5
        v_u_205.GS.litLayer(v1060.face, 12)
        v_u_221[v_u_1055] = {
            ["b"] = v1060,
            ["word"] = v_u_205.GS.words(v1060.face, v1056, 21)
        }
    end
    local function v1067() -- name: placeTabs
        -- upvalues: (ref) v_u_17, (ref) v_u_214, (copy) v_u_1051, (copy) v_u_1052, (ref) v_u_221
        local v1061, v1062 = v_u_17.topbar(v_u_214, v_u_1051())
        local v1063 = v1061 < v1062
        local v1064 = v_u_214.Size.X.Offset
        local v1065
        if v1063 then
            local v1066 = v1061 + 8 - (v1064 / 2 + 184 - 426)
            v1065 = math.max(0, v1066)
        else
            v1065 = 0
        end
        v_u_1052.Position = UDim2.new(0.5, v1065 + -242, 0, 8)
        v_u_221.locker.b.hit.Position = UDim2.new(0.5, v1065 + -238, 0, 12)
        v_u_221.shop.b.hit.Position = UDim2.new(0.5, v1065 + -126, 0, 12)
    end
    v_u_214:GetPropertyChangedSignal("Size"):Connect(v1067)
    v_u_214:GetPropertyChangedSignal("AbsolutePosition"):Connect(v1067)
    v_u_3:GetPropertyChangedSignal("TopbarInset"):Connect(v1067)
    v1067()
    local v1068 = v_u_205.GS.panel(v_u_214, 170, 40, UDim2.new(1, -124, 0, 10), Vector2.new(1, 0), 14)
    v1068.Parent.ZIndex = 4
    v_u_223 = v_u_205.GS.words(v1068, "0", 21, {
        ["font"] = nil,
        ["left"] = true,
        ["font"] = v_u_17.BODY
    })
    v_u_223.Size = UDim2.fromOffset(88, 21)
    v_u_223.Position = UDim2.fromOffset(40, 10)
    v_u_224 = v_u_19.coin(v1068, 24, false)
    v_u_224.Position = UDim2.fromOffset(22, 20)
    v_u_224.ZIndex = 2
    local v1069 = UDim2.new(1, -4, 0.5, 0)
    local v1070 = Vector2.new(1, 0.5)
    local function v1071()
        -- upvalues: (ref) v_u_21, (ref) v_u_26, (ref) v_u_205, (ref) v_u_228, (ref) v_u_229
        if v_u_21.busy() then
            return
        else
            v_u_26.coins("Shop")
            if v_u_205.tab == "shop" and v_u_205.trying == nil then
                v_u_228()
            else
                v_u_229("shop")
            end
        end
    end
    local v1072 = v_u_205.GS.wireButton(v1068, 32, 32, v1069, v1070, v1071)
    v1072.hit.ZIndex = 3
    v_u_205.GS.skin(v1072.face, "glass", 10)
    v_u_205.GS.words(v1072.face, "+", 24, {
        ["font"] = v_u_17.BODY
    })
    local v1073 = v_u_214
    local v1074 = UDim2.new(1, -71, 0, 8)
    local v1075 = Vector2.new(1, 0)
    local function v1076()
        -- upvalues: (ref) v_u_39
        v_u_39.close()
    end
    local v1077 = v_u_205.GS.wireButton(v1073, 44, 44, v1074, v1075, v1076)
    v_u_205.GS.role(v1077, "soft")
    v1077.hit.ZIndex = 4
    v_u_318 = v1077.hit
    v_u_17.shortcut(v1077, Enum.KeyCode.ButtonB, function()
        -- upvalues: (ref) v_u_28, (ref) v_u_205, (ref) v_u_228, (ref) v_u_39
        if v_u_28.isOpen() then
            v_u_28.close()
            return
        elseif v_u_205.modal == nil then
            v_u_39.close()
        else
            v_u_205.modal = nil
            v_u_228()
        end
    end, UDim2.fromOffset(2, 2), 22)
    v_u_218 = v_u_17.box(v_u_214, UDim2.fromOffset(420, v_u_17.H - 62 - 13), UDim2.new(1, -62, 0, 62), Vector2.new(1, 0))
    v_u_17.glassSkin(v_u_218, "glass", 18)
    v_u_218.ZIndex = 2
    v_u_218.Active = true
    v_u_205.GS.skin(v1077.face, "glass", 22)
    local v1078 = v_u_19.close(v1077.face, 40)
    v1078.Position = UDim2.fromScale(0.5, 0.5)
    v1078.BackgroundTransparency = 1
    v1078.ZIndex = 2
    for _, v1079 in v1078:GetDescendants() do
        if not v1079:IsA("UIStroke") then
            continue
        end
        v1079:Destroy()
    end
    for _, v1080 in v1078:GetChildren() do
        if not v1080:IsA("Frame") then
            continue
        end
        v1080.BackgroundColor3 = Color3.new(1, 1, 1)
        v1080.ZIndex = 3
    end
    for _, v1081 in {
        { "glove", "Gloves" },
        { "goal", "Goals" },
        { "dance", "Dances" },
        { "title", "Titles" },
        { "power", "Powers" }
    } do
        local v_u_1082 = v1081[1]
        local v1083 = v1081[2]
        if v_u_1082 == "power" then
            continue
        end
        local v1084 = -473 + (v_u_231[v_u_1082] - 1) * 81
        local v1085 = v_u_214
        local v1086 = UDim2.new(1, v1084, 0, 74)
        local function v1087()
            -- upvalues: (ref) v_u_721, (copy) v_u_1082
            v_u_721(v_u_1082)
        end
        local v1088 = v_u_205.GS.wireButton(v1085, 75, 44, v1086, nil, v1087)
        v1088.hit.ZIndex = 3
        v_u_205.GS.skin(v1088.face, "glass")
        v_u_205.GS.litLayer(v1088.face)
        if v_u_1082 == "title" then
            local v1089 = v1088.face
            local v1090 = UDim2.new(1, -6, 0, 4)
            local v1091 = v_u_17.disc(v1089, 18, v_u_34.volt, 2.5, v_u_34.ink)
            v1091.Position = v1090
            v1091.ZIndex = 8
            v1091.Visible = v_u_407
            local v1092 = v_u_408
            table.insert(v1092, v1091)
        end
        v_u_222[v_u_1082] = {
            ["b"] = v1088,
            ["word"] = v_u_205.GS.words(v1088.face, v1083, v_u_37)
        }
    end
    for v1093, v_u_1094 in { "goal", "blast" } do
        local v1095 = v_u_214
        local v1096 = v_u_205.SWITCH_H - 6
        local v1097 = UDim2.new(1, -471 + (v1093 - 1) * 140, 0, 128)
        local function v1098()
            -- upvalues: (ref) v_u_721, (copy) v_u_1094
            v_u_721(v_u_1094)
        end
        local v1099 = v_u_205.GS.wireButton(v1095, 132, v1096, v1097, nil, v1098)
        v1099.hit.ZIndex = 3
        v1099.hit.Visible = false
        v_u_205.GS.skin(v1099.face, "glass")
        v_u_205.GS.litLayer(v1099.face)
        local v1100 = v_u_8.Shop.Blast.Word
        local v1101 = {
            ["b"] = v1099,
            ["word"] = v_u_205.GS.words(v1099.face, v_u_1094 == "goal" and "Goals" or v1100:sub(1, 1) .. v1100:sub(2):lower(), 20)
        }
        v_u_205.switch[v_u_1094] = v1101
    end
    v_u_220 = v_u_17.box(v_u_214, UDim2.fromOffset(240, 200), UDim2.new(1, -68, 0.5, -108.5), Vector2.new(1, 0))
    v_u_220.ZIndex = 3
    v_u_215 = Instance.new("ScrollingFrame")
    v_u_215.BackgroundTransparency = 1
    v_u_215.BorderSizePixel = 0
    v_u_215.Position = UDim2.new(1, -471, 0, 128)
    v_u_215.Size = UDim2.fromOffset(398, v_u_17.H - 62 - 66 - 20)
    v_u_215.ScrollingDirection = Enum.ScrollingDirection.Y
    v_u_215.ScrollBarThickness = 4
    v_u_215.ScrollBarImageColor3 = v_u_34.frame
    v_u_215.CanvasSize = UDim2.new()
    v_u_215.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
    v_u_215.ZIndex = 3
    v_u_215.Parent = v_u_214
    v_u_216 = Instance.new("UIGridLayout")
    v_u_216.CellSize = UDim2.fromOffset(88, 88)
    v_u_216.CellPadding = UDim2.fromOffset(8, 8)
    v_u_216.SortOrder = Enum.SortOrder.LayoutOrder
    v_u_216.Parent = v_u_215
    local v1102 = Instance.new("UIPadding")
    v1102.PaddingLeft = UDim.new(0, 3)
    v1102.PaddingTop = UDim.new(0, 3)
    v1102.Parent = v_u_215
    local v1103 = v_u_214
    local v1104 = UDim2.new(0, 62, 0.5, -24)
    local function v1105()
        -- upvalues: (ref) v_u_205, (ref) v_u_64, (ref) v_u_171, (ref) v_u_296, (ref) v_u_228
        v_u_205.trying = nil
        v_u_205.sel = nil
        v_u_64 = {}
        v_u_171()
        v_u_296()
        v_u_228()
    end
    v_u_219 = v_u_205.GS.wireButton(v1103, 146, 48, v1104, nil, v1105)
    v_u_205.GS.role(v_u_219, "soft")
    v_u_219.hit.ZIndex = 3
    v_u_205.GS.skin(v_u_219.face, "glass")
    local v1106 = v_u_17.backArrow(v_u_219.face, 26, Color3.new(1, 1, 1))
    v1106.Position = UDim2.new(0, 28, 0.5, 0)
    v1106.ZIndex = 2
    local v1107 = v_u_205.GS.words(v_u_219.face, "Back", 21, {
        ["left"] = true
    })
    v1107.Position = UDim2.new(0, 50, 0.5, -10)
    v1107.Size = UDim2.fromOffset(90, 21)
    v_u_219.hit.Visible = false
    v_u_205.noteChip = v_u_17.chip(v_u_214, 34, UDim2.new(0.5, 0, 0, 62), Vector2.new(0.5, 0), v_u_37 + 3, {
        ["font"] = v_u_17.BODY
    }, 14)
    v_u_205.noteChip.holder.Visible = false
    v_u_205.noteChip.holder.ZIndex = 8
    v_u_225 = v_u_205.noteChip.text
    v_u_226 = Instance.new("UIScale")
    v_u_226.Parent = v_u_205.noteChip.holder
    v_u_227 = v_u_17.box(v_u_214, UDim2.fromScale(1, 1), UDim2.new())
    v_u_227.ZIndex = 20
    v_u_227.Visible = false
    v_u_466.offer.onChange(function()
        -- upvalues: (ref) v_u_205, (ref) v_u_228
        if v_u_205.open then
            v_u_228()
        end
    end)
    v_u_26.init({
        ["root"] = v_u_214,
        ["rectButton"] = v_u_212,
        ["pill"] = v_u_190,
        ["iconWords"] = v_u_204,
        ["fmt"] = v_u_57,
        ["owns"] = v_u_48,
        ["equipped"] = v_u_51,
        ["starterBought"] = function() -- name: starterBought
            -- upvalues: (ref) v_u_40
            return v_u_40:GetAttribute("StarterBought") == true
        end,
        ["packsAllowed"] = v_u_21.allowed,
        ["freePack"] = v_u_21.freeDue,
        ["robux"] = v_u_310,
        ["plainTopUp"] = function() -- name: plainTopUp
            -- upvalues: (ref) v_u_466
            v_u_466.topUpFor = nil
        end,
        ["buyCoins"] = v_u_481,
        ["tryOn"] = v_u_715,
        ["wear"] = v_u_718,
        ["gift"] = v_u_28.open,
        ["canGift"] = v_u_28.can,
        ["changed"] = function() -- name: changed
            -- upvalues: (ref) v_u_228
            v_u_228()
        end,
        ["buyLimited"] = v_u_314
    })
    local v1109 = {
        ["root"] = v_u_214,
        ["rectButton"] = v_u_212,
        ["pill"] = v_u_190,
        ["iconWords"] = v_u_204,
        ["say"] = v_u_235,
        ["ask"] = v_u_63,
        ["blocked"] = function() -- name: blocked
            -- upvalues: (ref) v_u_13, (ref) v_u_205, (ref) v_u_21, (ref) v_u_723, (ref) v_u_30, (ref) v_u_25, (ref) v_u_22, (ref) v_u_31
            return v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy()) or v_u_723 or (v_u_30.isOpen() or v_u_25.busy() or (v_u_22.up() or v_u_31.showing()))
        end,
        ["equip"] = function(p1108) -- name: equip
            -- upvalues: (ref) v_u_63
            v_u_63("equip", {
                ["id"] = p1108
            })
        end
    }
    v_u_28.init(v1109)
    local v1114 = {
        ["coinIcon"] = function() -- name: coinIcon
            -- upvalues: (ref) v_u_205, (ref) v_u_224
            if v_u_205.open then
                return v_u_224
            else
                return nil
            end
        end,
        ["coinWord"] = function() -- name: coinWord
            -- upvalues: (ref) v_u_205, (ref) v_u_223
            if v_u_205.open then
                return v_u_223
            else
                return nil
            end
        end,
        ["roomGoal"] = function() -- name: roomGoal
            -- upvalues: (ref) v_u_205, (ref) v_u_29
            if v_u_205.open then
                local v1110
                if v_u_205.tab == "shop" and v_u_205.trying == nil then
                    v1110 = not v_u_205.revealing
                else
                    v1110 = false
                end
                if not v1110 then
                    local v1111 = v_u_29.get
                    local v1112, v1113 = pcall(v1111)
                    if v1112 and v1113 then
                        if v1113.big.Parent then
                            return v1113.big
                        else
                            return v1113.goal
                        end
                    else
                        return nil
                    end
                end
            end
            return nil
        end,
        ["fmt"] = v_u_57
    }
    v_u_25.init(v1114)
    local v1120 = {
        ["joy"] = function(p1115, p1116) -- name: joy
            -- upvalues: (ref) v_u_25
            if p1115 == "land" then
                v_u_25.packLanded()
            else
                v_u_25.packResult(p1116 or "Common")
            end
        end,
        ["root"] = v_u_214,
        ["rectButton"] = v_u_212,
        ["pill"] = v_u_190,
        ["iconWords"] = v_u_204,
        ["ask"] = v_u_63,
        ["say"] = v_u_235,
        ["fmt"] = v_u_57,
        ["coins"] = v_u_53,
        ["tryOn"] = function(p1117, p1118) -- name: tryOn
            -- upvalues: (ref) v_u_205, (ref) v_u_64, (ref) v_u_171, (ref) v_u_296
            v_u_205.kind = p1117 or "goal"
            v_u_64 = p1117 and p1118 and {
                [p1117] = p1118
            } or {}
            v_u_171()
            v_u_296()
        end,
        ["revealing"] = function(p1119) -- name: revealing
            -- upvalues: (ref) v_u_205, (ref) v_u_26, (ref) v_u_89, (ref) v_u_29, (ref) v_u_88, (ref) v_u_87, (ref) v_u_296, (ref) v_u_228
            v_u_205.revealing = p1119
            if p1119 then
                v_u_205.kind = "goal"
                v_u_205.tab = "shop"
                v_u_205.trying = nil
                v_u_205.sel = nil
                v_u_205.modal = nil
                v_u_26.select("packs")
                v_u_89 = false
                v_u_29.hideKeeper("gloves", false)
                if v_u_88 then
                    v_u_88:Disconnect()
                    v_u_88 = nil
                end
                if v_u_87 then
                    v_u_87:Destroy()
                    v_u_87 = nil
                end
            end
            v_u_296()
            v_u_228()
        end
    }
    v_u_21.init(v1120)
end
local function v_u_1142(p1122) -- name: buildHubButtons
    -- upvalues: (copy) v_u_17, (ref) v_u_644, (copy) v_u_16, (copy) v_u_39, (copy) v_u_19, (copy) v_u_34, (ref) v_u_407, (copy) v_u_408, (ref) v_u_317, (copy) v_u_466, (copy) v_u_9, (copy) v_u_26, (copy) v_u_31
    local v1123, v1124 = v_u_17.screen("ShopButtons", 3, "safe", p1122)
    v_u_644 = v1123
    local v1125 = v_u_17.G.slot
    for v1126, v1127 in {
        { "shop", "Shop" },
        { "locker", "Locker" }
    } do
        local v_u_1128 = v1127[1]
        local v1129 = v1127[2]
        local v1130 = v_u_17.hubDisc(v1124, v1126, v1129, function()
            -- upvalues: (ref) v_u_16, (ref) v_u_39, (copy) v_u_1128
            v_u_16.play("tap")
            v_u_39.open(v_u_1128)
        end)
        local v1131 = v1130.button
        local v1132 = v1130.disc
        local v1133
        if v_u_1128 == "shop" then
            v1133 = v_u_19.bag(v1132, 34)
        else
            v1133 = v_u_19.kindIcon(v1132, "glove", 40)
        end
        v1133.Position = UDim2.fromScale(0.5, 0.5)
        v1133.ZIndex = 2
        if v_u_1128 == "locker" then
            local v1134 = v1131.face
            local v1135 = UDim2.new(0.5, 22, 0, 4)
            local v1136 = v_u_17.disc(v1134, 18, v_u_34.volt, 2.5, v_u_34.ink)
            v1136.Position = v1135
            v1136.ZIndex = 8
            v1136.Visible = v_u_407
            local v1137 = v_u_408
            table.insert(v1137, v1136)
            v_u_317 = v1132
        else
            local v1138 = UDim2.fromOffset(v1125.w / 2 - v1125.d / 2 - 8, v1125.d / 2)
            v_u_466.call.card(v1131.face, v1138, Vector2.new(1, 0.5), function(p1139)
                -- upvalues: (ref) v_u_16, (ref) v_u_9, (ref) v_u_26, (ref) v_u_39, (ref) v_u_466
                v_u_16.play("tap")
                if p1139 == v_u_9.GIFT then
                    v_u_26.featuredEnd()
                    v_u_39.open("shop")
                    return
                elseif p1139 == v_u_9.WINTER then
                    v_u_466.winter.open()
                else
                    local v1140 = v_u_39.open
                    local v1141 = v_u_9.pack(p1139) and "packs" or "shop"
                    if v_u_9.pack(p1139) then
                        p1139 = nil
                    end
                    v1140(v1141, p1139)
                end
            end)
            v_u_466.offer.chip(v1131.face, v1138, Vector2.new(1, 0.5))
            v_u_466.call.hand(v1131.face, Vector2.new(v1125.w / 2, v1125.d / 2))
        end
    end
    v_u_31.clubChip(v1124, UDim2.new(1, -(v1125.right + v1125.w / 2 + v1125.d / 2 + 8 + v_u_31.CHIP_W / 2), 0, v1125.top + (v1125.d - v_u_31.CHIP_H) / 2), function()
        -- upvalues: (ref) v_u_466
        return v_u_466.offer.status() == "live" and true or v_u_466.call.showing()
    end)
end
local function v_u_1145() -- name: refreshHubButtons
    -- upvalues: (ref) v_u_644, (copy) v_u_40, (copy) v_u_13, (copy) v_u_205
    local v1143 = v_u_644
    local v1144 = v_u_40:GetAttribute("ProgressLoaded") == true and v_u_13.myKey == nil and not v_u_205.open
    if v1144 then
        v1144 = not v_u_13.menuOpen
    end
    v1143.Enabled = v1144
end
local function v_u_1160() -- name: glovesDrag
    -- upvalues: (ref) v_u_213, (ref) v_u_89, (ref) v_u_87, (copy) v_u_205, (copy) v_u_725, (ref) v_u_90, (copy) v_u_8
    local v_u_1146 = nil
    local v_u_1147 = 0
    v_u_725.InputBegan:Connect(function(p1148, p1149)
        -- upvalues: (ref) v_u_1146, (ref) v_u_213, (ref) v_u_89, (ref) v_u_87, (ref) v_u_205, (ref) v_u_1147
        local v1150 = p1148.UserInputType
        if not (p1149 or v_u_1146) then
            local v1151 = v_u_213.Enabled and v_u_89
            if v1151 then
                if v_u_87 == nil then
                    v1151 = false
                else
                    local v1152
                    if v_u_205.tab == "shop" and v_u_205.trying == nil then
                        v1152 = not v_u_205.revealing
                    else
                        v1152 = false
                    end
                    v1151 = not (v1152 or v_u_205.revealing)
                    if v1151 then
                        v1151 = v_u_205.modal == nil
                    end
                end
            end
            if v1151 and (v1150 == Enum.UserInputType.MouseButton1 or v1150 == Enum.UserInputType.Touch) then
                v_u_1146 = p1148
                v_u_1147 = p1148.Position.X
                return
            end
        end
    end)
    v_u_725.InputChanged:Connect(function(p1153)
        -- upvalues: (ref) v_u_1146, (ref) v_u_1147, (ref) v_u_213, (ref) v_u_89, (ref) v_u_87, (ref) v_u_205, (ref) v_u_90, (ref) v_u_8
        if v_u_1146 then
            local v1154
            if v_u_1146.UserInputType == Enum.UserInputType.Touch then
                if p1153 ~= v_u_1146 then
                    return
                end
                v1154 = p1153.Position.X - v_u_1147
                v_u_1147 = p1153.Position.X
            else
                if p1153.UserInputType ~= Enum.UserInputType.MouseMovement then
                    return
                end
                v1154 = p1153.Position.X - v_u_1147
                v_u_1147 = p1153.Position.X
                if v1154 == 0 then
                    v1154 = p1153.Delta.X
                end
            end
            local v1155 = v_u_213.Enabled and v_u_89
            if v1155 then
                if v_u_87 == nil then
                    v1155 = false
                else
                    local v1156
                    if v_u_205.tab == "shop" and v_u_205.trying == nil then
                        v1156 = not v_u_205.revealing
                    else
                        v1156 = false
                    end
                    v1155 = not (v1156 or v_u_205.revealing)
                    if v1155 then
                        v1155 = v_u_205.modal == nil
                    end
                end
            end
            if v1155 then
                local v1157 = v_u_90
                local v1158 = v_u_8.Locker.Gloves.DragTurn
                v_u_90 = (v1157 + math.rad(v1158) * v1154) % 6.283185307179586
            end
        end
    end)
    v_u_725.InputEnded:Connect(function(p1159)
        -- upvalues: (ref) v_u_1146
        if v_u_1146 and (p1159 == v_u_1146 or v_u_1146.UserInputType == Enum.UserInputType.MouseButton1 and p1159.UserInputType == Enum.UserInputType.MouseButton1) then
            v_u_1146 = nil
        end
    end)
end
function v_u_39.start() -- name: start
    -- upvalues: (copy) v_u_32, (copy) v_u_39, (copy) v_u_22, (copy) v_u_205, (copy) v_u_21, (copy) v_u_29, (copy) v_u_184, (copy) v_u_1160, (copy) v_u_40, (copy) v_u_1121, (copy) v_u_1142, (ref) v_u_645, (ref) v_u_727, (copy) v_u_17, (copy) v_u_1041, (copy) v_u_1047, (copy) v_u_212, (copy) v_u_190, (copy) v_u_204, (copy) v_u_57, (copy) v_u_310, (copy) v_u_466, (copy) v_u_63, (copy) v_u_13, (ref) v_u_723, (copy) v_u_30, (copy) v_u_25, (copy) v_u_18, (ref) v_u_228, (copy) v_u_9, (copy) v_u_10, (copy) v_u_477, (copy) v_u_24, (ref) v_u_317, (copy) v_u_316, (copy) v_u_222, (ref) v_u_318, (copy) v_u_305, (ref) v_u_816, (copy) v_u_8, (copy) v_u_695, (copy) v_u_171, (copy) v_u_1145, (copy) v_u_5, (copy) v_u_6, (copy) v_u_31, (copy) v_u_415, (copy) v_u_412, (ref) v_u_409, (ref) v_u_407, (copy) v_u_408, (ref) v_u_644, (copy) v_u_12, (copy) v_u_28, (copy) v_u_722, (copy) v_u_724, (copy) v_u_762, (copy) v_u_911, (copy) v_u_930, (copy) v_u_27, (copy) v_u_729, (copy) v_u_676, (ref) v_u_214, (copy) v_u_302, (ref) v_u_64, (copy) v_u_84, (copy) v_u_296
    function v_u_32.toCoins()
        -- upvalues: (ref) v_u_39
        v_u_39.open("coins")
    end
    function v_u_22.reveal(p1161, p1162)
        -- upvalues: (ref) v_u_205, (ref) v_u_39, (ref) v_u_21
        if not v_u_205.open then
            v_u_39.open("packs")
        end
        if v_u_205.open then
            v_u_21.reveal(p1161, p1162, nil, false, false)
        end
    end
    function v_u_29.glovesView()
        -- upvalues: (ref) v_u_184
        return v_u_184("glove")
    end
    v_u_1160()
    local v1163 = v_u_40:WaitForChild("PlayerGui")
    v_u_1121(v1163)
    v_u_1142(v1163)
    local v1164, v1165 = v_u_17.screen("LevelUp", 30, "none", v1163)
    v_u_645 = v1164
    v_u_727 = v1165
    v_u_645.Enabled = false
    v_u_17.freeMouseWhile(v_u_645)
    v_u_1041()
    v_u_1047()
    local v1166 = {
        ["rectButton"] = v_u_212,
        ["pill"] = v_u_190,
        ["iconWords"] = v_u_204,
        ["fmt"] = v_u_57,
        ["robux"] = v_u_310,
        ["plainTopUp"] = function() -- name: plainTopUp
            -- upvalues: (ref) v_u_466
            v_u_466.topUpFor = nil
        end,
        ["ask"] = v_u_63,
        ["busy"] = function() -- name: busy
            -- upvalues: (ref) v_u_13, (ref) v_u_205, (ref) v_u_21, (ref) v_u_723, (ref) v_u_645, (ref) v_u_30, (ref) v_u_25
            return v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy()) or (v_u_723 or v_u_645.Enabled or (v_u_30.isOpen() or v_u_25.busy()))
        end
    }
    v_u_32.start(v1166)
    if v_u_18.on() then
        v_u_18.add("PREVIEWS", "LADDER STEP 1", function()
            -- upvalues: (ref) v_u_13, (ref) v_u_18, (ref) v_u_205, (ref) v_u_39, (ref) v_u_466, (ref) v_u_228
            if v_u_13.myKey ~= nil then
                return "only in the press box"
            end
            v_u_18.close()
            if not v_u_205.open then
                v_u_39.open("shop")
            end
            if v_u_205.open and v_u_205.tab == "shop" then
                v_u_205.modal = nil
                if v_u_466.maybeOffer then
                    v_u_466.maybeOffer(true)
                end
                v_u_228()
            end
            return nil
        end)
        v_u_18.add("PREVIEWS", "COINS SHORT CARD", function()
            -- upvalues: (ref) v_u_13, (ref) v_u_18, (ref) v_u_205, (ref) v_u_39, (ref) v_u_9, (ref) v_u_10, (ref) v_u_477
            if v_u_13.myKey ~= nil then
                return "only in the press box"
            end
            v_u_18.close()
            if not v_u_205.open then
                v_u_39.open("shop")
            end
            for _, v1167 in v_u_9.list("goal") do
                if not (v_u_205.open and v_u_9.shortRobux(v1167, v_u_10.ready(v1167))) then
                    continue
                end
                v_u_477(v1167.id, true)
            end
            return nil
        end)
        v_u_18.add("PREVIEWS", "AD: COINS SHORT", function()
            -- upvalues: (ref) v_u_13, (ref) v_u_18, (ref) v_u_205, (ref) v_u_39, (ref) v_u_9, (ref) v_u_10, (ref) v_u_477
            if v_u_13.myKey ~= nil then
                return "only in the press box"
            end
            v_u_18.close()
            if not v_u_205.open then
                v_u_39.open("shop")
            end
            for _, v1168 in v_u_9.list("goal") do
                if not (v_u_205.open and v_u_9.shortRobux(v1168, v_u_10.ready(v1168))) then
                    continue
                end
                v_u_477(v1168.id, true, true)
            end
            return nil
        end)
    end
    local v1178 = {
        ["target"] = function(p1169) -- name: target
            -- upvalues: (ref) v_u_9, (ref) v_u_205, (ref) v_u_317, (ref) v_u_316, (ref) v_u_222, (ref) v_u_318
            local v1170 = nil
            local v1171 = nil
            for _, v1172 in v_u_9.levelItems(2) do
                local v1173 = v_u_9.item(v1172)
                if v1173 and v1173.kind == "glove" then
                    v1171 = v1171 or v1172
                else
                    if not v1173 or v1173.kind ~= "goal" then
                        continue
                    end
                    v1170 = v1170 or v1172
                end
            end
            if p1169 == "locker" then
                if v_u_205.open then
                    return nil
                else
                    return v_u_317
                end
            elseif p1169 == "gloves" then
                if v_u_205.open and (v_u_205.kind == "glove" and v1171) then
                    return v_u_316[v1171]
                else
                    return nil
                end
            elseif p1169 == "goalsTab" then
                local v1174 = v_u_222.goal
                if v_u_205.open and v1174 then
                    return v1174.b.hit
                else
                    return nil
                end
            elseif p1169 == "goal" then
                if v_u_205.open and (v_u_205.kind == "goal" and v1170) then
                    return v_u_316[v1170]
                else
                    return nil
                end
            elseif p1169 == "close" then
                if v_u_205.open then
                    return v_u_318
                else
                    return nil
                end
            else
                return nil
            end
        end,
        ["press"] = function(p1175) -- name: press
            -- upvalues: (ref) v_u_39, (ref) v_u_9, (ref) v_u_205, (ref) v_u_316, (ref) v_u_305
            if p1175 == "locker" then
                v_u_39.open("locker")
                return
            end
            if p1175 == "gloves" then
                for _, v1176 in v_u_9.levelItems(2) do
                    local v1177 = v_u_9.item(v1176)
                    if not v1177 or v1177.kind ~= "glove" then
                        continue
                    end
                    if v_u_205.open and (v_u_205.kind == "glove" and v_u_316[v1176]) then
                        v_u_305(v1176)
                        return
                    end
                    return
                end
                return
            end
            if p1175 == "close" then
                v_u_39.close()
            end
        end,
        ["busy"] = function() -- name: busy
            -- upvalues: (ref) v_u_723, (ref) v_u_816, (ref) v_u_205, (ref) v_u_13, (ref) v_u_21, (ref) v_u_30
            return v_u_723 or (v_u_816 ~= nil and true or (v_u_205.open or v_u_13.menuOpen or (v_u_21.busy() or v_u_30.isOpen())))
        end,
        ["screen"] = function() -- name: screen
            -- upvalues: (ref) v_u_816, (ref) v_u_645, (ref) v_u_205, (ref) v_u_13, (ref) v_u_21, (ref) v_u_30
            return v_u_816 ~= nil or v_u_645.Enabled or (v_u_205.open or v_u_13.menuOpen or (v_u_21.busy() or v_u_30.isOpen()))
        end
    }
    v_u_24.init(v1178)
    if v_u_8.Shop.PreloadInBox then
        task.spawn(function()
            -- upvalues: (ref) v_u_13, (ref) v_u_695
            local v1179 = 0
            while v1179 < 10 do
                task.wait(1)
                v1179 = v_u_13.myKey and 0 or v1179 + 1
            end
            v_u_695(nil, 0.5)
        end)
    end
    for _, v1180 in {
        "Owned",
        "Coins",
        "EquipGoal",
        "EquipGlove",
        "StarterBought",
        "PacksAllowed",
        "Title",
        "GiftDay",
        "Ladder",
        "Serials",
        "OfferEnds",
        "OfferBought",
        "PowerPool",
        "PowerLoadout",
        "Level"
    } do
        v_u_40:GetAttributeChangedSignal(v1180):Connect(function()
            -- upvalues: (ref) v_u_171, (ref) v_u_205, (ref) v_u_228
            v_u_171()
            if v_u_205.open then
                v_u_228()
            end
        end)
    end
    v_u_40:GetAttributeChangedSignal("ProgressLoaded"):Connect(v_u_1145)
    v_u_5.PromptProductPurchaseFinished:Connect(function(_, p1181, p1182)
        -- upvalues: (ref) v_u_9, (ref) v_u_63
        local v1183 = v_u_9.limited()
        if not p1182 and (v1183 and (p1181 ~= 0 and p1181 == v_u_9.productId(v_u_9.limitedKey(v1183.id)))) then
            task.spawn(v_u_63, "limitedRelease", {})
        end
    end)
    v_u_6:GetAttributeChangedSignal("LimitedSold"):Connect(function()
        -- upvalues: (ref) v_u_205, (ref) v_u_228
        if v_u_205.open then
            v_u_228()
        end
    end)
    function v_u_31.blockers.levelUp()
        -- upvalues: (ref) v_u_723, (ref) v_u_645, (ref) v_u_24
        return v_u_723 or (v_u_645.Enabled or v_u_24.hinting())
    end
    for _, v1184 in {
        "ProgressLoaded",
        "Saves",
        "Goals",
        "Wins"
    } do
        v_u_40:GetAttributeChangedSignal(v1184):Connect(v_u_415)
    end
    if v_u_40:GetAttribute("ProgressLoaded") == true then
        local v1185 = v_u_412()
        if v_u_409 and v_u_409 < v1185 then
            v_u_407 = true
            for _, v1186 in v_u_408 do
                v1186.Visible = v_u_407
            end
        end
        v_u_409 = v1185
    end
    v_u_13.on("snapshot", function()
        -- upvalues: (ref) v_u_13, (ref) v_u_205, (ref) v_u_39, (ref) v_u_644, (ref) v_u_40
        if v_u_13.myKey and (v_u_205.open and not v_u_39.onCard()) then
            v_u_39.close()
        end
        local v1187 = v_u_644
        local v1188 = v_u_40:GetAttribute("ProgressLoaded") == true and v_u_13.myKey == nil and not v_u_205.open
        if v1188 then
            v1188 = not v_u_13.menuOpen
        end
        v1187.Enabled = v1188
    end)
    v_u_12.ShopEvent.OnClientEvent:Connect(function(p1189, p_u_1190)
        -- upvalues: (ref) v_u_28, (ref) v_u_722, (ref) v_u_723, (ref) v_u_13, (ref) v_u_205, (ref) v_u_21, (ref) v_u_40, (ref) v_u_724, (ref) v_u_762, (ref) v_u_911, (ref) v_u_930, (ref) v_u_30, (ref) v_u_816, (ref) v_u_27, (ref) v_u_729, (ref) v_u_29, (ref) v_u_676, (ref) v_u_25, (ref) v_u_214, (ref) v_u_39, (ref) v_u_9, (ref) v_u_466, (ref) v_u_63, (ref) v_u_302, (ref) v_u_228, (ref) v_u_64, (ref) v_u_171
        if (p1189 == "sent" or p1189 == "gifted") and type(p_u_1190) == "table" then
            v_u_28.event(p1189, p_u_1190)
            return
        elseif p1189 == "levelUp" and type(p_u_1190) == "table" then
            local v1191 = {}
            local v1192 = p_u_1190.level
            v1191.level = tonumber(v1192) or 0
            v1191.rewards = p_u_1190.rewards or {}
            local v1193 = p_u_1190.title
            local v1194
            if type(v1193) == "string" then
                v1194 = p_u_1190.title
            else
                v1194 = nil
            end
            v1191.title = v1194
            local v1195 = p_u_1190.before
            v1191.before = tonumber(v1195)
            local v1196 = p_u_1190.after
            v1191.after = tonumber(v1196)
            local v1197 = p_u_1190.best
            v1191.best = tonumber(v1197)
            local v1198 = v_u_722
            table.insert(v1198, v1191)
            if not v_u_723 then
                v_u_723 = true
                task.spawn(function()
                    -- upvalues: (ref) v_u_722, (ref) v_u_13, (ref) v_u_205, (ref) v_u_21, (ref) v_u_40, (ref) v_u_724, (ref) v_u_762, (ref) v_u_911, (ref) v_u_930, (ref) v_u_30, (ref) v_u_816, (ref) v_u_27, (ref) v_u_729, (ref) v_u_29, (ref) v_u_676, (ref) v_u_723
                    while true do
                        if #v_u_722 <= 0 then
                            v_u_723 = false
                            return
                        end
                        if v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy()) then
                            break
                        end
                        local v1199 = task.wait
                        local v1200
                        if v_u_40:GetAttribute("FirstKit") == true then
                            v1200 = v_u_724.KitAfter
                        else
                            v1200 = v_u_724.After
                        end
                        v1199(v1200)
                        if v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy()) then
                            continue
                        end
                        local function v1206()
                            -- upvalues: (ref) v_u_762, (ref) v_u_911, (ref) v_u_930, (ref) v_u_13, (ref) v_u_205, (ref) v_u_21, (ref) v_u_724, (ref) v_u_30
                            local v1201, v1202, v1203, v1204 = v_u_762()
                            if #v1201 > 0 then
                                v_u_911(v1201, v1202)
                            elseif v1202 > 0 and v1203 > 0 then
                                v_u_930(v1203, v1202)
                            end
                            if v1204 then
                                local v1205 = os.clock() + 10
                                while (v_u_13.myKey ~= nil or v_u_205.open or (v_u_13.menuOpen or v_u_21.busy())) and (v_u_13.myKey == nil and os.clock() < v1205) do
                                    task.wait(0.1)
                                end
                                if #v1201 > 0 and v_u_13.myKey == nil then
                                    task.wait(v_u_724.ClimbAfter)
                                end
                                if v_u_13.myKey == nil and (v_u_13.myKey == nil and not v_u_205.open and not (v_u_13.menuOpen or v_u_21.busy())) then
                                    v_u_30.playClimb(v1204.from, v1204.to, v1204.best)
                                end
                            end
                        end
                        local v1207, v1208 = pcall(v1206)
                        if v1207 then
                            break
                        end
                        warn((("[Locker] the level-up reveal stopped: %*"):format(v1208)))
                        local v1209 = v_u_816
                        if v1209 then
                            v_u_816 = nil
                            v_u_27.cardAt("reveal", nil)
                            if v1209.conn then
                                v1209.conn:Disconnect()
                                v1209.conn = nil
                            end
                            local v1210 = v1209.stage
                            v1209.stage = nil
                            if v1210 then
                                local v1211 = v1210.destroy
                                pcall(v1211, v1210)
                            end
                            v_u_729()
                            v_u_29.dim(false)
                            v_u_29.keeper(true)
                            v_u_676()
                        end
                        v_u_729()
                        if v_u_30.isOpen() then
                            v_u_30.close()
                        end
                        local v1212 = v_u_722
                        table.clear(v1212)
                    end
                    task.wait(v_u_40:GetAttribute("FirstKit") == true and 0.05 or 0.25)
                    continue
                end)
            end
        elseif p1189 == "dailySpin" and type(p_u_1190) == "table" then
            v_u_25.whenClosed(function()
                -- upvalues: (ref) v_u_214, (copy) p_u_1190, (ref) v_u_25
                require(script.Parent.SpinReel).paid(v_u_214, p_u_1190.rolls, function()
                    -- upvalues: (ref) v_u_25, (ref) p_u_1190
                    v_u_25.granted({
                        ["items"] = nil,
                        ["coins"] = nil,
                        ["title"] = nil,
                        ["now"] = true,
                        ["items"] = p_u_1190.items,
                        ["coins"] = p_u_1190.coins,
                        ["title"] = ("Total +%* coins"):format(p_u_1190.coins)
                    })
                end)
            end)
            return
        elseif p1189 == "pack" and type(p_u_1190) == "table" then
            local v1213 = p_u_1190.rolls
            if type(v1213) == "table" then
                if not v_u_205.open and (v_u_13.myKey == nil and not v_u_13.menuOpen) then
                    v_u_39.open("packs")
                end
                if v_u_205.open then
                    local v1214 = v_u_21.reveal
                    local v1215 = p_u_1190.pack
                    v1214(tostring(v1215), v1213, nil, true)
                else
                    local v1216 = {}
                    for _, v1217 in p_u_1190.items or {} do
                        local v1218 = tostring(v1217)
                        table.insert(v1216, v1218)
                    end
                    local v1219 = v_u_25.granted
                    local v1220 = {
                        ["items"] = v1216
                    }
                    local v1221 = p_u_1190.coins
                    v1220.coins = tonumber(v1221) or 0
                    v1219(v1220)
                end
            else
                local v1222 = v_u_25.granted
                local v1223 = {
                    ["items"] = {}
                }
                local v1224 = p_u_1190.coins
                v1223.coins = tonumber(v1224) or 0
                v1222(v1223)
                return
            end
        else
            if p1189 == "granted" and type(p_u_1190) == "table" then
                local v1225 = v_u_9.topUpOfKey
                local v1226 = p_u_1190.key
                if v1225((tostring(v1226))) and v_u_466.topUpFor then
                    local v_u_1227 = v_u_466.topUpFor
                    v_u_466.topUpFor = nil
                    task.spawn(function()
                        -- upvalues: (ref) v_u_63, (copy) v_u_1227, (ref) v_u_25, (ref) v_u_205, (ref) v_u_302, (copy) p_u_1190, (ref) v_u_228
                        if v_u_63("buy", {
                            ["id"] = v_u_1227
                        }).ok then
                            local v1228 = {
                                ["items"] = nil,
                                ["coins"] = 0,
                                ["items"] = { v_u_1227 }
                            }
                            v_u_25.granted(v1228)
                            v_u_63("equip", {
                                ["id"] = v_u_1227
                            })
                            if v_u_205.open then
                                v_u_205.modal = nil
                                v_u_205.sel = v_u_1227
                                v_u_302()
                            end
                        else
                            local v1229 = v_u_25.granted
                            local v1230 = {
                                ["items"] = {}
                            }
                            local v1231 = p_u_1190.coins
                            v1230.coins = tonumber(v1231) or 0
                            v1229(v1230)
                        end
                        if v_u_205.open then
                            v_u_228()
                        end
                    end)
                    return
                end
            end
            if p1189 == "granted" and type(p_u_1190) == "table" then
                local v1232 = {}
                for _, v1233 in p_u_1190.items or {} do
                    local v1234 = tostring(v1233)
                    table.insert(v1232, v1234)
                end
                local v1235 = v_u_25.granted
                local v1236 = {
                    ["items"] = v1232
                }
                local v1237 = p_u_1190.coins
                v1236.coins = tonumber(v1237) or 0
                v1236.starter = p_u_1190.key == v_u_9.STARTER
                local v1238 = p_u_1190.pass
                local v1239
                if type(v1238) == "string" then
                    v1239 = p_u_1190.pass
                else
                    v1239 = p_u_1190.key == v_u_466.ads.BOOST and "Boost" or nil
                end
                v1236.pass = v1239
                v1235(v1236)
                for _, v1240 in p_u_1190.items or {} do
                    task.spawn(v_u_63, "equip", {
                        ["id"] = v1240
                    })
                end
                if v_u_205.open then
                    v_u_205.modal = nil
                    if v_u_205.trying then
                        v_u_205.sel = v_u_205.trying
                        v_u_302()
                    else
                        v_u_205.sel = nil
                        v_u_64 = {}
                        v_u_171()
                    end
                    v_u_228()
                end
            end
            return
        end
    end)
    local function v1241() -- name: onCharacter
        -- upvalues: (ref) v_u_84, (ref) v_u_205, (ref) v_u_296
        task.delay(1.5, function()
            -- upvalues: (ref) v_u_84, (ref) v_u_205, (ref) v_u_296
            v_u_84()
            if v_u_205.open then
                v_u_296()
            end
        end)
    end
    v_u_40.CharacterAppearanceLoaded:Connect(v1241)
    v_u_40.CharacterAdded:Connect(v1241)
    if v_u_40.Character then
        task.delay(1.5, function()
            -- upvalues: (ref) v_u_84, (ref) v_u_205, (ref) v_u_296
            v_u_84()
            if v_u_205.open then
                v_u_296()
            end
        end)
    end
    task.spawn(function()
        -- upvalues: (ref) v_u_171, (ref) v_u_1145
        while true do
            local v1242 = v_u_171
            pcall(v1242)
            local v1243 = v_u_1145
            pcall(v1243)
            task.wait(0.4)
        end
    end)
    local v1244 = v_u_644
    local v1245 = v_u_40:GetAttribute("ProgressLoaded") == true and v_u_13.myKey == nil and not v_u_205.open
    if v1245 then
        v1245 = not v_u_13.menuOpen
    end
    v1244.Enabled = v1245
end
return v_u_39
