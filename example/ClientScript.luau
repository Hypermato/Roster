local Players = game:GetService("Players")
local Player = Players.LocalPlayer

local Roster = require(game:GetService("ReplicatedStorage"):WaitForChild("Packages"):WaitForChild("Roster"))
local Manager_01 = require(script.Parent.Manager)

local Handler = Roster.CreateHandler({
	Manager = Manager_01,
	Name = "Manager_01"
})

local Controller = Handler:Set(Player, "Manager_01")

task.delay(3, function()
	if Controller then
		Controller:DoSomething()
	end
end)

Players.PlayerRemoving:Connect(function(RemovingPlayer)
	if RemovingPlayer == Player then
		Handler:Remove(Player)
	end
end)
