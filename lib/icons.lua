local http = require("./http")

local getCustomAssetFn = (function()
	if type(getcustomasset) == "function" then return getcustomasset end
	if type(getsynasset) == "function" then return getsynasset end
	return nil
end)()

local writeFileFn  = type(writefile)  == "function" and writefile  or nil
local isFileFn     = type(isfile)     == "function" and isfile     or nil
local isFolderFn   = type(isfolder)   == "function" and isfolder   or nil
local makeFolderFn = type(makefolder) == "function" and makefolder or nil
local listFilesFn  = type(listfiles)  == "function" and listfiles  or nil
local delFileFn    = type(delfile)    == "function" and delfile    or nil

local PNG_SIGNATURE           = "\137PNG\r\n\026\n"
local CACHE_ROOT              = "AXIOS"
local CACHE_DIR               = "AXIOS/icons"
local CACHE_VERSION           = "v1"
local DEFAULT_BASE_URL        = "https://raw.githubusercontent.com/Axiogenesis/AXIOS/main/assets/icons/"
local DEFAULT_PRELOAD_TIMEOUT = 2.5

local Icons = {}

local baseUrl        = DEFAULT_BASE_URL
local assetCache     = {}
local cacheDirReady  = false
local stalePruned    = false
local downloadQueue  = {}
local queuedSet      = {}
local workerRunning  = false

local function isSupported()
	return getCustomAssetFn ~= nil and writeFileFn ~= nil and isFileFn ~= nil
end

local function ensureCacheDir()
	if cacheDirReady then return true end
	if isFolderFn and makeFolderFn then
		local okRoot, hasRoot = pcall(isFolderFn, CACHE_ROOT)
		if okRoot and not hasRoot then
			pcall(makeFolderFn, CACHE_ROOT)
		end
		local okDir, hasDir = pcall(isFolderFn, CACHE_DIR)
		if okDir and not hasDir then
			pcall(makeFolderFn, CACHE_DIR)
		end
	end
	cacheDirReady = true
	return true
end

local function pruneStaleCache()
	if stalePruned or not (listFilesFn and delFileFn) then return end
	stalePruned = true
	local okList, files = pcall(listFilesFn, CACHE_DIR)
	if not (okList and type(files) == "table") then return end
	local currentPrefix = CACHE_VERSION .. "_"
	for i = 1, #files do
		local fullPath = files[i]
		if type(fullPath) == "string" then
			local fileName = fullPath:match("[^/\\]+$")
			if fileName and fileName:sub(-4) == ".png" and fileName:sub(1, #currentPrefix) ~= currentPrefix then
				pcall(delFileFn, fullPath)
			end
		end
	end
end

local function getCachePath(name)
	return CACHE_DIR .. "/" .. CACHE_VERSION .. "_" .. name .. ".png"
end

local function isValidPng(bytes)
	return type(bytes) == "string" and #bytes > 24 and bytes:sub(1, 8) == PNG_SIGNATURE
end

function Icons.IsSupported()
	return isSupported()
end

function Icons.SetBaseUrl(url)
	if type(url) == "string" and url ~= "" then
		baseUrl = url:sub(-1) == "/" and url or (url .. "/")
	end
end

function Icons.Get(name)
	if type(name) ~= "string" or name == "" then return nil end
	local cached = assetCache[name]
	if cached ~= nil then
		return cached or nil
	end
	if not isSupported() then
		return nil
	end

	ensureCacheDir()
	pruneStaleCache()

	local path = getCachePath(name)
	local okExists, exists = pcall(isFileFn, path)
	if not (okExists and exists) then
		local bytes = http.Get(baseUrl .. name .. ".png")
		if not isValidPng(bytes) then
			return nil
		end
		local okWrite = pcall(writeFileFn, path, bytes)
		if not okWrite then
			return nil
		end
	end

	local okAsset, assetId = pcall(getCustomAssetFn, path)
	if okAsset and type(assetId) == "string" and assetId ~= "" then
		assetCache[name] = assetId
		return assetId
	end
	return nil
end

local function startDownloadWorker()
	if workerRunning then return end
	workerRunning = true
	task.spawn(function()
		while #downloadQueue > 0 do
			local name = table.remove(downloadQueue, 1)
			queuedSet[name] = nil
			if not assetCache[name] then
				task.wait()
				Icons.Get(name)
			end
		end
		workerRunning = false
	end)
end

function Icons.Preload(names, timeout)
	local result = {}
	if type(names) ~= "table" or not isSupported() then
		return result
	end

	ensureCacheDir()
	pruneStaleCache()

	local missing = {}
	for i = 1, #names do
		local name = names[i]
		if type(name) == "string" and name ~= "" then
			local cached = assetCache[name]
			if cached then
				result[name] = cached
			else
				local path = getCachePath(name)
				local okExists, exists = pcall(isFileFn, path)
				if okExists and exists then
					local okAsset, assetId = pcall(getCustomAssetFn, path)
					if okAsset and type(assetId) == "string" and assetId ~= "" then
						assetCache[name] = assetId
						result[name] = assetId
					end
				else
					missing[#missing + 1] = name
					if not queuedSet[name] then
						queuedSet[name] = true
						downloadQueue[#downloadQueue + 1] = name
					end
				end
			end
		end
	end

	if #missing > 0 then
		startDownloadWorker()
	end

	local waitTimeout = type(timeout) == "number" and timeout or DEFAULT_PRELOAD_TIMEOUT
	if #missing > 0 and waitTimeout > 0 then
		local deadline = os.clock() + waitTimeout
		while os.clock() < deadline do
			local remaining = 0
			for i = 1, #missing do
				local name = missing[i]
				if assetCache[name] then
					result[name] = assetCache[name]
				else
					remaining = remaining + 1
				end
			end
			if remaining == 0 then break end
			task.wait(0.05)
		end
	end

	return result
end

return Icons
