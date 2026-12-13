local ENTRY  = __AXIOS_ENTRY__
local CHUNKS = __AXIOS_CHUNKS__

local globalEnv = type(getgenv) == "function" and getgenv() or _G
local debugLog  = globalEnv.AXIOS_DEBUG == true
local function trace(msg)
	if debugLog then
		print("[AXIOS] " .. msg)
	end
end

local baseUrl = (type(globalEnv.AXIOS_BASE_URL) == "string" and globalEnv.AXIOS_BASE_URL ~= "")
	and globalEnv.AXIOS_BASE_URL
	or "https://raw.githubusercontent.com/Axiogenesis/AXIOS/refs/heads/main/"
if baseUrl:sub(-1) ~= "/" then
	baseUrl = baseUrl .. "/"
end

local hasLoadstring = type(loadstring) == "function"
local bootHttpGet   = (function()
	local ok, fn = pcall(function() return game.HttpGet end)
	return (ok and type(fn) == "function") and fn or nil
end)()
local httpRequestFn = (function()
	local candidates = {
		request,
		http_request,
		type(http) == "table" and http.request or nil,
	}
	for i = 1, #candidates do
		if type(candidates[i]) == "function" then
			return candidates[i]
		end
	end
	return nil
end)()

local cachedHttpMode = nil
local function callGameHttpGet(url)
	return game:HttpGet(url)
end

local function tryHttpMode(mode, url)
	if mode == "namecall" then
		local ok, res = pcall(callGameHttpGet, url)
		if ok and type(res) == "string" and res ~= "" then return res end
	elseif mode == "cached" and bootHttpGet then
		local ok, res = pcall(bootHttpGet, game, url)
		if ok and type(res) == "string" and res ~= "" then return res end
	elseif mode == "request" and httpRequestFn then
		local ok, resp = pcall(httpRequestFn, { Url = url, Method = "GET" })
		if ok and type(resp) == "table" and type(resp.Body) == "string" and resp.Body ~= "" then
			local statusOk = (resp.Success ~= false)
				and (not resp.StatusCode or (resp.StatusCode >= 200 and resp.StatusCode < 300))
			if statusOk then return resp.Body end
		end
	end
	return nil
end

local function httpGet(url)
	task.wait()
	if cachedHttpMode then
		local res = tryHttpMode(cachedHttpMode, url)
		if res then return res end
	end
	local modes = { "namecall", "cached", "request" }
	for i = 1, #modes do
		local res = tryHttpMode(modes[i], url)
		if res then
			cachedHttpMode = modes[i]
			return res
		end
	end
	return nil
end

local readFileFn   = type(readfile)   == "function" and readfile   or nil
local writeFileFn  = type(writefile)  == "function" and writefile  or nil
local isFileFn     = type(isfile)     == "function" and isfile     or nil
local isFolderFn   = type(isfolder)   == "function" and isfolder   or nil
local makeFolderFn = type(makefolder) == "function" and makefolder or nil
local listFilesFn  = type(listfiles)  == "function" and listfiles  or nil
local delFileFn    = type(delfile)    == "function" and delfile    or nil

local hasFs         = readFileFn ~= nil and writeFileFn ~= nil and isFileFn ~= nil
local CACHE_ROOT    = "AXIOS"
local CACHE_DIR     = "AXIOS/cache"
local cacheDirReady = false

local function ensureCacheDir()
	if cacheDirReady or not hasFs then return end
	if isFolderFn and makeFolderFn then
		local okR, hasR = pcall(isFolderFn, CACHE_ROOT)
		if okR and not hasR then pcall(makeFolderFn, CACHE_ROOT) end
		local okD, hasD = pcall(isFolderFn, CACHE_DIR)
		if okD and not hasD then pcall(makeFolderFn, CACHE_DIR) end
	end
	cacheDirReady = true
end

local function cacheFileName(id, hash)
	return id .. "_" .. hash .. ".lua"
end

