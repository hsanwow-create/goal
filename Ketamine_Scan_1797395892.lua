local v_u_1 = script.Parent
local v_u_2 = v_u_1:WaitForChild("Humanoid")
local v_u_3 = "Standing"
local function v_u_4() -- name: getRigScale
    -- upvalues: (copy) v_u_1
    return v_u_1:GetScale()
end
local v_u_5 = script:FindFirstChild("ScaleDampeningPercent")
local v_u_6 = script:GetAttribute("PerCharacterAnimationPacks") == true
local v7, v8 = pcall(function()
    return UserSettings():IsUserFeatureEnabled("UserAnimateRemoveEmoteChatHook")
end)
local v9 = v7 and v8
local v_u_10 = ""
local v_u_11 = false
local v_u_12 = nil
local v_u_13 = nil
local v_u_14 = nil
local v_u_15 = 1
local v_u_16 = nil
local v_u_17 = nil
local v_u_18 = nil
local v_u_19 = {}
local v_u_20 = {}
local v_u_21 = {
    ["idle"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=507766666",
            ["weight"] = 1
        },
        {
            ["id"] = "http://www.roblox.com/asset/?id=507766951",
            ["weight"] = 1
        },
        {
            ["id"] = "http://www.roblox.com/asset/?id=507766388",
            ["weight"] = 9
        }
    },
    ["walk"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=507777826",
            ["weight"] = 10
        }
    },
    ["run"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=507767714",
            ["weight"] = 10
        }
    },
    ["swim"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=507784897",
            ["weight"] = 10
        }
    },
    ["swimidle"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=507785072",
            ["weight"] = 10
        }
    },
    ["jump"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=507765000",
            ["weight"] = 10
        }
    },
    ["fall"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=507767968",
            ["weight"] = 10
        }
    },
    ["climb"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=507765644",
            ["weight"] = 10
        }
    },
    ["sit"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=2506281703",
            ["weight"] = 10
        }
    },
    ["toolnone"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=507768375",
            ["weight"] = 10
        }
    },
    ["toolslash"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=522635514",
            ["weight"] = 10
        }
    },
    ["toollunge"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=522638767",
            ["weight"] = 10
        }
    },
    ["wave"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=507770239",
            ["weight"] = 10
        }
    },
    ["point"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=507770453",
            ["weight"] = 10
        }
    },
    ["dance"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=507771019",
            ["weight"] = 10
        },
        {
            ["id"] = "http://www.roblox.com/asset/?id=507771955",
            ["weight"] = 10
        },
        {
            ["id"] = "http://www.roblox.com/asset/?id=507772104",
            ["weight"] = 10
        }
    },
    ["dance2"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=507776043",
            ["weight"] = 10
        },
        {
            ["id"] = "http://www.roblox.com/asset/?id=507776720",
            ["weight"] = 10
        },
        {
            ["id"] = "http://www.roblox.com/asset/?id=507776879",
            ["weight"] = 10
        }
    },
    ["dance3"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=507777268",
            ["weight"] = 10
        },
        {
            ["id"] = "http://www.roblox.com/asset/?id=507777451",
            ["weight"] = 10
        },
        {
            ["id"] = "http://www.roblox.com/asset/?id=507777623",
            ["weight"] = 10
        }
    },
    ["laugh"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=507770818",
            ["weight"] = 10
        }
    },
    ["cheer"] = {
        {
            ["id"] = "http://www.roblox.com/asset/?id=507770677",
            ["weight"] = 10
        }
    }
}
local v_u_22 = {
    ["wave"] = false,
    ["point"] = false,
    ["dance"] = true,
    ["dance2"] = true,
    ["dance3"] = true,
    ["laugh"] = false,
    ["cheer"] = false
}
local v_u_23 = nil
local v_u_24 = nil
local v_u_25 = nil
local v_u_26 = nil
local v_u_27 = nil
local v28, v29 = pcall(function()
    return UserSettings():IsUserFeatureEnabled("UserAnimationAbilityManagerFixed")
end)
local v_u_30 = v28 and v29
function resetManagerListeners() -- name: resetManagerListeners
    -- upvalues: (ref) v_u_23, (ref) v_u_24, (ref) v_u_25
    if v_u_23 then
        v_u_23:Disconnect()
        v_u_23 = nil
    end
    if v_u_24 then
        v_u_24:Disconnect()
        v_u_24 = nil
    end
    if v_u_25 then
        v_u_25:Disconnect()
        v_u_25 = nil
    end
