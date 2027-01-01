local M = {}

local last_file_buf

local function usable(buf)
    return type(buf) == "number"
        and vim.api.nvim_buf_is_valid(buf)
        and vim.bo[buf].buflisted
        and vim.bo[buf].filetype ~= "NvimTree"
end

-- Buffers like gitsigns diffs are listed but wiped as soon as they are hidden.
local function transient(buf)
    local bo = vim.bo[buf]
    return bo.bufhidden == "wipe" or bo.buftype ~= ""
end

vim.api.nvim_create_autocmd("BufEnter", {
    group = vim.api.nvim_create_augroup("TrackLastFileBuffer", { clear = true }),
    callback = function()
        local buf = vim.api.nvim_get_current_buf()
        if usable(buf) then
            last_file_buf = buf
        end
    end,
})

function M.active_file_buffer()
    local current = vim.api.nvim_get_current_buf()
    if usable(current) then
        return current
    end
    if usable(last_file_buf) then
        return last_file_buf
    end
    local alt = vim.fn.bufnr("#")
    if usable(alt) then
        return alt
    end
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
        local buf = vim.api.nvim_win_get_buf(win)
        if usable(buf) then
            return buf
        end
    end
    return nil
end

local function other_file_buffer(exclude)
    local buffers = {}
    for _, info in ipairs(vim.fn.getbufinfo({ buflisted = 1 })) do
        if usable(info.bufnr) and not transient(info.bufnr) then
            table.insert(buffers, info.bufnr)
        end
    end
    if #buffers == 0 then
        return nil
    end
    for i, buf in ipairs(buffers) do
        if buf == exclude then
            if i > 1 then
                return buffers[i - 1]
            end
            return buffers[i + 1]
        end
    end
    return buffers[1]
end

local function tree_window()
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
        if vim.bo[vim.api.nvim_win_get_buf(win)].filetype == "NvimTree" then
            return win
        end
    end
    return nil
end

function M.close_tab(bufnr)
    local target = bufnr or M.active_file_buffer()
    if not usable(target) then
        return
    end

    -- Let Neovim close the window for transient buffers; swapping in a fallback
    -- would wipe them first and make bdelete fail with E516.
    if transient(target) then
        vim.cmd("bdelete! " .. target)
        if not usable(last_file_buf) then
            last_file_buf = M.active_file_buffer()
        end
        vim.cmd("redrawtabline")
        return
    end

    local closing_active = target == M.active_file_buffer()
    local fallback = other_file_buffer(target)
    local current_win = vim.api.nvim_get_current_win()
    local was_tree_focused = vim.bo.filetype == "NvimTree"
    local target_windows = {}
    local has_editor_window = false
    local has_tree_window = false

    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
        local buf = vim.api.nvim_win_get_buf(win)
        if vim.bo[buf].filetype == "NvimTree" then
            has_tree_window = true
        else
            has_editor_window = true
            if buf == target then
                table.insert(target_windows, win)
            end
        end
    end

    if fallback then
        for _, win in ipairs(target_windows) do
            vim.api.nvim_win_set_buf(win, fallback)
        end
        if closing_active and not has_editor_window then
            vim.cmd("rightbelow vsplit")
            vim.api.nvim_win_set_buf(vim.api.nvim_get_current_win(), fallback)
            if was_tree_focused and vim.api.nvim_win_is_valid(current_win) then
                vim.api.nvim_set_current_win(current_win)
            end
        end
        if closing_active then
            last_file_buf = fallback
        end
    end

    -- If the tree is the only remaining window, close the last editor window
    -- instead of replacing it with an unnamed buffer.
    if not fallback and has_tree_window then
        for _, win in ipairs(target_windows) do
            if vim.api.nvim_win_is_valid(win) then
                vim.api.nvim_win_close(win, true)
            end
        end
        if vim.api.nvim_buf_is_valid(target) and vim.bo[target].buflisted then
            vim.cmd("bdelete! " .. target)
        end
        vim.cmd("redrawtabline")
        return
    end

    vim.cmd("bdelete! " .. target)
    vim.cmd("redrawtabline")
end

local function editor_window()
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
        if vim.bo[vim.api.nvim_win_get_buf(win)].filetype ~= "NvimTree" then
            return win
        end
    end
    return nil
end

function M.close_all_tabs()
    local targets = {}
    for _, info in ipairs(vim.fn.getbufinfo({ buflisted = 1 })) do
        if usable(info.bufnr) then
            table.insert(targets, info.bufnr)
        end
    end
    last_file_buf = nil
    for _, buf in ipairs(targets) do
        if vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].buflisted then
            pcall(vim.cmd, "bdelete! " .. buf)
        end
    end

    if not editor_window() and not tree_window() then
        vim.cmd("rightbelow vsplit")
        vim.cmd("enew")
    end

    -- Hide the leftover blank buffer so no empty tab remains in bufferline.
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
        local buf = vim.api.nvim_win_get_buf(win)
        if vim.bo[buf].filetype ~= "NvimTree"
            and vim.api.nvim_buf_get_name(buf) == ""
            and not vim.bo[buf].modified
            and vim.api.nvim_buf_line_count(buf) == 1
            and vim.api.nvim_buf_get_lines(buf, 0, 1, false)[1] == "" then
            vim.bo[buf].buflisted = false
        end
    end

    vim.cmd("redrawtabline")
end

return M
