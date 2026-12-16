local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("UserInputService")
local v_u_5 = {}
v_u_5.__index = v_u_5
local v_u_6 = shared.liar
local v_u_7 = v_u_1.LocalPlayer
local v_u_8 = Enum.KeyCode.F2
local v_u_9 = Color3.fromRGB(255, 196, 64)
local v_u_10 = Color3.fromRGB(80, 80, 82)
function v_u_5.new() -- name: new
    -- upvalues: (copy) v_u_5
    local v11 = v_u_5
    return setmetatable({}, v11)
end
function v_u_5.run(p_u_12) -- name: run
    -- upvalues: (copy) v_u_7
    if v_u_7:GetAttribute("Admin") then
        task.spawn(p_u_12._enable, p_u_12)
    else
        local v_u_13 = nil
        v_u_13 = v_u_7:GetAttributeChangedSignal("Admin"):Connect(function()
            -- upvalues: (ref) v_u_7, (ref) v_u_13, (copy) p_u_12
            if v_u_7:GetAttribute("Admin") then
                v_u_13:Disconnect()
                task.spawn(p_u_12._enable, p_u_12)
            end
        end)
    end
end
function v_u_5._enable(p_u_14) -- name: _enable
    -- upvalues: (copy) v_u_7, (copy) v_u_6, (copy) v_u_1, (copy) v_u_4, (copy) v_u_8, (copy) v_u_2
    local v15 = v_u_7:WaitForChild("PlayerGui"):WaitForChild("AdminPanel", 30)
    if v15 and not p_u_14.gui then
        p_u_14.gui = v15
        p_u_14.window = v15.Window
        p_u_14.network = v_u_6.lib("network")
        p_u_14.catalog = v_u_6.cfg("Catalog")
        p_u_14.emotes = v_u_6.cfg("Emotes")
        p_u_14.bonuses = v_u_6.cfg("Bonuses")
        local v_u_16 = p_u_14.window
        p_u_14.status = v_u_16.Status
        p_u_14.playerList = v_u_16.Target.Players
        p_u_14.playerTemplate = p_u_14.playerList.PlayerTemplate
        p_u_14.playerTemplate.Parent = nil
        p_u_14.itemList = v_u_16.Give.Items
        p_u_14.itemTemplate = p_u_14.itemList.ItemTemplate
        p_u_14.itemTemplate.Parent = nil
        p_u_14.amount = v_u_16.Give.Amount
        v_u_16.Header.Close.Activated:Connect(function()
            -- upvalues: (copy) p_u_14
            p_u_14:toggle(false)
        end)
        v_u_16.Watch.Buttons.WatchTarget.Activated:Connect(function()
            -- upvalues: (copy) p_u_14, (ref) v_u_1
            local v17 = p_u_14.targetId
            if v17 then
                v17 = v_u_1:GetPlayerByUserId(p_u_14.targetId)
            end
            if v17 then
                p_u_14:watch(v17)
            end
        end)
        v_u_16.Watch.Buttons.WatchMonster.Activated:Connect(function()
            -- upvalues: (copy) p_u_14
            for _, v18 in p_u_14:_watchTargets() do
                if not v18.monster then
                    continue
                end
                p_u_14:watch(v18.key)
                return
            end
            p_u_14:_say("No monster on the map")
        end)
        v_u_16.Watch.Buttons.Stop.Activated:Connect(function()
            -- upvalues: (copy) p_u_14
            p_u_14:unwatch()
        end)
        local v_u_19 = v_u_16:FindFirstChild("Flare")
        if v_u_19 then
            v_u_19 = v_u_19.Buttons:FindFirstChild("Toggle")
        end
        if v_u_19 then
            local v_u_20 = v_u_1.LocalPlayer
            v_u_19.Text = v_u_20:GetAttribute("AdminFlare") and "ADMIN FLARE: ON" or "ADMIN FLARE: OFF"
            v_u_20:GetAttributeChangedSignal("AdminFlare"):Connect(function() -- name: renderFlare
                -- upvalues: (copy) v_u_19, (copy) v_u_20
                v_u_19.Text = v_u_20:GetAttribute("AdminFlare") and "ADMIN FLARE: ON" or "ADMIN FLARE: OFF"
            end)
            v_u_19.Activated:Connect(function()
                -- upvalues: (copy) v_u_20, (copy) p_u_14
                local v_u_21 = v_u_20:GetAttribute("AdminFlare") and "off" or "on"
                task.spawn(function()
                    -- upvalues: (ref) p_u_14, (copy) v_u_21
                    local v22, v23 = p_u_14.network:request("admin/flare"):invoke(v_u_21)
                    p_u_14:_say((tostring(v23 or (v22 and "Done" or "Error"))))
                end)
            end)
        end
        p_u_14.bar = v15.WatchBar
        p_u_14.bar.Visible = false
        p_u_14.bar.Stop.Activated:Connect(function()
            -- upvalues: (copy) p_u_14
            p_u_14:unwatch()
        end)
        p_u_14.bar.Next.Activated:Connect(function()
            -- upvalues: (copy) p_u_14
            p_u_14:_shift(1)
        end)
        p_u_14.bar.Prev.Activated:Connect(function()
            -- upvalues: (copy) p_u_14
            p_u_14:_shift(-1)
        end)
        for _, v_u_24 in v_u_16.Give.Kinds:GetChildren() do
            if not v_u_24:IsA("GuiButton") then
                continue
            end
            v_u_24.Activated:Connect(function()
                -- upvalues: (copy) p_u_14, (copy) v_u_24
                p_u_14:_selectKind(v_u_24.Name)
            end)
        end
        v_u_16.Give.Actions.Give.Activated:Connect(function()
            -- upvalues: (copy) p_u_14
            p_u_14:_send("give")
        end)
        v_u_16.Give.Actions.Take.Activated:Connect(function()
            -- upvalues: (copy) p_u_14
            p_u_14:_send("take")
        end)
        v_u_1.PlayerAdded:Connect(function()
            -- upvalues: (copy) v_u_16, (copy) p_u_14
            if v_u_16.Visible then
                p_u_14:_renderPlayers()
            end
        end)
        v_u_1.PlayerRemoving:Connect(function(p25)
            -- upvalues: (copy) p_u_14, (copy) v_u_16
            if p_u_14.targetId == p25.UserId then
                p_u_14.targetId = nil
            end
            if v_u_16.Visible then
                task.defer(p_u_14._renderPlayers, p_u_14)
            end
        end)
        v_u_4.InputBegan:Connect(function(p26, p27)
            -- upvalues: (ref) v_u_8, (copy) p_u_14
            if not p27 and p26.KeyCode == v_u_8 then
                p_u_14:toggle()
            end
        end)
        local v28 = require(v_u_2:WaitForChild("Packages"):WaitForChild("Icon")).new()
        v28:setName("Admin")
        v28:setLabel("ADMIN")
        v28:oneClick()
        v28:bindEvent("selected", function()
            -- upvalues: (copy) p_u_14
            p_u_14:toggle()
        end)
        p_u_14.targetId = v_u_7.UserId
        p_u_14:_selectKind("money")
    end
