local utils = require "lib.utils"

local class = {}

--[[
    Function to generate a class.
]]
function class.Class( obj )
    obj = utils.deepCopy( obj )
    local init = obj.__init or function(self, ...) return self end
    obj.__init = nil
    setmetatable(
        obj,
        utils.merge(
            getmetatable(obj),
            {
                __call = function(self, ...)
                    return init( utils.deepCopy(self), ... )
                end,
                __metatable = "",
                __name = obj.__name or "Class"
            }
        )
    )
    return obj
end

function class.subClass( base, orig )
    obj = utils.merge( base, orig )
    local init = obj.__init or function(self, ...) return self end
    obj.__init = nil
    setmetatable(
        obj,
        utils.merge(
            getmetatable( base ),
            getmetatable( obj ),
            {
                __call = function(self, ...)
                    return init( utils.deepCopy(self), ... )
                end,
                __metatable = "",
                __name = orig.__name or "Class"
            }
        )
    )
    return obj
end

return class