end
function teardownManager() -- name: teardownManager
    -- upvalues: (ref) v_u_26, (ref) v_u_27
    resetManagerListeners()
    v_u_26 = nil
    v_u_27 = nil
end
function processIfManagerBelongsToCharacter(p_u_31) -- name: processIfManagerBelongsToCharacter
    -- upvalues: (copy) v_u_1, (ref) v_u_27, (ref) v_u_26, (ref) v_u_23, (ref) v_u_24, (ref) v_u_25
    if p_u_31.RootPart ~= v_u_1.PrimaryPart then
        return false
    end
    if v_u_27 ~= p_u_31 then
        resetManagerListeners()
        v_u_26 = p_u_31.GroundSensor
        v_u_23 = p_u_31:GetPropertyChangedSignal("GroundSensor"):Connect(function()
            -- upvalues: (copy) p_u_31, (ref) v_u_23
            if processIfManagerBelongsToCharacter(p_u_31) then
                v_u_23:Disconnect()
                v_u_23 = nil
            end
        end)
        v_u_24 = p_u_31:GetPropertyChangedSignal("RootPart"):Connect(function()
            -- upvalues: (copy) p_u_31, (ref) v_u_24
            if processIfManagerBelongsToCharacter(p_u_31) then
                v_u_24:Disconnect()
                v_u_24 = nil
            end
        end)
        v_u_25 = p_u_31.AncestryChanged:Connect(function(_, p32)
            if p32 == nil then
                resetManagerListeners()
                lookForControllerManager()
            end
        end)
        v_u_27 = p_u_31
    end
    return true
end
function setupManager(p_u_33) -- name: setupManager
    -- upvalues: (ref) v_u_27, (ref) v_u_26, (ref) v_u_23, (ref) v_u_24, (copy) v_u_1, (ref) v_u_25
    v_u_27 = p_u_33
    v_u_26 = p_u_33.GroundSensor
    v_u_23 = p_u_33:GetPropertyChangedSignal("GroundSensor"):Connect(function()
        -- upvalues: (ref) v_u_26, (ref) v_u_27
        v_u_26 = v_u_27.GroundSensor
    end)
    v_u_24 = p_u_33:GetPropertyChangedSignal("RootPart"):Connect(function()
        -- upvalues: (copy) p_u_33, (ref) v_u_1
        if p_u_33.RootPart ~= v_u_1.PrimaryPart then
            teardownManager()
            lookForControllerManager()
        end
    end)
    v_u_25 = p_u_33.AncestryChanged:Connect(function(_, p34)
        if p34 == nil then
            teardownManager()
            lookForControllerManager()
        end
    end)
end
function lookForControllerManager() -- name: lookForControllerManager
    -- upvalues: (ref) v_u_30, (copy) v_u_1, (ref) v_u_26, (ref) v_u_27
    if v_u_30 then
        local v_u_35 = v_u_1:FindFirstChildOfClass("ControllerManager")
        if v_u_35 then
            if v_u_35.RootPart == v_u_1.PrimaryPart then
                setupManager(v_u_35)
            else
                local v_u_36 = nil
                v_u_36 = v_u_35:GetPropertyChangedSignal("RootPart"):Connect(function()
                    -- upvalues: (copy) v_u_35, (ref) v_u_1, (ref) v_u_36
                    if v_u_35.RootPart == v_u_1.PrimaryPart then
                        v_u_36:Disconnect()
                        setupManager(v_u_35)
                    end
                end)
            end
        else
            local v_u_37 = nil
            v_u_37 = v_u_1.ChildAdded:Connect(function(p38)
                -- upvalues: (ref) v_u_37
                if p38:IsA("ControllerManager") then
                    v_u_37:Disconnect()
                    lookForControllerManager()
                end
            end)
            return
        end
    else
        v_u_26 = nil
        v_u_27 = nil
        local v39 = v_u_1:FindFirstChildOfClass("ControllerManager")
        if v39 then
            processIfManagerBelongsToCharacter(v39)
        end
        if v_u_27 == nil then
            local v_u_40 = nil
            v_u_40 = v_u_1.ChildAdded:Connect(function(p41)
                -- upvalues: (ref) v_u_40
                if p41:IsA("ControllerManager") and processIfManagerBelongsToCharacter(p41) then
                    v_u_40:Disconnect()
                    v_u_40 = nil
                end
            end)
        end
        return
    end
