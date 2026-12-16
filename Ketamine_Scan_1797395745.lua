local v_u_1 = game:GetService("RunService"):IsServer()
local v_u_2 = script
local v_u_3 = {}
v_u_3.__index = v_u_3
local function v_u_7(p4) -- name: waitRemote
    -- upvalues: (copy) v_u_2
    local v5 = os.clock()
    while os.clock() - v5 < 120 do
        local v6 = v_u_2:FindFirstChild(p4)
        if v6 and v6:IsA("RemoteFunction") then
            return v6
        end
        task.wait()
    end
    warn((("[Network] request \"%*\" was not created by the server"):format(p4)))
    return nil
end
function v_u_3.new(p8) -- name: new
    -- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_2, (copy) v_u_7
    local v9 = v_u_3
    local v_u_10 = setmetatable({}, v9)
    v_u_10.name = p8
    v_u_10.middlewares = {}
    v_u_10.handler = nil
    if not v_u_1 then
        v_u_10.remote = v_u_7(p8)
        return v_u_10
    end
    local v11 = Instance.new("RemoteFunction")
    v11.Name = p8
    v11.Parent = v_u_2
    function v11.OnServerInvoke(p12, ...)
        -- upvalues: (copy) v_u_10
        return v_u_10:_serve(p12, ...)
    end
    v_u_10.remote = v11
    return v_u_10
end
function v_u_3._serve(p13, p14, ...) -- name: _serve
    for _, v15 in p13.middlewares do
        local v16, v17 = v15(p14, ...)
        if v16 then
            continue
        end
        return false, v17 or "invalid"
    end
    local v18 = os.clock()
    while not p13.handler and os.clock() - v18 < 15 do
        task.wait()
    end
    if p13.handler then
        local v19 = table.pack
        local v20 = p13.handler
        local v21 = v19(pcall(v20, p14, ...))
        if v21[1] then
            local v22 = v21.n
            return table.unpack(v21, 2, v22)
        else
            warn((("[Network] request \"%*\" failed: %*"):format(p13.name, v21[2])))
            return false, "error"
        end
    else
        return false, "unavailable"
    end
end
function v_u_3.use(p23, p24) -- name: use
    -- upvalues: (copy) v_u_1
    local v25 = v_u_1
    assert(v25, "Request:use is server-only")
    local v26 = typeof(p24) == "function"
    assert(v26, "Middleware must be a function")
    local v27 = p23.middlewares
    table.insert(v27, p24)
    return p23
end
function v_u_3.handle(p28, p29) -- name: handle
    -- upvalues: (copy) v_u_1
    local v30 = v_u_1
    assert(v30, "Request:handle is server-only")
    local v31 = typeof(p29) == "function"
    assert(v31, "Handler must be a function")
    local v32 = p28.handler == nil
    local v33 = ("Request \"%*\" already has a handler"):format(p28.name)
    assert(v32, v33)
    p28.handler = p29
    return p28
end
function v_u_3.invoke(p34, ...) -- name: invoke
    -- upvalues: (copy) v_u_1
    local v35 = not v_u_1
    assert(v35, "Request:invoke is client-only")
    if p34.remote then
        local v36 = table.pack
        local v37 = p34.remote.InvokeServer
        local v38 = p34.remote
        local v39 = v36(pcall(v37, v38, ...))
        if v39[1] then
            local v40 = v39.n
            return table.unpack(v39, 2, v40)
        else
            warn((("[Network] request \"%*\" failed: %*"):format(p34.name, v39[2])))
            return false, "error"
        end
    else
        return false, "unavailable"
    end
end
return v_u_3