local function pruneOldChunk(id, keepName)
	if not (listFilesFn and delFileFn) then return end
	local okList, files = pcall(listFilesFn, CACHE_DIR)
	if not (okList and type(files) == "table") then return end
	local prefix = id .. "_"
	for i = 1, #files do
		local full = files[i]
		if type(full) == "string" then
			local name = full:match("[^/\\]+$")
			if name and name ~= keepName and name:sub(1, #prefix) == prefix and name:sub(-4) == ".lua" then
				pcall(delFileFn, full)
			end
		end
	end
end

local function compilePaced(id, src)
	if not hasLoadstring or type(src) ~= "string" or src == "" then
		return nil
	end
	trace("compile " .. id .. " (" .. tostring(#src) .. "B)")
	task.wait()
	local ok, fn = pcall(loadstring, src)
	return (ok and type(fn) == "function") and fn or nil
end

local MAX_HTTP_RETRIES = 3

local modules = {}
local loading = {}

local function fetchRaw(id, meta)
	local url = baseUrl .. meta.p
	local src = nil
	for attempt = 1, MAX_HTTP_RETRIES do
		trace("http-get " .. id .. " #" .. tostring(attempt))
		src = httpGet(url)
		if type(src) == "string" and src ~= "" then
			return src
		end
		if attempt < MAX_HTTP_RETRIES then
			task.wait(0.25 * attempt)
		end
	end
	return nil
end

local function loadStaleDiskFn(id, skipName)
	if not (hasFs and listFilesFn) then return nil end
	local okList, files = pcall(listFilesFn, CACHE_DIR)
	if not (okList and type(files) == "table") then return nil end
	local prefix = id .. "_"
	for i = #files, 1, -1 do
		local full = files[i]
		if type(full) == "string" then
			local name = full:match("[^/\\]+$")
			if name and name ~= skipName and name:sub(1, #prefix) == prefix and name:sub(-4) == ".lua" then
				local okRd, diskSrc = pcall(readFileFn, full)
				if okRd and type(diskSrc) == "string" and diskSrc ~= "" then
					trace("stale-cache " .. id)
					local fn = compilePaced(id, diskSrc)
					if fn then
						return fn
					end
				end
			end
		end
	end
	return nil
end

local function loadChunkFn(id, meta)
	local keepName = cacheFileName(id, meta.h)
	local cPath    = hasFs and (CACHE_DIR .. "/" .. keepName) or nil
	if cPath then
		local okEx, exists = pcall(isFileFn, cPath)
		if okEx and exists then
			local okRd, diskSrc = pcall(readFileFn, cPath)
			if okRd and type(diskSrc) == "string" and diskSrc ~= "" then
				trace("cache-hit " .. id)
				local fn = compilePaced(id, diskSrc)
				if fn then
					return fn
				end
				if delFileFn then
					pcall(delFileFn, cPath)
				end
			end
		end
	end

	local netSrc = fetchRaw(id, meta)
	if netSrc then
		local fn = compilePaced(id, netSrc)
		if fn then
			if cPath then
				task.wait()
				ensureCacheDir()
				if pcall(writeFileFn, cPath, netSrc) then
					task.defer(pruneOldChunk, id, keepName)
				end
			end
			return fn
		end
	end

	return loadStaleDiskFn(id, keepName)
end

local function requireChunk(id)
	local hit = modules[id]
	if hit then
		return hit.v
	end
	local meta = CHUNKS[id]
	if not meta then
		error("[AXIOS] unknown chunk: " .. tostring(id))
	end
	if loading[id] then
		while loading[id] do
			task.wait()
		end
		local after = modules[id]
		if after then return after.v end
	end

	loading[id] = true
	local fn = loadChunkFn(id, meta)
	if not fn then
		loading[id] = nil
		error("[AXIOS] failed to load chunk: " .. tostring(id))
	end
	trace("exec " .. id)
	local ok, result = pcall(fn, requireChunk)
	loading[id] = nil
	if not ok then
		error(result)
	end
	trace("done " .. id)
	modules[id] = { v = result }
	return result
end

return requireChunk(ENTRY)
