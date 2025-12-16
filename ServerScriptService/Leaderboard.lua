-- This script sets up the leaderstats for each player when they join the game.

local Players = game:GetService("Players")

local function onPlayerAdded(player)
	-- Create a folder to hold the leaderstats
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player

	-- Create the PixelCoins currency
	local pixelCoins = Instance.new("IntValue")
	pixelCoins.Name = "PixelCoins"
	pixelCoins.Value = 0
	pixelCoins.Parent = leaderstats

	-- Create the MeteorShards currency
	local meteorShards = Instance.new("IntValue")
	meteorShards.Name = "MeteorShards"
	meteorShards.Value = 0
	meteorShards.Parent = leaderstats

	-- Create a folder for other player data that isn't displayed on the leaderboard
	local playerData = Instance.new("Folder")
	playerData.Name = "PlayerData"
	playerData.Parent = player

	-- Create the click multiplier value
	local clickMultiplier = Instance.new("IntValue")
	clickMultiplier.Name = "ClickMultiplier"
	clickMultiplier.Value = 1 -- Start with a multiplier of 1
	clickMultiplier.Parent = playerData

	-- Create the upgrade cost value
	local upgradeCost = Instance.new("IntValue")
	upgradeCost.Name = "UpgradeCost"
	upgradeCost.Value = 50 -- The initial cost of the first upgrade
	upgradeCost.Parent = playerData
end

-- Connect the function to the PlayerAdded event
Players.PlayerAdded:Connect(onPlayerAdded)
