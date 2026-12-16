local script = game:GetService("Players")["1_jek2"]
local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1:WaitForChild("Liar", (1 / 0)))
local v3 = {
    {
        ["name"] = "cfg",
        ["directory"] = nil,
        ["initiate"] = false,
        ["directory"] = v1:WaitForChild("Configs")
    },
    {
        ["name"] = "lib",
        ["directory"] = nil,
        ["initiate"] = false,
        ["directory"] = v1:WaitForChild("Libraries")
    },
    {
        ["name"] = "controller",
        ["directory"] = nil,
        ["directory"] = script:WaitForChild("Controllers")
    },
    {
        ["name"] = "interface",
        ["directory"] = nil,
        ["directory"] = script:WaitForChild("Interfaces")
    }
}
v2(v3)