end
function v_u_5.toggle(p29, p30) -- name: toggle
    if p30 == nil then
        p30 = not p29.window.Visible
    end
    p29.window.Visible = p30
    if p30 then
        p29:_renderPlayers()
    end
end
function v_u_5._say(p31, p32) -- name: _say
    p31.status.Text = p32
end
function v_u_5._renderPlayers(p_u_33) -- name: _renderPlayers
    -- upvalues: (copy) v_u_1, (copy) v_u_7, (copy) v_u_9, (copy) v_u_10
    for _, v34 in p_u_33.playerList:GetChildren() do
        if not v34:IsA("GuiButton") then
            continue
        end
        v34:Destroy()
    end
    local v35 = v_u_1:GetPlayers()
    table.sort(v35, function(p36, p37)
        return p36.Name < p37.Name
    end)
    for v38, v_u_39 in v35 do
        local v40 = p_u_33.playerTemplate:Clone()
        v40.Name = v_u_39.Name
        v40.Text = v_u_39.DisplayName .. (v_u_39 == v_u_7 and " (YOU)" or "")
        v40.LayoutOrder = v38
        v40.Visible = true
        v40:FindFirstChildOfClass("UIStroke").Color = v_u_39.UserId == p_u_33.targetId and v_u_9 or v_u_10
        v40.Activated:Connect(function()
            -- upvalues: (copy) p_u_33, (copy) v_u_39
            p_u_33.targetId = v_u_39.UserId
            p_u_33:_renderPlayers()
        end)
        v40.Parent = p_u_33.playerList
    end
end
function v_u_5._items(p41, p42) -- name: _items
    if p42 == "emote" then
        local v43 = {}
        for _, v44 in p41.emotes.ids() do
            local v45 = {
                ["id"] = v44,
                ["name"] = p41.emotes.get(v44).name
            }
            table.insert(v43, v45)
        end
        return v43
    end
    if p42 == "boost" then
        local v46 = {}
        for v47, v48 in p41.bonuses.boosts do
            local v49 = {
                ["id"] = v47,
                ["name"] = v48.label
            }
            table.insert(v46, v49)
        end
        return v46
    end
    if p42 ~= "usable" and p42 ~= "class" then
        return {}
    end
    local v50 = p42 == "usable" and "usables" or "classes"
    local v51 = {}
    for _, v52 in p41.catalog.list(v50) do
        local v53 = p41.catalog[v50][v52]
        local v54 = {
            ["id"] = v52,
            ["name"] = string.upper(v53.name or v52)
        }
        table.insert(v51, v54)
    end
    return v51
