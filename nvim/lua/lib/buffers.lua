local objects = require("lib/objects")
local Path = require("lib/paths").Path


Buffer = {}

function Buffer:current()
    local buffer_path = vim.api.nvim_buf_get_name(0)
    local attrs = {
        path = Path:new(buffer_path),
        filetype = vim.bo.filetype,
    }

    return objects.create_object(self, attrs)
end


local current_buf = Buffer:current()

print(current_buf.path)
