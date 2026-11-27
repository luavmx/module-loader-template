local controllers = {}
local controllerMarker = "Controller"

local longInit = 0.5

local loadStart = tick()

-- init
for _, controller in pairs(script:WaitForChild("Controllers"):GetDescendants()) do
	if string.match(controller.Name, controllerMarker) and controller:IsA("ModuleScript") then
		local requiredController = require(controller)
		
		if requiredController.Init then
			local initStart = tick()
			
			requiredController:Init()
			
			local initTime = tick() - initStart
			
			if initTime > longInit then
				warn(`Controller {controller.Name} took more than {longInit} to init ({initTime})`)
			end
		end
		
		controllers[controller] = requiredController
	end
end

-- start
for _, requiredController in pairs(controllers) do
	if requiredController.Start then
		task.spawn(requiredController.Start)
	end
end

-- end
print(`Client loaded in {tick() - loadStart}`)
