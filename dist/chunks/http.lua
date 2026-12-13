local require=...;local a=type(loadstring)=='function'local b=(function()local b,c=pcall(function(
)return game.HttpGet end)return(b and type(c)=='function')and c or nil end)()
local c=(function()local c={request,http_request,type(http)=='table'and http.
request or nil}for d=1,#c do if type(c[d])=='function'then return c[d]end end
return nil end)()local d local function callGameHttpGet(e)return game:HttpGet(e)
end local function tryHttpMode(e,f)if e=='namecall'then local g,h=pcall(
callGameHttpGet,f)if g and type(h)=='string'and h~=''then return h end elseif e
=='cached'and b then local g,h=pcall(b,game,f)if g and type(h)=='string'and h~=
''then return h end elseif e=='request'and c then local g,h=pcall(c,{Url=f,
Method='GET'})if g and type(h)=='table'and type(h.Body)=='string'and h.Body~=''
then local i=(h.Success~=false)and(not h.StatusCode or(h.StatusCode>=200 and h.
StatusCode<300))if i then return h.Body end end end return nil end local e={}
function e.Get(f)if type(f)~='string'or f==''then return nil end if d then
return tryHttpMode(d,f)end local g={'namecall','cached','request'}for h=1,#g do
local i=tryHttpMode(g[h],f)if i then d=g[h]return i end end return nil end
function e.Compile(f)if not a or type(f)~='string'or f==''then return nil end
local g,h=pcall(loadstring,f)return(g and type(h)=='function')and h or nil end
function e.FetchFn(f)local g=e.Get(f)return g and e.Compile(g)or nil end
function e.LoadURL(f,g,...)local h=e.FetchFn(f)if h then local i,j=pcall(h,...)
if i and(not g or j)then return true,j end end return false,nil end return e