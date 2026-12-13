--!strict

--[[
	Roster is a shared generic controller handler per player for Roblox (Luau)
	by @.hypermato on Discord/Hypermato on GitHub.
	
	(Server and Client)
	Requires a Manager with :Delete().
	
	How to use - API:
	
	Roster.CreateHandler(Configs -> Table) -> Handler | Creates the Handler
		local Handler = Roster.CreateHandler({
			Manager = Manager_01 -> Manager you want to set up the Handler for.,
			Name = "Manager_01" -> Name
		})
		
		Handler:Set(Player, Name: Name of the Controller In this case "Manager_01") -> Controller | Basiclly :Init()
		
		Removes the current Controller and sets up a new Controller using Manager.new().
		Returns existing Controller if there is one with the given Name.
		Returns nil if the Player is nil or creation failed.
		
			local Controller = Handler:Set(Player, Name)
			Controller:DoSomething()
			
		Handler:Get(Player) -> Controller? | Returns the current Controller or nil.
		Handler:RemoveController(Controller) Disconnects a Controller from the Player using Controller:Delete().
		Handler:Remove(Player) Removes the Controllers using Controller:Delete() and cancels pending :Set(). Safe to call multriple times.
		
]]

type ManagerClass = {
	new:(Player, string) -> any,
}

export type HandlerProperties = {
	Manager:ManagerClass,
	Name:string?,
}

local Roster = {}
Roster.__index = Roster

function Roster.CreateHandler(Configs:HandlerProperties)
	local Manager = Configs.Manager

	local Handler = {}
	Handler.Controllers = {}::{[Player]:any}
	Handler.Names = {}::{[Player]:string}
	Handler.Tokens = {}::{[Player]:{}}

	function Handler:Set(Player:Player, Name:string)
		if Player.Parent == nil then return nil end
		if self.Names[Player] == Name then return self.Controllers[Player] end

		self:Remove(Player)

		local Token = {}
		self.Tokens[Player] = Token

		local Success, Result = pcall(Manager.new, Player, Name)
		if not Success then
			if self.Tokens[Player] == Token then
				self.Tokens[Player] = nil
			end
			return nil
		end

		if self.Tokens[Player] ~= Token or Player.Parent == nil then
			if self.Tokens[Player] == Token then
				self.Tokens[Player] = nil
			end
			self:RemoveController(Result)
			return self.Controllers[Player]
		end

		self.Tokens[Player] = nil
		self.Controllers[Player] = Result
		self.Names[Player] = Name

		return Result
	end

	function Handler:Get(Player:Player)
		return self.Controllers[Player]
	end
	
	function Handler:RemoveController(Controller)
		if not Controller then return end
		if Controller.Delete then
			Controller:Delete()
		end
	end
	
	function Handler:Remove(Player:Player)
		local Controller = self.Controllers[Player]

		self.Controllers[Player] = nil
		self.Names[Player] = nil
		self.Tokens[Player] = nil
		
		self:RemoveController(Controller)
	end
	
	return Handler
end

return Roster