end
lookForControllerManager()
math.randomseed(tick())
function findExistingAnimationInSet(p42, p43) -- name: findExistingAnimationInSet
    if p42 == nil or p43 == nil then
        return 0
    end
    for v44 = 1, p42.count do
        if p42[v44].anim.AnimationId ~= p43.AnimationId then
            continue
        end
        return v44
    end
    return 0
end
function configureAnimationSet(p_u_45, p_u_46) -- name: configureAnimationSet
    -- upvalues: (copy) v_u_20, (ref) v_u_10, (copy) v_u_22, (ref) v_u_11, (ref) v_u_12, (ref) v_u_17, (copy) v_u_6, (copy) v_u_19, (copy) v_u_2, (ref) v_u_15
    local v47 = nil
    local v48 = nil
    if v_u_20[p_u_45] ~= nil and (v_u_10 ~= "" and (v_u_22[v_u_10] == nil and not v_u_11)) then
        if p_u_45 == v_u_10 then
            v47 = v_u_12
        elseif p_u_45 == "run" and v_u_10 == "walk" then
            v47 = v_u_17
        end
        if v47 ~= nil then
            for v49 = 1, v_u_20[p_u_45].count do
                if v_u_20[p_u_45][v49].anim ~= v47 then
                    continue
                end
                v48 = v_u_20[p_u_45][v49].animId
            end
        end
    end
    if v_u_20[p_u_45] ~= nil then
        for _, v50 in pairs(v_u_20[p_u_45].connections) do
            v50:disconnect()
        end
    end
    v_u_20[p_u_45] = {}
    v_u_20[p_u_45].count = 0
    v_u_20[p_u_45].totalWeight = 0
    v_u_20[p_u_45].connections = {}
    local v_u_51 = true
    local v52
    if v_u_6 then
        v52 = true
    else
        local v53, _ = pcall(function()
            -- upvalues: (ref) v_u_51
            v_u_51 = game:GetService("StarterPlayer").AllowCustomAnimations
        end)
        v52 = not v53 and true or v_u_51
    end
    local v54 = script:FindFirstChild(p_u_45)
    if v52 and v54 ~= nil then
        local v55 = v_u_20[p_u_45].connections
        local v56 = v54.ChildAdded
        table.insert(v55, v56:connect(function(_)
            -- upvalues: (copy) p_u_45, (copy) p_u_46
            configureAnimationSet(p_u_45, p_u_46)
        end))
        local v57 = v_u_20[p_u_45].connections
        local v58 = v54.ChildRemoved
        table.insert(v57, v58:connect(function(_)
            -- upvalues: (copy) p_u_45, (copy) p_u_46
            configureAnimationSet(p_u_45, p_u_46)
        end))
        for _, v59 in pairs(v54:GetChildren()) do
            if not v59:IsA("Animation") then
                continue
            end
            local v60 = v59:FindFirstChild("Weight")
            local v61 = v60 == nil and 1 or v60.Value
            v_u_20[p_u_45].count = v_u_20[p_u_45].count + 1
            local v62 = v_u_20[p_u_45].count
            v_u_20[p_u_45][v62] = {}
            v_u_20[p_u_45][v62].anim = v59
            v_u_20[p_u_45][v62].animId = v59.AnimationId
            v_u_20[p_u_45][v62].weight = v61
            v_u_20[p_u_45].totalWeight = v_u_20[p_u_45].totalWeight + v_u_20[p_u_45][v62].weight
            local v63 = v_u_20[p_u_45].connections
            local v64 = v59.Changed
            table.insert(v63, v64:connect(function(_)
                -- upvalues: (copy) p_u_45, (copy) p_u_46
                configureAnimationSet(p_u_45, p_u_46)
            end))
            local v65 = v_u_20[p_u_45].connections
            local v66 = v59.ChildAdded
            table.insert(v65, v66:connect(function(_)
                -- upvalues: (copy) p_u_45, (copy) p_u_46
                configureAnimationSet(p_u_45, p_u_46)
            end))
            local v67 = v_u_20[p_u_45].connections
            local v68 = v59.ChildRemoved
            table.insert(v67, v68:connect(function(_)
                -- upvalues: (copy) p_u_45, (copy) p_u_46
                configureAnimationSet(p_u_45, p_u_46)
            end))
        end
    end
    if v_u_20[p_u_45].count <= 0 then
        for v69, v70 in pairs(p_u_46) do
            v_u_20[p_u_45][v69] = {}
            v_u_20[p_u_45][v69].anim = Instance.new("Animation")
            v_u_20[p_u_45][v69].anim.Name = p_u_45
            v_u_20[p_u_45][v69].anim.AnimationId = v70.id
            v_u_20[p_u_45][v69].animId = v70.id
            v_u_20[p_u_45][v69].weight = v70.weight
            v_u_20[p_u_45].count = v_u_20[p_u_45].count + 1
            v_u_20[p_u_45].totalWeight = v_u_20[p_u_45].totalWeight + v70.weight
        end
    end
    local v71 = {}
    for _, v72 in pairs(v_u_20) do
        for v73 = 1, v72.count do
            local v74 = v72[v73].anim.AnimationId
            v71[v74] = true
            if v_u_19[v74] ~= nil then
                continue
            end
            v_u_19[v74] = v_u_2:LoadAnimation(v72[v73].anim)
        end
    end
    for v75, v76 in pairs(v_u_19) do
        if v71[v75] then
            continue
        end
        v76:Destroy()
        v_u_19[v75] = nil
    end
    if v48 ~= nil then
        local v77 = nil
        local v78 = false
        for v79 = 1, v_u_20[p_u_45].count do
            local v80 = v_u_20[p_u_45][v79]
            if v80.anim == v47 then
                v77 = v80.animId
            end
            if v80.animId ~= v48 then
                continue
            end
            v78 = true
        end
        local v81
        if v77 == nil then
            v81 = not v78
        else
            v81 = v77 ~= v48
        end
        if v81 then
            local v82 = v_u_15
            v_u_12 = nil
            playAnimation(v_u_10, 0.1, v_u_2)
            setAnimationSpeed(v82)
        end
    end
