local v1 = game:GetService("RunService")
local v_u_2 = v1:IsStudio() and true or v1:IsServer()
local function v_u_14(p3, p4, p5, ...) -- name: throw
    -- upvalues: (copy) v_u_2
    if v_u_2 then
        local v6 = ""
        for _, v7 in { ... } do
            local v8 = shared.liar:convert(v7)
            v6 = string.format("%s %s", v6, v8)
        end
        local v9 = debug.traceback(nil, 3)
        local v10 = debug.info(3, "s")
        local v11 = string.split(v10, ".")
        local v12 = v11[#v11]
        local v13 = {}
        if p4 then
            v6 = ("[%*]:%*"):format(string.upper(v12), v6) or v6
        end
        __set_list(v13, 1, {v6, p5 and ("\n[TRACEBACK]: %*"):format(v9) or nil})
        p3(table.unpack(v13))
    end
end
return {
    ["info"] = function(...) -- name: info
        -- upvalues: (copy) v_u_14
        v_u_14(print, true, false, ...)
    end,
    ["warn"] = function(...) -- name: warn
        -- upvalues: (copy) v_u_14
        v_u_14(warn, true, true, ...)
    end,
    ["error"] = function(...) -- name: error
        -- upvalues: (copy) v_u_14
        v_u_14(error, false, false, ...)
    end
}
