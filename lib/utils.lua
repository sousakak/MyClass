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

return utils