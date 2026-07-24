local utils = {}

function utils.merge(...)
    local r = {}
    for i = 1, select('#', ...) do
        local arg = (select(i, ...)) or {}
        for k, v in pairs(arg) do
            r[k] = v
        end
    end
    return r
end

function utils.deepCopy(origin)
    if type(origin) ~= "table" then return origin end
    local copy = {}
    local metatable = {}
    for k, v in pairs(origin) do
        copy[k] = utils.deepCopy(v)
    end
    for k, v in pairs(getmetatable(origin)) do
        metatable[k] = utils.deepCopy(v)
    end
    setmetatable( copy, metatable )
    return copy
end

return utils