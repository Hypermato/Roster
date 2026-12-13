local Manager = {}
Manager.__index = Manager

export type Object = typeof(setmetatable({}::{Player:Player}, Manager))

function Manager.new(Player:Player, RelicName:string):Object
	local self = setmetatable(Manager.__index, {})
	
	self.Player = Player

	self.Connections = {}
	self.Deleted = false

	return self
end

function Manager:DoSomething()
	print("Hello World!")
end

function Manager:Delete()
	if self.Deleted then
		return
	end

	self.Deleted = true

	for _, Connection in self.Connections do
		Connection:Disconnect()
	end

	table.clear(self.Connections)
end

return Manager
