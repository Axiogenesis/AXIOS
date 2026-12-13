local hasLoadstring = type(loadstring) == "function"

local bootHttpGet = (function()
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
			local statusOk = (resp.Success ~= false) and (not resp.StatusCode or (resp.StatusCode >= 200 and resp.StatusCode < 300))
			if statusOk then return resp.Body end
		end
	end
	return nil
end

local Http = {}

function Http.Get(url)
	if type(url) ~= "string" or url == "" then return nil end
	if cachedHttpMode then
		return tryHttpMode(cachedHttpMode, url)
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

function Http.Compile(source)
	if not hasLoadstring or type(source) ~= "string" or source == "" then
		return nil
	end
	local ok, fn = pcall(loadstring, source)
	return (ok and type(fn) == "function") and fn or nil
end

function Http.FetchFn(url)
	local source = Http.Get(url)
	return source and Http.Compile(source) or nil
end

function Http.LoadURL(url, requireResult, ...)
	local fn = Http.FetchFn(url)
	if fn then
		local okRun, result = pcall(fn, ...)
		if okRun and (not requireResult or result) then
			return true, result
		end
	end
	return false, nil
end

return Http
