local services = {}
local serviceMarker = "Service"

local longInit = 0.5

local loadStart = tick()

-- init
for _, service in pairs(script:WaitForChild("Services"):GetDescendants()) do
	if string.match(service.Name, serviceMarker) and service:IsA("ModuleScript") then
		local requiredService = require(service)

		if requiredService.Init then
			local initStart = tick()

			requiredService:Init()

			local initTime = tick() - initStart

			if initTime > longInit then
				warn(`Service {service.Name} took more than {longInit} to init ({initTime})`)
			end
		end

		services[service] = requiredService
	end
end

-- start
for _, requiredService in pairs(services) do
	if requiredService.Start then
		task.spawn(requiredService.Start)
	end
end

-- end
print(`Server loaded in {tick() - loadStart}`)
