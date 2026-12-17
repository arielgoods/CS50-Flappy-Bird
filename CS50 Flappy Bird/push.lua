local push = {}

push.__index = push

function push:setupScreen(virtualWidth, virtualHeight, windowWidth, windowHeight, settings)
	self.virtualWidth = virtualWidth
	self.virtualHeight = virtualHeight

	local modeSettings = {
		fullscreen = false,
		resizable = false,
		vsync = 1
	}

	for key, value in pairs(settings or {}) do
		modeSettings[key] = value
	end

	local success, message = love.window.setMode(windowWidth, windowHeight, modeSettings)
	if not success then
		error(message or 'Unable to set the game window mode')
	end

	self.canvas = love.graphics.newCanvas(virtualWidth, virtualHeight)
	self:resize(love.graphics.getDimensions())
end

function push:resize(width, height)
	self.windowWidth = width
	self.windowHeight = height
	self.scale = math.min(width / self.virtualWidth, height / self.virtualHeight)
	self.offsetX = math.floor((width - self.virtualWidth * self.scale) / 2)
	self.offsetY = math.floor((height - self.virtualHeight * self.scale) / 2)
end

function push:start()
	love.graphics.push('all')
	love.graphics.setCanvas(self.canvas)
	love.graphics.clear(0, 0, 0, 1)
	love.graphics.origin()
end

function push:finish()
	love.graphics.setCanvas()
	love.graphics.origin()
	love.graphics.setColor(1, 1, 1, 1)
	love.graphics.draw(
		self.canvas,
		self.offsetX,
		self.offsetY,
		0,
		self.scale,
		self.scale
	)
	love.graphics.pop()
end

return setmetatable({}, push)