end
function scriptChildModified(p83) -- name: scriptChildModified
    -- upvalues: (copy) v_u_21
    local v84 = v_u_21[p83.Name]
    if v84 ~= nil then
        configureAnimationSet(p83.Name, v84)
    end
end
script.ChildAdded:connect(scriptChildModified)
script.ChildRemoved:connect(scriptChildModified)
local v85
if v_u_2 then
    v85 = v_u_2:FindFirstChildOfClass("Animator")
else
    v85 = nil
end
local v_u_86, v_u_87, v_u_88, v_u_89, v_u_90, v_u_91, v_u_92
if v85 then
    local v93 = v85:GetPlayingAnimationTracks()
    v_u_86 = v_u_10
    v_u_87 = v_u_15
    v_u_88 = v_u_17
    v_u_89 = v_u_27
    v_u_90 = v_u_26
    v_u_91 = v_u_12
    v_u_92 = v_u_11
    for _, v94 in ipairs(v93) do
        v94:Stop(0)
        v94:Destroy()
    end
else
    v_u_86 = v_u_10
    v_u_87 = v_u_15
    v_u_88 = v_u_17
    v_u_89 = v_u_27
    v_u_90 = v_u_26
    v_u_91 = v_u_12
    v_u_92 = v_u_11
end
for v95, v96 in pairs(v_u_21) do
    configureAnimationSet(v95, v96)
end
local v_u_97 = "None"
local v_u_98 = 0
local v_u_99 = 0
function stopAllAnimations() -- name: stopAllAnimations
    -- upvalues: (ref) v_u_86, (copy) v_u_22, (ref) v_u_92, (ref) v_u_91, (ref) v_u_14, (ref) v_u_13, (ref) v_u_18, (ref) v_u_16, (ref) v_u_88
    local v100 = v_u_86
    local v101 = v_u_22[v100] ~= nil and v_u_22[v100] == false and "idle" or v100
    if v_u_92 then
        v101 = "idle"
        v_u_92 = false
    end
    v_u_86 = ""
    v_u_91 = nil
    if v_u_14 ~= nil then
        v_u_14:disconnect()
    end
    if v_u_13 ~= nil then
        v_u_13:Stop()
        v_u_13:Destroy()
        v_u_13 = nil
    end
    if v_u_18 ~= nil then
        v_u_18:disconnect()
    end
    if v_u_16 ~= nil then
        v_u_16:Stop()
        v_u_16:Destroy()
        v_u_16 = nil
        v_u_88 = nil
    end
    return v101