end
function v_u_5._selectKind(p_u_55, p56) -- name: _selectKind
    -- upvalues: (copy) v_u_9, (copy) v_u_10
    p_u_55.kind = p56
    p_u_55.item = nil
    for _, v57 in p_u_55.window.Give.Kinds:GetChildren() do
        if not v57:IsA("GuiButton") then
            continue
        end
        v57:FindFirstChildOfClass("UIStroke").Color = v57.Name == p56 and v_u_9 or v_u_10
    end
    for _, v58 in p_u_55.itemList:GetChildren() do
        if not v58:IsA("GuiButton") then
            continue
        end
        v58:Destroy()
    end
    local v59 = p_u_55:_items(p56)
    p_u_55.itemList.Visible = #v59 > 0
    for v60, v_u_61 in v59 do
        local v_u_62 = p_u_55.itemTemplate:Clone()
        v_u_62.Name = v_u_61.id
        v_u_62.Text = v_u_61.name
        v_u_62.LayoutOrder = v60
        v_u_62.Visible = true
        v_u_62.Activated:Connect(function()
            -- upvalues: (copy) p_u_55, (copy) v_u_61, (copy) v_u_62, (ref) v_u_9, (ref) v_u_10
            p_u_55.item = v_u_61.id
            for _, v63 in p_u_55.itemList:GetChildren() do
                if not v63:IsA("GuiButton") then
                    continue
                end
                v63:FindFirstChildOfClass("UIStroke").Color = v63 == v_u_62 and v_u_9 or v_u_10
            end
        end)
        v_u_62.Parent = p_u_55.itemList
    end
    local v64 = (p56 == "money" or p56 == "usable") and true or p56 == "boost"
    p_u_55.amount.Visible = v64
    p_u_55.amount.PlaceholderText = p56 == "boost" and "minutes" or "amount"
end
function v_u_5._send(p_u_65, p_u_66) -- name: _send
    -- upvalues: (copy) v_u_1
    if p_u_65._busy then
        return
    elseif p_u_65.targetId then
        if p_u_65.kind == "money" or p_u_65.item then
            local v67 = p_u_65.amount.Text
            local v68 = tonumber(v67)
            local v69
            if v68 then
                local v70 = math.abs(v68)
                v69 = math.floor(v70) or nil
            else
                v69 = nil
            end
            local v_u_71 = v69
            p_u_65._busy = true
            task.spawn(function()
                -- upvalues: (copy) p_u_65, (copy) p_u_66, (ref) v_u_71, (ref) v_u_1
                local v72, v73 = p_u_65.network:request("admin/grant"):invoke(p_u_65.targetId, p_u_65.kind, p_u_66, p_u_65.item, v_u_71)
                local v74 = v_u_1:GetPlayerByUserId(p_u_65.targetId)
                local v75 = p_u_65
                local v76
                if v72 then
                    local v77 = "OK \194\183 %s %s %s \226\134\146 %s"
                    local v78 = p_u_66
                    local v79 = p_u_65.kind
                    local v80 = p_u_65.item
                    if not v80 then
                        local v81 = v_u_71
                        v80 = tostring(v81)
                    end
                    v76 = v77:format(v78, v79, v80, v74 and v74.Name or "?")
                    if v76 then
                        v75:_say(v76)
                        p_u_65._busy = false
                    else
                        v76 = "FAIL \194\183 " .. tostring(v73)
                        v75:_say(v76)
                        p_u_65._busy = false
                    end
                else
                    v76 = "FAIL \194\183 " .. tostring(v73)
                    v75:_say(v76)
                    p_u_65._busy = false
                    return
                end
            end)
        else
            p_u_65:_say("Pick an item")
        end
    else
        p_u_65:_say("Pick a player")
        return
    end
end
function v_u_5._watchTargets(_) -- name: _watchTargets
    -- upvalues: (copy) v_u_1
    local v82 = {}
    for _, v_u_83 in v_u_1:GetPlayers() do
        if not (v_u_83.Character and v_u_83.Character:FindFirstChild("HumanoidRootPart")) then
            continue
        end
        local v84 = {
            ["key"] = v_u_83,
            ["name"] = v_u_83.DisplayName,
            ["model"] = function() -- name: model
                -- upvalues: (copy) v_u_83
                return v_u_83.Character
            end
        }
        table.insert(v82, v84)
    end
    table.sort(v82, function(p85, p86)
        return p85.name < p86.name
    end)
    local v87 = workspace:FindFirstChild("Monster")
    for _, v_u_88 in v87 and v87:GetChildren() or {} do
        if not v_u_88:IsA("Model") then
            continue
        end
        local v89 = {
            ["key"] = nil,
            ["name"] = nil,
            ["monster"] = true,
            ["model"] = nil,
            ["key"] = v_u_88,
            ["name"] = string.upper(v_u_88.Name),
            ["model"] = function() -- name: model
                -- upvalues: (copy) v_u_88
                return v_u_88
            end
        }
        table.insert(v82, v89)
    end
    return v82
