-- This is a LocalScript that should be parented to a UI Button.
-- It tells the server when the player wants to upgrade and provides feedback.

local upgradeButton = script.Parent
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local upgradeFunction = ReplicatedStorage:WaitForChild("RemoteEvents"):WaitForChild("UpgradeRequest")

local function onUpgradeButtonClicked()
	-- Invoke the remote function on the server and get the result
	local result = upgradeFunction:InvokeServer()

	-- Print the server's response to the output console for feedback
	print(result)
end

upgradeButton.MouseButton1Click:Connect(onUpgradeButtonClicked)