end
local function v_u_116(p102, p103) -- name: legChainBottomY
    -- upvalues: (copy) v_u_1
    local v104 = p103 .. "HipRigAttachment"
    local v105 = p103 .. "KneeRigAttachment"
    local v106 = p103 .. "AnkleRigAttachment"
    local v107 = 0
    local v108 = v_u_1:FindFirstChild(p103 .. "UpperLeg")
    if v108 and v108:IsA("BasePart") then
        local v109
        if v108 then
            v109 = v108:FindFirstChild(v104)
        else
            v109 = v108
        end
        local v110 = not (v109 and v109:IsA("Attachment")) and 0 or v109.Position.Y
        if v108 then
            v108 = v108:FindFirstChild(v105)
        end
        v107 = v107 + (v110 - (not (v108 and v108:IsA("Attachment")) and 0 or v108.Position.Y))
    end
    local v111 = v_u_1:FindFirstChild(p103 .. "LowerLeg")
    if v111 and v111:IsA("BasePart") then
        local v112
        if v111 then
            v112 = v111:FindFirstChild(v105)
        else
            v112 = v111
        end
        local v113 = not (v112 and v112:IsA("Attachment")) and 0 or v112.Position.Y
        if v111 then
            v111 = v111:FindFirstChild(v106)
        end
        v107 = v107 + (v113 - (not (v111 and v111:IsA("Attachment")) and 0 or v111.Position.Y))
    end
    local v114 = v_u_1:FindFirstChild(p103 .. "Foot")
    if v114 and v114:IsA("BasePart") then
        local v115
        if v114 then
            v115 = v114:FindFirstChild(v106)
        else
            v115 = v114
        end
        v107 = v107 + ((not (v115 and v115:IsA("Attachment")) and 0 or v115.Position.Y) + v114.Size.Y / 2)
    end
    if p102 then
        p102 = p102:FindFirstChild(v104)
    end
    return (not (p102 and p102:IsA("Attachment")) and 0 or p102.Position.Y) - v107
end
local function v_u_120() -- name: hasSingleCollider
    -- upvalues: (copy) v_u_1
    local v117 = v_u_1:FindFirstChild("CollisionPart")
    local v118 = v117 and v117:IsA("BasePart")
    if v118 then
        v118 = v117:FindFirstChildOfClass("Weld")
    end
    local v119 = v_u_1:FindFirstChild("HumanoidRootPart")
    return v118 and (v119 ~= nil and v118.Part1 == v119) and true or false
end
local function v_u_131() -- name: getAnimationHipHeight
    -- upvalues: (copy) v_u_1, (copy) v_u_120, (copy) v_u_116, (copy) v_u_2
    local v121 = v_u_1:FindFirstChild("LowerTorso")
    if v121 and v_u_120() then
        local v122 = v121:FindFirstChild("LeftHipRigAttachment")
        local v123 = v121:FindFirstChild("RightHipRigAttachment")
        if not (v122 and v122:IsA("Attachment")) then
            v122 = nil
        end
        if not (v123 and v123:IsA("Attachment")) then
            v123 = nil
        end
        if v122 or v123 then
            local v124 = v122 and v122.Position.Y or (1 / 0)
            local v125 = v123 and v123.Position.Y or (1 / 0)
            local v126 = math.min(v124, v125)
            local v127 = v126 - v_u_116(v121, "Left")
            local v128 = v126 - v_u_116(v121, "Right")
            local v129 = math.max(v127, v128)
            local v130 = v127 - v128
            if math.abs(v130) < v129 * 0.05 then
                v129 = math.min(v127, v128)
            end
            if v129 > 0 then
                return v129
            end
        end
    end
    return v_u_2.HipHeight
end
function getHeightScale() -- name: getHeightScale
    -- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_131, (ref) v_u_5
    if not v_u_2 then
        return v_u_4()
    end
    if not v_u_2.AutomaticScalingEnabled then
        return v_u_4()
    end
    local v132 = v_u_131()
    local v133 = v132 / 2
    if v_u_5 == nil then
        v_u_5 = script:FindFirstChild("ScaleDampeningPercent")
    end
    if v_u_5 ~= nil then
        v133 = 1 + (v132 - 2) * v_u_5.Value / 2
    end
    return v133
end
local function v_u_139(p134) -- name: setRunSpeed
    -- upvalues: (ref) v_u_13, (ref) v_u_16, (ref) v_u_87
    local v135 = p134 * 1.25 / getHeightScale()
    local v136 = 0.0001
    local v137 = 0.0001
    local v138 = 1
    if v135 <= 0.5 then
        v138 = v135 / 0.5
        v136 = 1
    elseif v135 < 1 then
        v137 = (v135 - 0.5) / 0.5
        v136 = 1 - v137
    else
        v138 = v135 / 1
        v137 = 1
    end
    v_u_13:AdjustWeight(v136)
    v_u_16:AdjustWeight(v137)
    v_u_13:AdjustSpeed(v138)
    v_u_16:AdjustSpeed(v138)
    v_u_87 = p134
