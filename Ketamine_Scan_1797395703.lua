local v1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v_u_3 = game:GetService("Workspace")
local v_u_4 = {}
v_u_4.__index = v_u_4
local v_u_5 = shared.liar
local v_u_6 = v_u_5.lib("network")
local v_u_7 = v_u_5.cfg("Tablet")
local v_u_8 = nil
local v_u_9 = v1.LocalPlayer
function v_u_4.new() -- name: new
    -- upvalues: (copy) v_u_4
    local v10 = v_u_4
    local v11 = setmetatable({}, v10)
    v11._open = false
    v11._session = 0
    v11._cameras = {}
    v11._index = 1
    v11._readyAt = 0
    v11._detected = false
    return v11
end
function v_u_4.isOpen(p12) -- name: isOpen
    return p12._open
end
function v_u_4._readCameras(_) -- name: _readCameras
    -- upvalues: (copy) v_u_3
    local v13 = v_u_3:FindFirstChild("Map")
    if v13 then
        v13 = v13:FindFirstChild("Cameras")
    end
    local v14 = {}
    for v15 = 1, v13 and (v13:GetAttribute("CamCount") or 0) or 0 do
        local v16 = v13:GetAttribute("Cam" .. v15)
        if typeof(v16) ~= "CFrame" then
            continue
        end
        local v17 = {
            ["name"] = v13:GetAttribute("Cam" .. v15 .. "Name") or "CAM-" .. v15,
            ["cframe"] = v16
        }
        table.insert(v14, v17)
    end
    return v14
