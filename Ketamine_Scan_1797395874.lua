local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v_u_3 = {}
v_u_3.__index = v_u_3
local v_u_4 = shared.liar
v_u_3.commands = {
    ["state"] = function() -- name: state
        -- upvalues: (copy) v_u_4, (copy) v_u_1
        local v5 = v_u_4.controller("StateController")
        local v6 = v_u_4.interface("MenuInterface")
        local v7 = v5.round:get()
        local v8 = v5.profile:get()
        local v9 = v_u_1.LocalPlayer.PlayerGui:FindFirstChild("Gameplay")
        local v10 = {
            ["gameplay"] = v5.life:get(),
            ["menuActive"] = v6._active
        }
        local v11 = v9 and v9.Enabled
        if v11 then
            v11 = v9.Root.Hotbar.Inventory.Visible
        end
        v10.gameplayGui = v11
        local v12
        if v9 then
            v12 = v9.Root.Result.Visible
        else
            v12 = v9
        end
        v10.resultVisible = v12
        if v9 then
            v9 = #v9.Root.Hotbar.Notifications:GetChildren() - 1
        end
        v10.notifications = v9
        if v7 then
            v7 = v7.phase
        end
        v10.phase = v7
        if v8 then
            v8 = v8.money
        end
        v10.money = v8
        v10.loadout = v5.loadout:get()
        v10.usables = v_u_4.controller("InventoryController"):getAll()
        return v10
    end,
    ["pressPlay"] = function() -- name: pressPlay
        -- upvalues: (copy) v_u_4
        v_u_4.interface("MenuInterface"):_onPlay()
        return true
    end,
    ["openPanel"] = function(p13) -- name: openPanel
        -- upvalues: (copy) v_u_4
        local v14 = v_u_4.interface("MenuInterface")
        if p13 == "close" then
            v14:_closeOverlay()
            return true
        else
            if p13 == "profile" then
                v14:_openOverlay(v14.profile, v14:_profileView())
            else
                v14:_openOverlay(p13 == "settings" and v14.settings or v14.shop)
            end
            return true
        end
    end,
    ["press"] = function(p15, p16) -- name: press
        -- upvalues: (copy) v_u_4
        local v_u_17 = v_u_4.controller("KeybindController"):findKeybind(p15)
        if not v_u_17 then
            return false
        end
        v_u_17:activate()
        task.delay(p16 or 0.05, function()
            -- upvalues: (copy) v_u_17
            v_u_17:deactivate()
        end)
        return true
    end,
    ["inputDebug"] = function() -- name: inputDebug
        -- upvalues: (copy) v_u_4, (copy) v_u_1
        local v18 = {}
        for v19 in v_u_4.controller("KeybindController").keybinds do
            table.insert(v18, v19)
        end
        table.sort(v18)
        local v20 = v_u_4.interface("MobileInterface")
        local v21 = require
        local v22
        if v20 then
            v22 = v_u_1.LocalPlayer.PlayerScripts.Client.Interfaces.Hud.MobileInterface.Library
        else
            v22 = v20
        end
        local v23 = v21(v22)
        local v24 = {
            ["keybinds"] = table.concat(v18, ",")
        }
        local v25
        if v20 then
            v25 = v20._playing
        else
            v25 = v20
        end
        v24.playing = v25
        v24.canUse = v_u_4.controller("LoadoutController"):canUseEquipped()
        local v26 = v23["tool/action"]
        if v26 then
            local v27 = v23["tool/action"].visible
            v26 = type(v27)
        end
        v24.hasVisible = v26
        local v28 = v20 and v20:findButton("tool/action")
        if v28 then
            v28 = v20:findButton("tool/action").instance.Visible
        end
        v24.toolActionVisible = v28
        return v24
    end,
    ["hammerState"] = function() -- name: hammerState
        -- upvalues: (copy) v_u_1, (copy) v_u_4
        local v29 = v_u_1.LocalPlayer.PlayerScripts.Client.Controllers.Tools.WeaponController.Hammer
        local v30 = workspace:FindFirstChild("BarricadeGhost")
        local v31 = {
            ["state"] = require(v29).state(),
            ["ghost"] = v30 ~= nil
        }
        if v30 then
            v30 = v30:GetPivot().Position
        end
        v31.ghostPosition = v30
        v31.action = v_u_4.controller("LoadoutController"):getEquippedAction()
        return v31
    end,
    ["buffs"] = function() -- name: buffs
        -- upvalues: (copy) v_u_4
        local v32 = v_u_4.controller("MovementController")
        return {
            ["speed"] = v32:hasBuff("SpeedBoost"),
            ["stamina"] = v32:hasBuff("InfiniteStamina")
        }
    end,
    ["tabletState"] = function() -- name: tabletState
        -- upvalues: (copy) v_u_4, (copy) v_u_1
        local v33 = v_u_4.controller("TabletController")
        local v34 = v_u_4.controller("LoadoutController")
        local v35 = v_u_1.LocalPlayer.PlayerGui:FindFirstChild("Tablet")
        local v36 = v33._cameras[v33._index]
        local v37 = {
            ["open"] = v33:isOpen()
        }
        local v38
        if v35 then
            v38 = v35.Enabled
        else
            v38 = v35
        end
        v37.guiEnabled = v38
        local v39
        if v35 then
            v39 = v35.Boot.Visible
        else
            v39 = v35
        end
        v37.bootVisible = v39
        v37.index = v33._index
        v37.cameras = #v33._cameras
        local v40
        if v36 then
            v40 = v36.name
        else
            v40 = v36
        end
        v37.cameraName = v40
        if v36 then
            v36 = workspace.CurrentCamera.CFrame.Position:FuzzyEq(v36.cframe.Position, 0.01)
        end
        v37.cameraAtCam = v36
        v37.detected = v33._detected
        local v41 = v33._readyAt - os.clock()
        v37.cooldown = math.max(0, v41)
        local v42 = v35 and v35.Feed.Bar:FindFirstChildWhichIsA("TextButton", false)
        if v42 then
            v42 = v35.Feed.Bar:FindFirstChild("TextButton")
            if v42 then
                v42 = nil
            end
        end
        v37.pingText = v42
        local v43 = v35 and v35.Feed:FindFirstChildWhichIsA("TextLabel")
        if v43 then
            v43 = v35.Feed:FindFirstChildWhichIsA("TextLabel").Text
        end
        v37.status = v43
        v37.action = v34:getEquippedAction()
        v37.canUse = v34:canUseEquipped()
        return v37
    end,
    ["pushState"] = function() -- name: pushState
        -- upvalues: (copy) v_u_4
        local v44 = v_u_4.controller("PushController")
        local v45, v46 = v44:getCooldown()
        local v47 = v_u_4.controller("KeybindController")
        local v48 = {
            ["remaining"] = v45,
            ["total"] = v46,
            ["knocked"] = v44:isKnocked()
        }
        local v49 = v_u_4.controller("CameraController").view
        if v49 then
            v49 = v_u_4.controller("CameraController").view.name
        end
        v48.view = v49
        local v50 = v47:findKeybind("tool/slot/1")
        if v50 then
            v50 = v50.enabled
        end
        v48.slot1 = v50
        local v51 = v47:findKeybind("movement/sliding")
        if v51 then
            v51 = v51.enabled
        end
        v48.sliding = v51
        local v52 = v47:findKeybind("camera/perspective")
        if v52 then
            v52 = v52.enabled
        end
        v48.perspective = v52
        local v53 = v47:findKeybind("action/push")
        if v53 then
            v53 = v53.enabled
        end
        v48.pushKey = v53
        return v48
    end,
    ["menuText"] = function() -- name: menuText
        -- upvalues: (copy) v_u_4
        local v54 = v_u_4.interface("MenuInterface")
        local v55 = v54.base
        return {
            ["play"] = v55.Play.Label.Text,
            ["level"] = v55.Profile:FindFirstChild("Level", true).Text,
            ["progress"] = v55.Profile:FindFirstChild("Progress", true).Text,
            ["username"] = v55.Profile:FindFirstChild("Username", true).Text,
            ["guiEnabled"] = v54.gui.Enabled,
            ["effects"] = v54.effects.Enabled,
            ["camera"] = workspace.CurrentCamera.CameraType.Name
        }
    end,
    ["purchase"] = function(p56) -- name: purchase
        -- upvalues: (copy) v_u_4
        return { v_u_4.controller("ShopController"):purchase(p56) }
    end,
    ["equipClass"] = function(p57) -- name: equipClass
        -- upvalues: (copy) v_u_4
        return { v_u_4.controller("ShopController"):equipClass(p57) }
    end,
    ["useEquipped"] = function(p58) -- name: useEquipped
        -- upvalues: (copy) v_u_4
        local v59 = v_u_4.controller("LoadoutController")
        if p58 then
            v59:EquipSlot(p58)
        end
        v59:useEquipped()
        return v59.slots
    end,
    ["exitResults"] = function() -- name: exitResults
        -- upvalues: (copy) v_u_3
        return v_u_3.lastExit
    end
}
function v_u_3.new() -- name: new
    -- upvalues: (copy) v_u_3
    local v60 = v_u_3
    return setmetatable({}, v60)
end
function v_u_3.init(_) -- name: init
    -- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_1, (copy) v_u_4
    if v_u_2:IsStudio() then
        local v61 = Instance.new("BindableFunction")
        v61.Name = "ClientHooks"
        function v61.OnInvoke(p62, ...)
            -- upvalues: (ref) v_u_3
            local v63 = v_u_3.commands[p62]
            if v63 then
                return pcall(v63, ...)
            else
                return false, "unknown command"
            end
        end
        v61.Parent = v_u_1.LocalPlayer:WaitForChild("PlayerScripts")
        v_u_4.controller("DoorController").exitResult:connect(function(p64, p65)
            -- upvalues: (ref) v_u_3
            v_u_3.lastExit = {
                ["ok"] = p64,
                ["reason"] = p65
            }
        end)
    end
end
return v_u_3
