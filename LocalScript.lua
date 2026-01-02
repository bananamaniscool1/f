local Ghosts = require(game.ReplicatedStorage.GhostDatabase)

local function getCurrentGhostEvidence()
	local ghostName = game.ReplicatedStorage:GetAttribute("CurrentGhost")
	if not ghostName then
		warn("No ghost selected")
		return {}
	end

	local evidence = Ghosts[ghostName]
	if not evidence then
		warn("Ghost not found in database:", ghostName)
		return {}
	end

	return evidence
end

-- Example usage:
local evidence = getCurrentGhostEvidence()

print("Evidence for current ghost:")
for _, ev in ipairs(evidence) do
	print(" -", ev)
end