end
function v_u_5._hideInterface(p90) -- name: _hideInterface
    -- upvalues: (copy) v_u_7
    if not p90.hidden then
        p90.hidden = {}
        for _, v91 in v_u_7:FindFirstChildOfClass("PlayerGui"):GetChildren() do
            if not v91:IsA("ScreenGui") or (v91 == p90.gui or (v91.ResetOnSpawn or (v91.Name:find("^Topbar") or v91:FindFirstChildWhichIsA("LuaSourceContainer", true)))) then
                continue
            end
            v91.Parent = nil
            local v92 = p90.hidden
            table.insert(v92, v91)
        end
    end
end
function v_u_5._showInterface(p93) -- name: _showInterface
    -- upvalues: (copy) v_u_7
    local v94 = v_u_7:FindFirstChildOfClass("PlayerGui")
    for _, v95 in p93.hidden or {} do
        if not v94 then
            continue
        end
        v95.Parent = v94
    end
    p93.hidden = nil
end
function v_u_5._shift(p96, p97) -- name: _shift
    local v98 = p96:_watchTargets()
    if #v98 == 0 then
        p96:unwatch()
    else
        local v99 = 0
        for v100, v101 in v98 do
            if v101.key ~= p96.watchKey then
                continue
            end
            v99 = v100
        end
        p96:watch(v98[(v99 - 1 + p97) % #v98 + 1].key)
    end
end
function v_u_5.watch(p_u_102, p103) -- name: watch
    -- upvalues: (copy) v_u_9, (copy) v_u_3, (copy) v_u_7
    local v104 = nil
    for _, v105 in p_u_102:_watchTargets() do
        if v105.key ~= p103 then
            continue
        end
        v104 = v105
    end
    if v104 then
        local v106 = v104.model
        p_u_102.watchKey = p103
        p_u_102.watchModel = v106
        p_u_102.bar.Target.Text = "WATCHING \194\183 " .. v104.name
        p_u_102.bar.Target.TextColor3 = v104.monster and Color3.fromRGB(255, 90, 90) or v_u_9
        if not p_u_102.watching then
            p_u_102.watching = true
            p_u_102.window.Visible = false
            p_u_102.bar.Visible = true
            p_u_102:_hideInterface()
            local v_u_107 = workspace.CurrentCamera
            local v_u_108 = 3
            v_u_3:BindToRenderStep("AdminWatch", Enum.RenderPriority.Camera.Value + 20, function(p109)
                -- upvalues: (copy) p_u_102, (ref) v_u_108, (ref) v_u_7, (copy) v_u_107
                local v110 = p_u_102.watchModel
                if v110 then
                    v110 = p_u_102.watchModel()
                end
                local v111 = v110 and v110.Parent
                if v111 then
                    v111 = v110:FindFirstChild("HumanoidRootPart") or v110.PrimaryPart
                end
                if v111 then
                    v_u_108 = v_u_108 + p109
                    if v_u_108 >= 3 then
                        v_u_108 = 0
                        task.spawn(pcall, v_u_7.RequestStreamAroundAsync, v_u_7, v111.Position, 2)
                    end
                    v_u_107.CameraType = Enum.CameraType.Scriptable
                    v_u_107.CFrame = CFrame.lookAt(v111.CFrame:PointToWorldSpace(Vector3.new(0, 5, 11)), v111.Position + Vector3.new(0, 2, 0))
                end
            end)
        end
    else
        p_u_102:_say("Target has no character")
        return
    end
end
function v_u_5.unwatch(p112) -- name: unwatch
    -- upvalues: (copy) v_u_3, (copy) v_u_7
    if p112.watching then
        p112.watching = false
        p112.watchKey = nil
        p112.watchModel = nil
        v_u_3:UnbindFromRenderStep("AdminWatch")
        p112:_showInterface()
        p112.bar.Visible = false
        p112.window.Visible = true
        local v113 = v_u_7.Character
        if v113 then
            v113 = v_u_7.Character:FindFirstChildOfClass("Humanoid")
        end
        local v114 = workspace.CurrentCamera
        v114.CameraType = Enum.CameraType.Custom
        if v113 then
            v114.CameraSubject = v113
        end
        p112:_say("")
    end
end
return v_u_5