end
function setAnimationSpeed(p140) -- name: setAnimationSpeed
    -- upvalues: (ref) v_u_86, (copy) v_u_139, (ref) v_u_87, (ref) v_u_13
    if v_u_86 == "walk" then
        v_u_139(p140)
    elseif p140 ~= v_u_87 then
        v_u_87 = p140
        v_u_13:AdjustSpeed(v_u_87)
    end
end
function keyFrameReachedFunc(p141) -- name: keyFrameReachedFunc
    -- upvalues: (ref) v_u_86, (ref) v_u_16, (ref) v_u_13, (copy) v_u_22, (ref) v_u_92, (ref) v_u_87, (copy) v_u_2
    if p141 == "End" then
        if v_u_86 == "walk" then
            if v_u_16.Looped ~= true then
                v_u_16.TimePosition = 0
            end
            if v_u_13.Looped ~= true then
                v_u_13.TimePosition = 0
                return
            end
        else
            local v142 = v_u_86
            local v143 = v_u_22[v142] ~= nil and v_u_22[v142] == false and "idle" or v142
            if v_u_92 then
                if v_u_13.Looped then
                    return
                end
                v143 = "idle"
                v_u_92 = false
            end
            local v144 = v_u_87
            playAnimation(v143, 0.15, v_u_2)
            setAnimationSpeed(v144)
        end
    end
end
function rollAnimation(p145) -- name: rollAnimation
    -- upvalues: (copy) v_u_20
    local v146 = math.random(1, v_u_20[p145].totalWeight)
    local v147 = 1
    while v_u_20[p145][v147].weight < v146 do
        v146 = v146 - v_u_20[p145][v147].weight
        v147 = v147 + 1
    end
    return v147
end
local function v_u_153(p148, p149, p150, p151) -- name: switchToAnim
    -- upvalues: (ref) v_u_91, (ref) v_u_13, (ref) v_u_16, (ref) v_u_88, (ref) v_u_87, (ref) v_u_86, (ref) v_u_14, (copy) v_u_20, (ref) v_u_18
    if p148 ~= v_u_91 then
        if v_u_13 ~= nil then
            v_u_13:Stop(p150)
            v_u_13:Destroy()
        end
        if v_u_16 ~= nil then
            v_u_16:Stop(p150)
            v_u_16:Destroy()
            v_u_16 = nil
            v_u_88 = nil
        end
        v_u_87 = 1
        v_u_13 = p151:LoadAnimation(p148)
        v_u_13.Priority = Enum.AnimationPriority.Core
        v_u_13:Play(p150)
        v_u_86 = p149
        v_u_91 = p148
        if v_u_14 ~= nil then
            v_u_14:disconnect()
        end
        v_u_14 = v_u_13.KeyframeReached:connect(keyFrameReachedFunc)
        if p149 == "walk" then
            local v152 = rollAnimation("run")
            v_u_88 = v_u_20.run[v152].anim
            v_u_16 = p151:LoadAnimation(v_u_88)
            v_u_16.Priority = Enum.AnimationPriority.Core
            v_u_16:Play(p150)
            if v_u_18 ~= nil then
                v_u_18:disconnect()
            end
            v_u_18 = v_u_16.KeyframeReached:connect(keyFrameReachedFunc)
        end
    end
end
function playAnimation(p154, p155, p156) -- name: playAnimation
    -- upvalues: (copy) v_u_20, (copy) v_u_153, (ref) v_u_92
    local v157 = rollAnimation(p154)
    v_u_153(v_u_20[p154][v157].anim, p154, p155, p156)
    v_u_92 = false
end
function playEmote(p158, p159, p160) -- name: playEmote
    -- upvalues: (copy) v_u_153, (ref) v_u_92
    v_u_153(p158, p158.Name, p159, p160)
    v_u_92 = true
end
local v_u_161 = ""
local v_u_162 = nil
local v_u_163 = nil
local v_u_164 = nil
function toolKeyFrameReachedFunc(p165) -- name: toolKeyFrameReachedFunc
    -- upvalues: (ref) v_u_161, (copy) v_u_2
    if p165 == "End" then
        playToolAnimation(v_u_161, 0, v_u_2)
    end
