-- This script should be placed inside the 3D Part representing the mine.
-- It will handle click detection and reward the player with PixelCoins.

local mine = script.Parent
local clickDetector = Instance.new("ClickDetector")
clickDetector.Parent = mine

-- Configuration
local coinsPerClick = 1 -- The base number of coins per click
local clickCooldown = 0.5 -- Time in seconds between clicks

local debounce = {} -- Use a table to track cooldowns for each player

local function onMineClicked(player)
	-- Check if the player is currently on cooldown
	if debounce[player] then return end

	-- Find the player's leaderstats and other data
	local leaderstats = player:FindFirstChild("leaderstats")
	local playerData = player:FindFirstChild("PlayerData")

	if leaderstats and playerData then
		local pixelCoins = leaderstats:FindFirstChild("PixelCoins")
		local clickMultiplier = playerData:FindFirstChild("ClickMultiplier")

		if pixelCoins and clickMultiplier then
			-- Award coins based on the base amount and the player's multiplier
			pixelCoins.Value = pixelCoins.Value + (coinsPerClick * clickMultiplier.Value)
		end
	end

	-- Set the cooldown for the player
	debounce[player] = true
	wait(clickCooldown)
	debounce[player] = nil
end

clickDetector.MouseClick:Connect(onMineClicked)
