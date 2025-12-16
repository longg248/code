-- This script handles the server-side logic for upgrading.
-- It listens for a RemoteFunction invoked from the client.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Check for the RemoteEvents folder and create it if it doesn't exist
local remoteEventsFolder = ReplicatedStorage:FindFirstChild("RemoteEvents")
if not remoteEventsFolder then
	remoteEventsFolder = Instance.new("Folder")
	remoteEventsFolder.Name = "RemoteEvents"
	remoteEventsFolder.Parent = ReplicatedStorage
end

-- Create the RemoteFunction
local upgradeFunction = Instance.new("RemoteFunction", remoteEventsFolder)
upgradeFunction.Name = "UpgradeRequest"

-- Configuration
local costMultiplier = 1.5 -- How much the cost increases with each upgrade

local function onUpgradeRequest(player)
	local leaderstats = player:FindFirstChild("leaderstats")
	local playerData = player:FindFirstChild("PlayerData")

	if leaderstats and playerData then
		local pixelCoins = leaderstats:FindFirstChild("PixelCoins")
		local clickMultiplier = playerData:FindFirstChild("ClickMultiplier")
		local upgradeCost = playerData:FindFirstChild("UpgradeCost")

		if pixelCoins and clickMultiplier and upgradeCost then
			if pixelCoins.Value >= upgradeCost.Value then
				-- Deduct the cost
				pixelCoins.Value = pixelCoins.Value - upgradeCost.Value

				-- Increase the multiplier
				clickMultiplier.Value = clickMultiplier.Value + 1

				-- Increase the cost for the next upgrade
				upgradeCost.Value = math.floor(upgradeCost.Value * costMultiplier)

				-- Return a success message to the client
				return "Upgrade successful! Your new multiplier is " .. clickMultiplier.Value
			else
				-- Return a failure message if not enough coins
				return "Not enough PixelCoins! You need " .. upgradeCost.Value .. " to upgrade."
			end
		end
	end

	-- Return a generic error if something went wrong
	return "An error occurred during the upgrade."
end

upgradeFunction.OnServerInvoke = onUpgradeRequest
