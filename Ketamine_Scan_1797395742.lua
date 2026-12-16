local v1 = {
    ["type"] = "string",
    ["minLength"] = 1,
    ["maxLength"] = 64
}
local v2 = {
    ["type"] = "number",
    ["integer"] = true,
    ["min"] = 1,
    ["max"] = 8
}
local v3 = {}
local v4 = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 10,
    ["args"] = nil,
    ["args"] = {
        {
            ["type"] = "number",
            ["integer"] = true,
            ["min"] = 1,
            ["max"] = 10000000000000
        },
        {
            ["type"] = "oneOf",
            ["values"] = nil,
            ["values"] = {
                "money",
                "emote",
                "boost",
                "usable",
                "class"
            }
        },
        {
            ["type"] = "oneOf",
            ["values"] = nil,
            ["values"] = { "give", "take" }
        },
        {
            ["type"] = "string",
            ["minLength"] = 1,
            ["maxLength"] = 64,
            ["optional"] = true
        },
        {
            ["type"] = "number",
            ["integer"] = true,
            ["min"] = 0,
            ["max"] = 1000000000,
            ["optional"] = true
        }
    }
}
v3["admin/grant"] = v4
local v5 = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 4,
    ["args"] = nil,
    ["args"] = {
        {
            ["type"] = "oneOf",
            ["values"] = nil,
            ["values"] = { "on", "off" }
        }
    }
}
v3["admin/flare"] = v5
v3["round/state"] = {
    ["kind"] = "event",
    ["direction"] = "toAll"
}
v3["round/event"] = {
    ["kind"] = "event",
    ["direction"] = "toClient"
}
v3["round/spawn"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 4,
    ["args"] = nil,
    ["args"] = {}
}
v3["round/exit"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 4,
    ["args"] = nil,
    ["args"] = { v1 }
}
v3["round/camping"] = {
    ["kind"] = "event",
    ["direction"] = "toServer",
    ["rate"] = 1,
    ["args"] = nil,
    ["args"] = {}
}
v3["data/get"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 2,
    ["args"] = nil,
    ["args"] = {}
}
v3["data/sync"] = {
    ["kind"] = "event",
    ["direction"] = "toClient"
}
v3["progress/levelUp"] = {
    ["kind"] = "event",
    ["direction"] = "toClient"
}
v3["shop/purchase"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 4,
    ["args"] = nil,
    ["args"] = { v1 }
}
v3["shop/equipClass"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 4,
    ["args"] = nil,
    ["args"] = { v1 }
}
v3["loadout/equip"] = {
    ["kind"] = "event",
    ["direction"] = "toServer",
    ["rate"] = 10,
    ["args"] = nil,
    ["args"] = {
        {
            ["type"] = "string",
            ["minLength"] = 1,
            ["maxLength"] = 64,
            ["optional"] = true
        }
    }
}
v3["settings/save"] = {
    ["kind"] = "event",
    ["direction"] = "toServer",
    ["rate"] = 5,
    ["args"] = nil,
    ["args"] = {
        v1,
        {
            ["type"] = "any"
        }
    }
}
v3["action/push"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 3,
    ["args"] = nil,
    ["args"] = {
        {
            ["type"] = "any"
        }
    }
}
v3["tablet/ping"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 2,
    ["args"] = nil,
    ["args"] = {
        {
            ["type"] = "number",
            ["integer"] = true,
            ["min"] = 1,
            ["max"] = 64
        }
    }
}
v3["tablet/cooldown"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 2,
    ["args"] = nil,
    ["args"] = {}
}
v3["barricade/place"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 2,
    ["args"] = nil,
    ["args"] = {
        {
            ["type"] = "number",
            ["min"] = -100000,
            ["max"] = 100000
        },
        {
            ["type"] = "number",
            ["min"] = -100000,
            ["max"] = 100000
        },
        {
            ["type"] = "number",
            ["min"] = -100000,
            ["max"] = 100000
        },
        {
            ["type"] = "number",
            ["min"] = -10,
            ["max"] = 10
        }
    }
}
v3["barricade/cooldown"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 2,
    ["args"] = nil,
    ["args"] = {}
}
v3["inventory/use"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 8,
    ["args"] = nil,
    ["args"] = { v1 }
}
v3["tutorial/skip"] = {
    ["kind"] = "event",
    ["direction"] = "toServer",
    ["rate"] = 1,
    ["args"] = nil,
    ["args"] = {}
}
v3["monster/jumpscare"] = {
    ["kind"] = "event",
    ["direction"] = "toClient"
}
v3["emote/equip"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 6,
    ["args"] = nil,
    ["args"] = {
        v2,
        {
            ["type"] = "string",
            ["maxLength"] = 64
        }
    }
}
v3["emote/play"] = {
    ["kind"] = "event",
    ["direction"] = "toServer",
    ["rate"] = 4,
    ["args"] = nil,
    ["args"] = { v2 }
}
v3["emote/stop"] = {
    ["kind"] = "event",
    ["direction"] = "toServer",
    ["rate"] = 4,
    ["args"] = nil,
    ["args"] = {}
}
v3["emote/assets"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 4,
    ["args"] = nil,
    ["args"] = { v1 }
}
local v6 = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 3,
    ["args"] = nil,
    ["args"] = {
        {
            ["type"] = "oneOf",
            ["values"] = nil,
            ["values"] = { "premium", "rare", "common" }
        }
    }
}
v3["shop/daily"] = v6
v3["shop/upgrade"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 3,
    ["args"] = nil,
    ["args"] = { v1 }
}
v3["promo/group"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 1,
    ["args"] = nil,
    ["args"] = {}
}
v3["promo/redeem"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 1,
    ["args"] = nil,
    ["args"] = {
        {
            ["type"] = "string",
            ["minLength"] = 1,
            ["maxLength"] = 32
        }
    }
}
v3["electro/pull"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 8,
    ["args"] = nil,
    ["args"] = {
        v1,
        {
            ["type"] = "number",
            ["integer"] = true,
            ["min"] = 1,
            ["max"] = 4
        }
    }
}
v3["electro/leave"] = {
    ["kind"] = "event",
    ["direction"] = "toServer",
    ["rate"] = 4,
    ["args"] = nil,
    ["args"] = {}
}
v3["electro/session"] = {
    ["kind"] = "event",
    ["direction"] = "toClient"
}
v3["servers/status"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 2,
    ["args"] = nil,
    ["args"] = {}
}
v3["servers/switch"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 1,
    ["args"] = nil,
    ["args"] = {}
}
v3["servers/join"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 1,
    ["args"] = nil,
    ["args"] = { v1 }
}
v3["servers/event"] = {
    ["kind"] = "event",
    ["direction"] = "toClient"
}
v3["flare/fire"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 2,
    ["args"] = nil,
    ["args"] = {
        {
            ["type"] = "number",
            ["min"] = -1.01,
            ["max"] = 1.01
        },
        {
            ["type"] = "number",
            ["min"] = -1.01,
            ["max"] = 1.01
        },
        {
            ["type"] = "number",
            ["min"] = -1.01,
            ["max"] = 1.01
        }
    }
}
v3["flare/cooldown"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 2,
    ["args"] = nil,
    ["args"] = {}
}
v3["flare/shot"] = {
    ["kind"] = "event",
    ["direction"] = "toClient"
}
v3["clock/use"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 2,
    ["args"] = nil,
    ["args"] = {}
}
v3["clock/time"] = {
    ["kind"] = "event",
    ["direction"] = "toClient"
}
v3["offer/starter"] = {
    ["kind"] = "request",
    ["direction"] = "toServer",
    ["rate"] = 2,
    ["args"] = nil,
    ["args"] = {}
}
v3["quest/event"] = {
    ["kind"] = "event",
    ["direction"] = "toClient"
}
local v7 = {
    ["kind"] = "event",
    ["direction"] = "toServer",
    ["rate"] = 8,
    ["args"] = nil,
    ["args"] = {
        {
            ["type"] = "oneOf",
            ["values"] = nil,
            ["values"] = { "main", "hard" }
        },
        {
            ["type"] = "number",
            ["integer"] = true,
            ["min"] = 1,
            ["max"] = 32
        }
    }
}
v3["quest/collect"] = v7
local v8 = {
    ["kind"] = "event",
    ["direction"] = "toServer",
    ["rate"] = 6,
    ["args"] = nil,
    ["args"] = {
        {
            ["type"] = "number",
            ["integer"] = true,
            ["min"] = 1,
            ["max"] = 1000000000
        },
        {
            ["type"] = "oneOf",
            ["values"] = nil,
            ["values"] = {
                "progress",
                "armed",
                "done",
                "reset"
            }
        },
        {
            ["type"] = "number",
            ["min"] = 0,
            ["max"] = 100000,
            ["optional"] = true
        }
    }
}
v3["quest/report"] = v8
return v3
