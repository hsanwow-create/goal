return {
    ["hitbox"] = nil,
    ["serverMaxDistance"] = 11,
    ["verticalLimit"] = 5,
    ["cooldown"] = 6,
    ["force"] = 20,
    ["slideTime"] = 0.4,
    ["lift"] = 6,
    ["tipSpin"] = 6,
    ["knockdown"] = 2.2,
    ["immunity"] = 1.5,
    ["animations"] = nil,
    ["animationPriority"] = nil,
    ["ui"] = nil,
    ["defaultModifiers"] = nil,
    ["hitbox"] = {
        ["size"] = Vector3.new(5, 6, 6),
        ["offset"] = 3.5,
        ["debug"] = true,
        ["debugTime"] = 0.35
    },
    ["animations"] = {
        ["thirdPerson"] = nil,
        ["viewmodel"] = "rbxassetid://93741929345821",
        ["knocked"] = nil
    },
    ["animationPriority"] = Enum.AnimationPriority.Action,
    ["ui"] = {
        ["icon"] = nil,
        ["label"] = "PUSH"
    },
    ["defaultModifiers"] = {
        ["force"] = 1,
        ["knockdown"] = 1,
        ["cooldown"] = 1
    }
}
