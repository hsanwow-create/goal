local v1 = game:GetService("RunService")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = {}
v_u_3.__index = v_u_3
local v_u_4 = v1:IsServer()
local v_u_5 = require(script:WaitForChild("Channel"))
local v_u_6 = require(script:WaitForChild("Request"))
local v_u_7 = require(script.Parent:WaitForChild("Guard"))
local v_u_8 = require(v2:WaitForChild("Configs"):WaitForChild("Remotes"))
function v_u_3.rateLimit(p_u_9) -- name: rateLimit
    local v_u_10 = setmetatable({}, {
        ["__mode"] = "k"
    })
    return function(p11)
        -- upvalues: (copy) v_u_10, (copy) p_u_9
        local v12 = os.clock()
        local v13 = v_u_10[p11]
        if not v13 then
            v13 = {
                ["tokens"] = p_u_9,
                ["at"] = v12
            }
            v_u_10[p11] = v13
        end
        local v14 = p_u_9
        local v15 = v13.tokens + (v12 - v13.at) * p_u_9
        v13.tokens = math.min(v14, v15)
        v13.at = v12
        if v13.tokens < 1 then
            return false, "spam"
        end
        v13.tokens = v13.tokens - 1
        return true
    end
end
function v_u_3.validate(p_u_16) -- name: validate
    -- upvalues: (copy) v_u_7
    return function(_, ...)
        -- upvalues: (ref) v_u_7, (copy) p_u_16
        if v_u_7.tuple(p_u_16, ...) then
            return true
        else
            return false, "invalid"
        end
    end
end
function v_u_3.new() -- name: new
    -- upvalues: (copy) v_u_3, (copy) v_u_8, (copy) v_u_4
    local v17 = v_u_3
    local v18 = setmetatable({}, v17)
    v18.channels = {}
    v18.requests = {}
    v18.registry = v_u_8
    if v_u_4 then
        for v19, v20 in v_u_8 do
            v18:_build(v19, v20)
        end
    end
    return v18
end
function v_u_3._spec(_, p21, p22) -- name: _spec
    -- upvalues: (copy) v_u_8
    local v23 = v_u_8[p21]
    if not v23 then
        error(("[Network] \"%*\" is not declared in Configs.Remotes"):format((tostring(p21))), 3)
    end
    if v23.kind ~= p22 then
        error(("[Network] \"%*\" is a %*, not a %*"):format(p21, v23.kind, p22), 3)
    end
    return v23
end
function v_u_3._build(p24, p25, p26) -- name: _build
    -- upvalues: (copy) v_u_6, (copy) v_u_5, (copy) v_u_4, (copy) v_u_3
    local v27
    if p26.kind == "request" then
        v27 = v_u_6.new(p25)
        p24.requests[p25] = v27
    else
        v27 = v_u_5.new(p25, p26.unreliable)
        p24.channels[p25] = v27
    end
    if v_u_4 and p26.direction == "toServer" then
        if p26.rate then
            v27:use(v_u_3.rateLimit(p26.rate))
        end
        if p26.args then
            v27:use(v_u_3.validate(p26.args))
        end
    end
    return v27
end
function v_u_3.channel(p28, p29) -- name: channel
    local v30 = p28:_spec(p29, "event")
    return p28.channels[p29] or p28:_build(p29, v30)
end
function v_u_3.request(p31, p32) -- name: request
    local v33 = p31:_spec(p32, "request")
    return p31.requests[p32] or p31:_build(p32, v33)
end
return v_u_3.new()
