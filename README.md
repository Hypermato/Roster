# Roster
Roster is a shared generic controller handler per player for Roblox (Luau)
[@hypermato](https://github.com/Hypermato) on GitHub / @.hypermato on Discord

**Server and Client**

---

## API

### `Roster.CreateHandler(Configs: table) → Handler`

Creates a new Handler.

**Parameters**

| Name | Type | Description |
|---|---|---|
| `Configs` | `table` | Configuration for the Handler |

**Configuration**

| Name | Type | Description |
|---|---|---|
| `Manager` | `Manager` | Manager you want to set up the Handler for |
| `Name` | `string` | Name of the Manager |

**Example**

```lua
local Handler = Roster.CreateHandler({
    Manager = Manager_01,
    Name = "Manager_01"
})
```

---

### `Handler:Set(Player: Player, Name: string) → Controller?`

Basically `:Init()`.

Removes the current Controller and sets up a new Controller using `Manager.new()`.

Returns the existing Controller if there is one with the given Name.

Returns `nil` if the Player is `nil` or creation failed.

**Example**

```lua
local Controller = Handler:Set(Player, Name)

Controller:DoSomething()
```

---

### `Handler:Get(Player: Player) → Controller?`

Returns the current Controller or `nil`.

---

### `Handler:RemoveController(Controller: Controller) → ()`

Disconnects a Controller from the Player using `Controller:Delete()`.

---

### `Handler:Remove(Player: Player) → ()`

Removes the Controllers using `Controller:Delete()` and cancels pending `:Set()`.

Safe to call multiple times.
