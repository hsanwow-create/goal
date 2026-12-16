local v_u_1 = game:GetService("CollectionService")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("Players")
local v_u_4 = game:GetService("RunService")
local v_u_5 = {}
v_u_5.__index = v_u_5
local v_u_6 = shared.liar
local v_u_7 = v_u_6.lib("signal")
local v_u_8 = v_u_6.lib("network")
local v_u_9 = v_u_6.cfg("Push")
local v_u_10 = v_u_3.LocalPlayer
function v_u_5.new() -- name: new
    -- upvalues: (copy) v_u_5, (copy) v_u_7, (copy) v_u_9, (copy) v_u_2
    local v11 = v_u_5
    local v12 = setmetatable({}, v11)
    v12.cooldownChanged = v_u_7.new()
    v12.result = v_u_7.new()
    v12._readyAt = 0
    v12._total = v_u_9.cooldown
    v12._knocked = false
    local v13 = {}
    local v14 = v_u_9.animations.thirdPerson
    local v15
    if v14 then
        v15 = Instance.new("Animation")
        v15.AnimationId = v14
    else
        v15 = nil
    end
    v13.thirdPerson = v15
    v13.viewmodel = v_u_2.Assets.Animations.Player.Viewmodel.Push
    local v16 = v_u_9.animations.knocked
    local v17
    if v16 then
        v17 = Instance.new("Animation")
        v17.AnimationId = v16
    else
        v17 = nil
    end
    v13.knocked = v17
    v12._anims = v13
    return v12
end
function v_u_5._modifiers(p18) -- name: _modifiers
    -- upvalues: (copy) v_u_9
    local v19 = p18._state.loadout:get()
    return v19 and (v19.modifiers and v19.modifiers.push) or v_u_9.defaultModifiers
end
function v_u_5._setCooldown(p_u_20, p21) -- name: _setCooldown
    p_u_20._total = math.max(p21, 0.01)
    p_u_20._readyAt = os.clock() + p21
    if not p_u_20._ticking then
        p_u_20._ticking = true
        task.spawn(function()
            -- upvalues: (copy) p_u_20
            while true do
                local v22 = p_u_20._readyAt - os.clock()
                local v23 = math.max(0, v22)
                p_u_20.cooldownChanged:fire(v23, p_u_20._total)
                if v23 <= 0 then
                    break
                end
                task.wait(0.1)
            end
            p_u_20._ticking = false
        end)
    end
end
function v_u_5.getCooldown(p24) -- name: getCooldown
    local v25 = p24._readyAt - os.clock()
    return math.max(0, v25), p24._total
end
function v_u_5._animator(_, p26) -- name: _animator
    if p26 then
        p26 = p26:FindFirstChildOfClass("Humanoid")
    end
    if p26 then
        p26 = p26:FindFirstChildOfClass("Animator")
    end
    return p26
end
function v_u_5._play(p27, p28, p29, p30) -- name: _play
    -- upvalues: (copy) v_u_9
    local v31 = p27:_animator(p28)
    if not (v31 and p29) then
        return nil
    end
    local v32 = v31:LoadAnimation(p29)
    v32.Priority = v_u_9.animationPriority
    v32.Looped = p30 or false
    v32:Play(0.05)
    return v32
end
local function v_u_37() -- name: candidates
    -- upvalues: (copy) v_u_3, (copy) v_u_10, (copy) v_u_1
    local v33 = {}
    for _, v34 in v_u_3:GetPlayers() do
        if v34 == v_u_10 or not v34.Character then
            continue
        end
        local v35 = v34.Character
        table.insert(v33, v35)
    end
    for _, v36 in v_u_1:GetTagged("Pushable") do
        table.insert(v33, v36)
    end
    return v33
end
local function v_u_41(p38) -- name: modelOf
    local v39 = p38:FindFirstAncestorOfClass("Model")
    while v39 and not v39:FindFirstChildOfClass("Humanoid") do
        local v40 = v39.Parent
        if v40 then
            v39 = v39.Parent:FindFirstAncestorOfClass("Model")
        else
            v39 = v40
        end
    end
    return v39
