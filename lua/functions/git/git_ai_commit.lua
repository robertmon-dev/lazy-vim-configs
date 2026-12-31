local M = {}

function M.codecompanion_commit()
  require("codecompanion").prompt("commit")
end

return M
