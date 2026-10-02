local objects = require("lib/objects")


local function get_full_path(filename)
    return vim.fn.fnamemodify(filename, ":p")
end


local function get_parent_path(filename)
    if vim.fn.isdirectory(filename) == 0 then
        return vim.fn.fnamemodify(filename, ":h")
    end
    if vim.fn.isdirectory(filename) == 1 then
        return vim.fn.fnamemodify(filename, ":h:h")
    end
end


Path = {}

function Path:new(filename)
    local full_path = get_full_path(filename)
    local parent_path = get_parent_path(full_path)

    local parent = nil
    if full_path ~= parent_path then
        parent = Path:new(parent_path)
    end

    local attrs = {
        _path = full_path,
        parent = parent,
    }

    return objects.create_object(self, attrs)
end


function Path:cwd()
    return Path:new(vim.fn.getcwd())
end


function Path:is_dir()
    return vim.fn.isdirectory(self._path) == 1
end


function Path:__tostring()
    return self._path
end


function Path:__div(other)
    local left_path = self._path
    if self:is_dir() then
        left_path = vim.fn.fnamemodify(self._path, ":h")
    end

    local right_path = tostring(other)
    if right_path == ".." or right_path == "../" then
        return Path:new(left_path).parent
    end

    return Path:new(left_path .. "/" .. right_path)
end


function Path:exists()
    return vim.fn.filereadable(self._path) == 1
end


function Path:__eq(other)
    return self._path == other._path
end



function find_in_parents(filename, start_path)
    local dir = Path:new(start_path)
    local root = Path:new("/")

    while dir ~= root do
        if (dir / filename):exists() then
            return true
        end
        dir = dir.parent
    end
    return false
end


return {
    Path = Path,
    find_in_parents = find_in_parents,
}