end
function playToolAnimation(p166, p167, p168, p169) -- name: playToolAnimation
    -- upvalues: (copy) v_u_20, (ref) v_u_163, (ref) v_u_162, (ref) v_u_161, (ref) v_u_164
    local v170 = rollAnimation(p166)
    local v171 = v_u_20[p166][v170].anim
    if v_u_163 ~= v171 then
        if v_u_162 ~= nil then
            v_u_162:Stop()
            v_u_162:Destroy()
            p167 = 0
        end
        v_u_162 = p168:LoadAnimation(v171)
        if p169 then
            v_u_162.Priority = p169
        end
        v_u_162:Play(p167)
        v_u_161 = p166
        v_u_163 = v171
        v_u_164 = v_u_162.KeyframeReached:connect(toolKeyFrameReachedFunc)
    end
end
function stopToolAnimations() -- name: stopToolAnimations
    -- upvalues: (ref) v_u_161, (ref) v_u_164, (ref) v_u_163, (ref) v_u_162
    local v172 = v_u_161
    if v_u_164 ~= nil then
        v_u_164:disconnect()
    end
    v_u_161 = ""
    v_u_163 = nil
    if v_u_162 ~= nil then
        v_u_162:Stop()
        v_u_162:Destroy()
        v_u_162 = nil
    end
    return v172
end
function onRunning(p173) -- name: onRunning
    -- upvalues: (ref) v_u_90, (copy) v_u_2, (ref) v_u_89, (ref) v_u_92, (ref) v_u_3, (copy) v_u_22, (ref) v_u_86
    local v174 = getHeightScale()
    if v_u_90 ~= nil and v_u_2.EvaluateStateMachine == false then
        local v175 = v_u_2.RootPart
        local v176 = v_u_90.SensedPart
        if v176 then
            local v177 = v176:GetVelocityAtPosition(v_u_90.HitFrame.Position)
            local v178 = v175.AssemblyLinearVelocity
            local v179 = v178.X - v177.X
            local v180 = v178.Z - v177.Z
            local v181 = Vector3.new(v179, 0, v180).Magnitude
            local v182 = v_u_89.MovingDirection.Magnitude
            if v182 < 0.1 then
                v181 = 0
                v182 = 0
            elseif v182 > 1 then
                v182 = 1
            end
            p173 = v181 * v182
        end
    end
    local v183 = v_u_92
    if v183 then
        v183 = v_u_2.MoveDirection == Vector3.new(0, 0, 0)
    end
    if (v183 and (v_u_2.WalkSpeed / v174 or 0.75) or 0.75) * v174 < p173 then
        playAnimation("walk", 0.2, v_u_2)
        setAnimationSpeed(p173 / 16)
        v_u_3 = "Running"
    elseif v_u_22[v_u_86] == nil and not v_u_92 then
        playAnimation("idle", 0.2, v_u_2)
        v_u_3 = "Standing"
    end
end
function onDied() -- name: onDied
    -- upvalues: (ref) v_u_3
    v_u_3 = "Dead"
end
function onJumping() -- name: onJumping
    -- upvalues: (copy) v_u_2, (ref) v_u_99, (ref) v_u_3
    playAnimation("jump", 0.1, v_u_2)
    v_u_99 = 0.31
    v_u_3 = "Jumping"
end
function onClimbing(p184) -- name: onClimbing
    -- upvalues: (copy) v_u_2, (ref) v_u_3
    local v185 = p184 / getHeightScale()
    playAnimation("climb", 0.1, v_u_2)
    setAnimationSpeed(v185 / 5)
    v_u_3 = "Climbing"
end
function onGettingUp() -- name: onGettingUp
    -- upvalues: (ref) v_u_3
    v_u_3 = "GettingUp"
end
function onFreeFall() -- name: onFreeFall
    -- upvalues: (ref) v_u_99, (copy) v_u_2, (ref) v_u_3
    if v_u_99 <= 0 then
        playAnimation("fall", 0.2, v_u_2)
    end
    v_u_3 = "FreeFall"
end
function onFallingDown() -- name: onFallingDown
    -- upvalues: (ref) v_u_3
    v_u_3 = "FallingDown"
end
function onSeated() -- name: onSeated
    -- upvalues: (ref) v_u_3
    v_u_3 = "Seated"
end
function onPlatformStanding() -- name: onPlatformStanding
    -- upvalues: (ref) v_u_3
    v_u_3 = "PlatformStanding"
end
function onSwimming(p186) -- name: onSwimming
    -- upvalues: (copy) v_u_2, (ref) v_u_3
    local v187 = p186 / getHeightScale()
    if v187 > 1 then
        playAnimation("swim", 0.4, v_u_2)
        setAnimationSpeed(v187 / 10)
        v_u_3 = "Swimming"
    else
        playAnimation("swimidle", 0.4, v_u_2)
        v_u_3 = "Standing"
    end