end
function v_u_5._drawHitbox(_, p42, p43, p44) -- name: _drawHitbox
    -- upvalues: (copy) v_u_9, (copy) v_u_4
    if v_u_9.hitbox.debug and v_u_4:IsStudio() then
        local v_u_45 = Instance.new("Part")
        v_u_45.Name = "PushHitbox"
        v_u_45.Anchored = true
        v_u_45.CanCollide = false
        v_u_45.CanQuery = false
        v_u_45.CanTouch = false
        v_u_45.CastShadow = false
        v_u_45.Material = Enum.Material.ForceField
        v_u_45.Color = p44 and Color3.fromRGB(46, 213, 67) or Color3.fromRGB(255, 45, 45)
        v_u_45.Transparency = 0.3
        v_u_45.CFrame = p42
        v_u_45.Size = p43
        v_u_45.Parent = workspace.CurrentCamera
        task.delay(v_u_9.hitbox.debugTime, function()
            -- upvalues: (copy) v_u_45
            v_u_45:Destroy()
        end)
    end
end
function v_u_5._hitbox(p46, p47) -- name: _hitbox
    -- upvalues: (copy) v_u_9, (copy) v_u_37, (copy) v_u_41
    local v48 = workspace.CurrentCamera.CFrame.LookVector
    local v49 = v48.X
    local v50 = v48.Z
    local v51 = Vector3.new(v49, 0, v50)
    local v52 = v51.Magnitude > 0 and v51.Unit
    if not v52 then
        local v53 = p47.CFrame.LookVector.X
        local v54 = p47.CFrame.LookVector.Z
        v52 = Vector3.new(v53, 0, v54).Unit
    end
    local v55 = p47.Position + v52 * v_u_9.hitbox.offset
    local v56 = CFrame.lookAt(v55, v55 + v52)
    local v57 = v_u_9.hitbox.size
    local v58 = OverlapParams.new()
    v58.FilterType = Enum.RaycastFilterType.Include
    v58.FilterDescendantsInstances = v_u_37()
    local v59 = (1 / 0)
    local v60 = nil
    for _, v61 in workspace:GetPartBoundsInBox(v56, v57, v58) do
        local v62 = v_u_41(v61)
        local v63
        if v62 then
            v63 = v62:FindFirstChild("HumanoidRootPart")
        else
            v63 = v62
        end
        if not v63 or v62:GetAttribute("Knocked") == true then
            continue
        end
        local v64 = (v63.Position - p47.Position).Magnitude
        if v64 >= v59 then
            continue
        end
        v60 = v62
        v59 = v64
    end
    p46:_drawHitbox(v56, v57, v60 ~= nil)
    return v60
end
function v_u_5.push(p_u_65) -- name: push
    -- upvalues: (copy) v_u_10, (copy) v_u_9, (copy) v_u_8
    if p_u_65._state.life:get() == "playing" then
        if p_u_65._knocked then
            return
        elseif os.clock() < p_u_65._readyAt then
            p_u_65.result:fire(false, "cooldown")
            return
        else
            local v66 = v_u_10.Character
            local v67
            if v66 then
                v67 = v66:FindFirstChild("HumanoidRootPart")
            else
                v67 = v66
            end
            if v67 then
                p_u_65:_setCooldown(v_u_9.cooldown * p_u_65:_modifiers().cooldown)
                p_u_65:_play(v66, p_u_65._anims.thirdPerson)
                p_u_65._viewmodels:playAction("main", p_u_65._anims.viewmodel, v_u_9.animationPriority)
                local v_u_68 = p_u_65:_hitbox(v67)
                if v_u_68 then
                    task.spawn(function()
                        -- upvalues: (ref) v_u_8, (copy) v_u_68, (copy) p_u_65
                        local v69, v70, v71 = v_u_8:request("action/push"):invoke(v_u_68)
                        if v69 and type(v71) == "number" then
                            p_u_65:_setCooldown(v71)
                        elseif v70 == "cooldown" and type(v71) == "number" then
                            p_u_65:_setCooldown(v71)
                        end
                        p_u_65.result:fire(v69 == true, v70)
                    end)
                else
                    p_u_65.result:fire(false, "miss")
                end
            else
                return
            end
        end
    else
        return
    end