end
function v_u_4._select(p18, p19) -- name: _select
    -- upvalues: (copy) v_u_9
    if p18._open and #p18._cameras ~= 0 then
        p18._index = (p19 - 1) % #p18._cameras + 1
        local v_u_20 = p18._cameras[p18._index]
        p18._ui:setCamera(p18._index, v_u_20.name, #p18._cameras)
        p18:_checkMonster()
        task.spawn(function()
            -- upvalues: (ref) v_u_9, (copy) v_u_20
            local v21 = v_u_9.RequestStreamAroundAsync
            local v22 = v_u_9
            local v23 = v_u_20.cframe.Position
            pcall(v21, v22, v23, 2)
        end)
    end
end
function v_u_4._checkMonster(p24) -- name: _checkMonster
    -- upvalues: (copy) v_u_3, (copy) v_u_7, (copy) v_u_9
    local v25 = p24._cameras[p24._index]
    local v26 = v_u_3:FindFirstChild("Monster")
    local v27 = false
    if v25 and v26 then
        local v28 = v25.cframe.Position
        local v29 = v25.cframe.LookVector
        local v30 = v_u_7.detection.fov / 2
        local v31 = math.rad(v30)
        local v32 = math.cos(v31)
        for _, v33 in v26:GetChildren() do
            local v34 = v33:IsA("Model")
            if v34 then
                v34 = v33:FindFirstChild("HumanoidRootPart") or v33.PrimaryPart
            end
            if not v34 then
                continue
            end
            local v35 = v34.Position - v28
            if v35.Magnitude > v_u_7.detection.range or v32 > v35.Unit:Dot(v29) then
                continue
            end
            p24._rayParams.FilterDescendantsInstances = { v33, v_u_9.Character, v_u_3:FindFirstChild("Map").Hitboxes }
            if v_u_3:Raycast(v28, v35, p24._rayParams) then
                continue
            end
            v27 = true
        end
    end
    if v27 ~= p24._detected then
        p24._detected = v27
        p24._ui:setDetected(v27)
    end
end
function v_u_4._ping(p_u_36) -- name: _ping
    -- upvalues: (copy) v_u_5, (copy) v_u_6
    if p_u_36._open then
        local v_u_37 = v_u_5.interface("NotificationInterface")
        local v38 = p_u_36._readyAt - os.clock()
        if v38 > 0 then
            v_u_37:notify("error", ("Ping ready in %ds"):format((math.ceil(v38))))
            return
        elseif p_u_36._detected then
            if not p_u_36._pinging then
                p_u_36._pinging = true
                task.spawn(function()
                    -- upvalues: (ref) v_u_6, (copy) p_u_36, (copy) v_u_37
                    local v39, v40, v41 = v_u_6:request("tablet/ping"):invoke(p_u_36._index)
                    p_u_36._pinging = false
                    if type(v41) == "number" and v41 > 0 then
                        p_u_36._readyAt = os.clock() + v41
                        local v42 = p_u_36
                        local v43
                        if v39 and v41 then
                            v43 = v41
                        else
                            local v44 = p_u_36._total or v41
                            v43 = math.max(v44, v41)
                        end
                        v42._total = v43
                    end
                    if v39 then
                        v_u_37:notify("success", "Entity highlighted", 3)
                        return
                    elseif v40 == "not_visible" then
                        v_u_37:notify("error", "Lost the entity")
                    elseif v40 == "cooldown" then
                        v_u_37:notify("error", ("Ping ready in %ds"):format((math.ceil(v41 or 0))))
                    end
                end)
            end
        else
            v_u_37:notify("error", "No entity on this camera")
            return
        end
    else
        return
    end
end
function v_u_4.open(p_u_45) -- name: open
    -- upvalues: (copy) v_u_9, (copy) v_u_5, (ref) v_u_8, (copy) v_u_3, (copy) v_u_2, (copy) v_u_7, (copy) v_u_6
    if p_u_45._open then
        return
    elseif p_u_45._state.life:get() == "playing" then
        if v_u_9.Character and v_u_9.Character:GetAttribute("Knocked") then
            return
        elseif p_u_45._loadout:getEquippedAction() == "tablet" then
            local v_u_46 = p_u_45:_readCameras()
            if #v_u_46 == 0 then
                v_u_5.interface("NotificationInterface"):notify("error", "No camera signal")
            else
                p_u_45._open = true
                p_u_45._session = p_u_45._session + 1
                local v_u_47 = p_u_45._session
                p_u_45._cameras = v_u_46
                p_u_45._detected = false
                v_u_9.CameraMinZoomDistance = 10
                v_u_8:setView("third")
                p_u_45._controls:Disable()
                p_u_45._movement:disable()
                local v48 = p_u_45._viewmodels:getViewmodel("main")
                if v48 then
                    v48:hide()
                end
                local v_u_49 = v_u_3.CurrentCamera
                p_u_45._savedCamera = {
                    ["cframe"] = v_u_49.CFrame,
                    ["fov"] = v_u_49.FieldOfView
                }
                v_u_2:BindToRenderStep("TabletCamera", Enum.RenderPriority.Camera.Value + 2, function()
                    -- upvalues: (copy) p_u_45, (copy) v_u_49, (ref) v_u_7
                    local v50 = p_u_45._cameras[p_u_45._index]
                    if v50 then
                        v_u_49.CFrame = v50.cframe
                        v_u_49.FieldOfView = v_u_7.fieldOfView
                    end
                end)
                local v51 = p_u_45._ui
                local v52 = {}
                for _, v53 in v_u_46 do
                    local v54 = v53.name
                    table.insert(v52, v54)
                end
                v51:setCameras(v52)
                p_u_45._ui:setDetected(false)
                p_u_45._ui:show()
                p_u_45:_select(p_u_45._index <= #v_u_46 and (p_u_45._index or 1) or 1)
                task.spawn(function()
                    -- upvalues: (ref) v_u_6, (copy) p_u_45, (ref) v_u_7
                    local v55 = v_u_6:request("tablet/cooldown"):invoke()
                    if type(v55) == "number" and v55 > 0 then
                        p_u_45._readyAt = os.clock() + v55
                        local v56 = p_u_45
                        local v57 = p_u_45._total or v_u_7.highlight.cooldown
                        v56._total = math.max(v57, v55)
                    end
                end)
                task.spawn(function()
                    -- upvalues: (ref) v_u_9, (ref) v_u_7, (copy) v_u_46, (copy) p_u_45
                    local v58 = v_u_9.DisplayName
                    local v59 = {}
                    for _, v60 in v_u_7.boot.lines do
                        local v61 = v60:gsub("%%s", v58, 1)
                        local v62 = #v_u_46
                        local v63 = v61:gsub("%%d", tostring(v62), 1)
                        table.insert(v59, v63)
                    end
                    p_u_45._ui:boot(v59, v_u_7.boot)
                end)
                task.spawn(function()
                    -- upvalues: (copy) p_u_45, (copy) v_u_47, (ref) v_u_7
                    local v64 = 0
                    while p_u_45._open and p_u_45._session == v_u_47 do
                        local v65 = p_u_45._readyAt - os.clock()
                        local v66 = math.max(0, v65)
                        p_u_45._ui:setCooldown(v66, p_u_45._total or v_u_7.highlight.cooldown)
                        v64 = v64 + 0.2
                        if v_u_7.detection.checkRate <= v64 then
                            p_u_45:_checkMonster()
                            v64 = 0
                        end
                        task.wait(0.2)
                    end
                end)
            end
        else
            return
        end
    else
        return
    end
end
function v_u_4.close(p67, _) -- name: close
    -- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_9, (ref) v_u_8
    if p67._open then
        p67._open = false
        p67._session = p67._session + 1
        v_u_2:UnbindFromRenderStep("TabletCamera")
        if p67._savedCamera then
            local v68 = v_u_3.CurrentCamera
            v68.CFrame = p67._savedCamera.cframe
            v68.FieldOfView = p67._savedCamera.fov
            p67._savedCamera = nil
        end
        p67._ui:hide()
        v_u_9.CameraMinZoomDistance = 0.5
        v_u_8:setView("first")
        local v69 = p67._viewmodels:getViewmodel("main")
        if v69 then
            v69:show()
        end
        p67._controls:Enable()
        local v70 = v_u_9.Character
        if p67._state.life:get() == "playing" and (v70 and not v70:GetAttribute("Knocked")) then
            p67._movement:enable()
        end
    end
end
function v_u_4.toggle(p71) -- name: toggle
    if p71._open then
        p71:close("toggle")
    else
        p71:open()
    end
end
function v_u_4.init(p_u_72) -- name: init
    -- upvalues: (copy) v_u_5, (ref) v_u_8, (copy) v_u_9, (copy) v_u_3
    p_u_72._state = v_u_5.controller("StateController")
    p_u_72._loadout = v_u_5.controller("LoadoutController")
    p_u_72._movement = v_u_5.controller("MovementController")
    p_u_72._viewmodels = v_u_5.controller("ViewmodelController")
    p_u_72._keybinds = v_u_5.controller("KeybindController")
    v_u_8 = v_u_5.controller("CameraController")
    p_u_72._rayParams = RaycastParams.new()
    p_u_72._rayParams.FilterType = Enum.RaycastFilterType.Exclude
    p_u_72._rayParams.RespectCanCollide = true
    p_u_72._controls = require(v_u_9:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetControls()
    p_u_72._keybinds:on("tool/action", function()
        -- upvalues: (copy) p_u_72
        if p_u_72._loadout:getEquippedAction() == "tablet" then
            p_u_72:toggle()
        end
    end)
    p_u_72._keybinds:on("tablet/next", function()
        -- upvalues: (copy) p_u_72
        if p_u_72._open then
            p_u_72:_select(p_u_72._index + 1)
        end
    end)
    p_u_72._keybinds:on("tablet/prev", function()
        -- upvalues: (copy) p_u_72
        if p_u_72._open then
            p_u_72:_select(p_u_72._index - 1)
        end
    end)
    p_u_72._keybinds:on("tablet/ping", function()
        -- upvalues: (copy) p_u_72
        p_u_72:_ping()
    end)
    p_u_72._keybinds:on("tablet/close", function()
        -- upvalues: (copy) p_u_72
        p_u_72:close("key")
    end)
    p_u_72._loadout.equippedChanged:connect(function()
        -- upvalues: (copy) p_u_72
        if p_u_72._loadout:getEquippedAction() ~= "tablet" then
            p_u_72:close("unequipped")
        end
    end)
    local v73 = v_u_5.controller("CharacterController")
    v73.characterDied:connect(function()
        -- upvalues: (copy) p_u_72
        p_u_72:close("died")
    end)
    v73.characterAdded:connect(function(p_u_74)
        -- upvalues: (copy) p_u_72
        p_u_72:close("respawn")
        p_u_74:GetAttributeChangedSignal("Knocked"):Connect(function()
            -- upvalues: (copy) p_u_74, (ref) p_u_72
            if p_u_74:GetAttribute("Knocked") then
                p_u_72:close("knocked")
            end
        end)
    end)
    if v73:getCharacter() then
        local v_u_75 = v73:getCharacter()
        v_u_75:GetAttributeChangedSignal("Knocked"):Connect(function()
            -- upvalues: (copy) v_u_75, (copy) p_u_72
            if v_u_75:GetAttribute("Knocked") then
                p_u_72:close("knocked")
            end
        end)
    end
    p_u_72._state.life:connect(function(p76)
        -- upvalues: (copy) p_u_72
        if p76 ~= "playing" then
            p_u_72:close("life")
        end
    end)
    v_u_3.ChildRemoved:Connect(function(p77)
        -- upvalues: (copy) p_u_72
        if p77.Name == "Map" then
            p_u_72:close("map")
        end
    end)
end
function v_u_4.run(p_u_78) -- name: run
    -- upvalues: (copy) v_u_5
    local v79 = v_u_5.interface("TabletInterface")
    p_u_78._ui = v79
    v79.closeRequested:connect(function()
        -- upvalues: (copy) p_u_78
        p_u_78:close("button")
    end)
    v79.nextRequested:connect(function()
        -- upvalues: (copy) p_u_78
        p_u_78:_select(p_u_78._index + 1)
    end)
    v79.prevRequested:connect(function()
        -- upvalues: (copy) p_u_78
        p_u_78:_select(p_u_78._index - 1)
    end)
    v79.selectRequested:connect(function(p80)
        -- upvalues: (copy) p_u_78
        p_u_78:_select(p80)
    end)
    v79.pingRequested:connect(function()
        -- upvalues: (copy) p_u_78
        p_u_78:_ping()
    end)
end
return v_u_4