end
function animateTool() -- name: animateTool
    -- upvalues: (ref) v_u_97, (copy) v_u_2
    if v_u_97 == "None" then
        playToolAnimation("toolnone", 0.1, v_u_2, Enum.AnimationPriority.Idle)
        return
    elseif v_u_97 == "Slash" then
        playToolAnimation("toolslash", 0, v_u_2, Enum.AnimationPriority.Action)
        return
    elseif v_u_97 == "Lunge" then
        playToolAnimation("toollunge", 0, v_u_2, Enum.AnimationPriority.Action)
    end
end
function getToolAnim(p188) -- name: getToolAnim
    for _, v189 in ipairs(p188:GetChildren()) do
        if v189.Name ~= "toolanim" or v189.className ~= "StringValue" then
            continue
        end
        return v189
    end
    return nil
end
local v_u_190 = 0
function stepAnimate(p191) -- name: stepAnimate
    -- upvalues: (ref) v_u_190, (ref) v_u_99, (ref) v_u_3, (copy) v_u_2, (copy) v_u_1, (ref) v_u_97, (ref) v_u_98, (ref) v_u_163
    local v192 = p191 - v_u_190
    v_u_190 = p191
    if v_u_99 > 0 then
        v_u_99 = v_u_99 - v192
    end
    if v_u_3 == "FreeFall" and v_u_99 <= 0 then
        playAnimation("fall", 0.2, v_u_2)
    else
        if v_u_3 == "Seated" then
            playAnimation("sit", 0.5, v_u_2)
            return
        end
        if v_u_3 == "Running" then
            playAnimation("walk", 0.2, v_u_2)
        elseif v_u_3 == "Dead" or (v_u_3 == "GettingUp" or (v_u_3 == "FallingDown" or (v_u_3 == "Seated" or v_u_3 == "PlatformStanding"))) then
            stopAllAnimations()
        end
    end
    local v193 = v_u_1:FindFirstChildOfClass("Tool")
    if v193 and v193:FindFirstChild("Handle") then
        local v194 = getToolAnim(v193)
        if v194 then
            v_u_97 = v194.Value
            v194.Parent = nil
            v_u_98 = p191 + 0.3
        end
        if v_u_98 < p191 then
            v_u_98 = 0
            v_u_97 = "None"
        end
        animateTool()
    else
        stopToolAnimations()
        v_u_97 = "None"
        v_u_163 = nil
        v_u_98 = 0
    end
end
v_u_2.Died:connect(onDied)
v_u_2.Running:connect(onRunning)
v_u_2.Jumping:connect(onJumping)
v_u_2.Climbing:connect(onClimbing)
v_u_2.GettingUp:connect(onGettingUp)
v_u_2.FreeFalling:connect(onFreeFall)
v_u_2.FallingDown:connect(onFallingDown)
v_u_2.Seated:connect(onSeated)
v_u_2.PlatformStanding:connect(onPlatformStanding)
v_u_2.Swimming:connect(onSwimming)
if not v9 then
    game:GetService("Players").LocalPlayer.Chatted:connect(function(p195)
        -- upvalues: (ref) v_u_3, (copy) v_u_22, (copy) v_u_2
        local v196 = ""
        if string.sub(p195, 1, 3) == "/e " then
            v196 = string.sub(p195, 4)
        elseif string.sub(p195, 1, 7) == "/emote " then
            v196 = string.sub(p195, 8)
        end
        if v_u_3 == "Standing" and v_u_22[v196] ~= nil then
            playAnimation(v196, 0.1, v_u_2)
        end
    end)
end
script:WaitForChild("PlayEmote").OnInvoke = function(p197)
    -- upvalues: (ref) v_u_3, (copy) v_u_22, (copy) v_u_2, (ref) v_u_13
    if v_u_3 == "Standing" then
        if v_u_22[p197] ~= nil then
            playAnimation(p197, 0.1, v_u_2)
            return true, v_u_13
        end
        if typeof(p197) ~= "Instance" or not p197:IsA("Animation") then
            return false
        end
        playEmote(p197, 0.1, v_u_2)
        return true, v_u_13
    end
end
if v_u_1.Parent ~= nil then
    playAnimation("idle", 0.1, v_u_2)
    local _ = "Standing"
end
while v_u_1.Parent ~= nil do
    local _, v198 = wait(0.1)
    stepAnimate(v198)
end
