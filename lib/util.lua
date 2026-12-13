local hasSetStackHidden = type(setstackhidden) == "function"

local FOV_DIAGONAL = Enum.FieldOfViewMode.Diagonal
local FOV_MAX_AXIS = Enum.FieldOfViewMode.MaxAxis

local ROOT_PART_NAMES = {
	"HumanoidRootPart",
	"Root",
	"UpperTorso",
	"Torso",
	"Head",
}

local function hideStackFn(fn)
	if hasSetStackHidden and type(fn) == "function" then
		pcall(setstackhidden, fn, true)
	end
	return fn
end

local function cloneDeep(src, seen)
	if type(src) ~= "table" then return src end
	if seen and seen[src] then return seen[src] end
	seen = seen or {}
	local copy = table.clone(src)
	seen[src] = copy
	for k, v in copy do
		if type(v) == "table" then
			copy[k] = cloneDeep(v, seen)
		end
	end
	return copy
end

local function isEmptyList(t)
	return t == nil or (type(t) == "table" and next(t) == nil)
end

local function disconnectList(conns)
	if not conns then return end
	for i = 1, #conns do
		local conn = conns[i]
		if conn and conn.Connected then
			conn:Disconnect()
		end
	end
end

local function resolveCharacterRoot(char, allowFallbackSearch)
	if not char or not char.Parent then return nil end
	local primary = char.PrimaryPart
	if primary and primary.Parent ~= nil and primary:IsA("BasePart") then
		return primary
	end
	for i = 1, #ROOT_PART_NAMES do
		local part = char:FindFirstChild(ROOT_PART_NAMES[i])
		if part and part:IsA("BasePart") then
			return part
		end
	end
	if allowFallbackSearch ~= false then
		return char:FindFirstChildWhichIsA("BasePart", true)
	end
	return nil
end

local function computeFocalLength(vpX, vpY, fov, fovMode)
	local halfTan = math.tan(math.rad(math.clamp(fov or 70, 1, 179) * 0.5))
	local refAxis = vpY
	if fovMode == FOV_DIAGONAL then
		refAxis = math.sqrt(vpX * vpX + vpY * vpY)
	elseif fovMode == FOV_MAX_AXIS then
		refAxis = math.max(vpX, vpY)
	end
	return halfTan > 0 and ((refAxis * 0.5) / halfTan) or 500
end

return {
	HideStackFn          = hideStackFn,
	CloneDeep            = cloneDeep,
	IsEmptyList          = isEmptyList,
	DisconnectList       = disconnectList,
	ResolveCharacterRoot = resolveCharacterRoot,
	ComputeFocalLength   = computeFocalLength,
}