end
function v_u_5._setKnocked(p72, p73) -- name: _setKnocked
    -- upvalues: (copy) v_u_10
    if p72._knocked == p73 then
        return
    else
        p72._knocked = p73
        local v74 = {
            "movement/sprinting",
            "movement/sliding",
            "tool/action",
            "action/push",
            "camera/perspective"
        }
        local v75 = "tool/slot/" .. 1
        table.insert(v74, v75)
        local v76 = "tool/slot/" .. 2
        table.insert(v74, v76)
        local v77 = "tool/slot/" .. 3
        table.insert(v74, v77)
        local v78 = "tool/slot/" .. 4
        table.insert(v74, v78)
        local v79 = "tool/slot/" .. 5
        table.insert(v74, v79)
        local v80 = "tool/slot/" .. 6
        table.insert(v74, v80)
        local v81 = "tool/slot/" .. 7
        table.insert(v74, v81)
        local v82 = "tool/slot/" .. 8
        table.insert(v74, v82)
        local v83 = "tool/slot/" .. 9
        table.insert(v74, v83)
        for _, v84 in v74 do
            local v85 = p72._keybinds:findKeybind(v84)
            if not v85 then
                continue
            end
            if p73 then
                v85:deactivate()
            end
            v85:toggle(not p73)
        end
        local v86 = p72._state.life:get() == "playing"
        if p73 then
            p72._movement:StopSprint()
            p72._movement:StopSlide()
            p72._loadout:_equipHands()
            if v86 then
                p72._camera:setView("third")
                p72._camera.firstPersonExited:fire()
            end
            p72._knockedTrack = p72:_play(v_u_10.Character, p72._anims.knocked, true)
        else
            if p72._knockedTrack then
                p72._knockedTrack:Stop(0.2)
                p72._knockedTrack = nil
            end
            if v86 then
                p72._camera:setView("first")
            end
        end
    end
end
function v_u_5._watchCharacter(p_u_87, p_u_88) -- name: _watchCharacter
    p_u_87:_setKnocked(p_u_88:GetAttribute("Knocked") == true)
    p_u_88:GetAttributeChangedSignal("Knocked"):Connect(function()
        -- upvalues: (copy) p_u_87, (copy) p_u_88
        p_u_87:_setKnocked(p_u_88:GetAttribute("Knocked") == true)
    end)
end
function v_u_5.isKnocked(p89) -- name: isKnocked
    return p89._knocked
end
function v_u_5.init(p_u_90) -- name: init
    -- upvalues: (copy) v_u_6
    p_u_90._state = v_u_6.controller("StateController")
    p_u_90._keybinds = v_u_6.controller("KeybindController")
    p_u_90._movement = v_u_6.controller("MovementController")
    p_u_90._viewmodels = v_u_6.controller("ViewmodelController")
    p_u_90._camera = v_u_6.controller("CameraController")
    p_u_90._loadout = v_u_6.controller("LoadoutController")
    p_u_90._keybinds:on("action/push", function()
        -- upvalues: (copy) p_u_90
        p_u_90:push()
    end)
    local v91 = v_u_6.controller("CharacterController")
    v91.characterAdded:connect(function(p92)
        -- upvalues: (copy) p_u_90
        p_u_90:_setKnocked(false)
        p_u_90:_watchCharacter(p92)
    end)
    local v93 = v91:getCharacter()
    if v93 then
        p_u_90:_watchCharacter(v93)
    end
end
return v_u_5
