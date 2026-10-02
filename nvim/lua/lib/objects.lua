M = {}

function M.create_object(self, attrs)
    self.__index = self
    return setmetatable(attrs, self)
end


function M.isinstance(object, class)
    return getmetatable(object) == class
end


function M.len(iterable)
    return #iterable
end


function M.iter(iterable)
    local i = 0
    return function()
        i = i + 1
        return iterable[i]
    end
end


M.items = pairs


return M
