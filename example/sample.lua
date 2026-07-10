local class = require "../lib/class.lua"

local Dog = class.Class({
    __init = function(self, name)
        self.name = name
        return self
    end,
    greet = function(self)
        return "Hello, " .. self.name
    end
})

local luna = Dog("Luna")
print(luna:greet()) -- Output: Hello, Luna