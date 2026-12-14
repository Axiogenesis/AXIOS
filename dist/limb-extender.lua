local a='core'local b={util={p='dist/chunks/util.lua',h='2306eef7'},http={p=
'dist/chunks/http.lua',h='05d1baed'},icons={p='dist/chunks/icons.lua',h=
'4ee2b960'},manager={p='dist/chunks/manager.lua',h='999ae463'},esp={p=
'dist/chunks/esp.lua',h='292347a7'},chams={p='dist/chunks/chams.lua',h=
'0d120665'},core={p='dist/chunks/core.lua',h='aedbce15'},ui={p=
'dist/chunks/ui.lua',h='e473059d'}}local c=type(getgenv)=='function'and getgenv(
)or _G local d=c.AXIOS_DEBUG==true local function trace(e)if d then print(
'[AXIOS] '..e)end end local e=(type(c.AXIOS_BASE_URL)=='string'and c.
AXIOS_BASE_URL~='')and c.AXIOS_BASE_URL or
[[https://raw.githubusercontent.com/Axiogenesis/AXIOS/refs/heads/main/]]if e:
sub(-1)~='/'then e=e..'/'end local f=type(loadstring)=='function'local g=(
function()local g,h=pcall(function()return game.HttpGet end)return(g and type(h)
=='function')and h or nil end)()local h=(function()local h={request,http_request
,type(http)=='table'and http.request or nil}for i=1,#h do if type(h[i])==
'function'then return h[i]end end return nil end)()local i local function 
callGameHttpGet(j)return game:HttpGet(j)end local function tryHttpMode(j,k)if j
=='namecall'then local l,m=pcall(callGameHttpGet,k)if l and type(m)=='string'and
m~=''then return m end elseif j=='cached'and g then local l,m=pcall(g,game,k)if
l and type(m)=='string'and m~=''then return m end elseif j=='request'and h then
local l,m=pcall(h,{Url=k,Method='GET'})if l and type(m)=='table'and type(m.Body)
=='string'and m.Body~=''then local n=(m.Success~=false)and(not m.StatusCode or(m
.StatusCode>=200 and m.StatusCode<300))if n then return m.Body end end end
return nil end local function httpGet(j)task.wait()if i then local k=
tryHttpMode(i,j)if k then return k end end local k={'namecall','cached',
'request'}for l=1,#k do local m=tryHttpMode(k[l],j)if m then i=k[l]return m end
end return nil end local j=type(readfile)=='function'and readfile or nil local k
=type(writefile)=='function'and writefile or nil local l=type(isfile)==
'function'and isfile or nil local m=type(isfolder)=='function'and isfolder or
nil local n=type(makefolder)=='function'and makefolder or nil local o=type(
listfiles)=='function'and listfiles or nil local p=type(delfile)=='function'and
delfile or nil local q=j~=nil and k~=nil and l~=nil local r='AXIOS'local s=
'AXIOS/cache'local t=false local function ensureCacheDir()if t or not q then
return end if m and n then local u,v=pcall(m,r)if u and not v then pcall(n,r)end
local w,x=pcall(m,s)if w and not x then pcall(n,s)end end t=true end local 
function cacheFileName(u,v)return u..'_'..v..'.lua'end local function 
pruneOldChunk(u,v)if not(o and p)then return end local w,x=pcall(o,s)if not(w
and type(x)=='table')then return end local y=u..'_'for z=1,#x do local A=x[z]if
type(A)=='string'then local B=A:match('[^/\\]+$')if B and B~=v and B:sub(1,#y)==
y and B:sub(-4)=='.lua'then pcall(p,A)end end end end local function 
compilePaced(u,v)if not f or type(v)~='string'or v==''then return nil end trace(
'compile '..u..' ('..tostring(#v)..'B)')task.wait()local w,x=pcall(loadstring,v)
return(w and type(x)=='function')and x or nil end local u=3 local v={}local w={}
local function fetchRaw(x,y)local z=e..y.p local A for B=1,u do trace(
'http-get '..x..' #'..tostring(B))A=httpGet(z)if type(A)=='string'and A~=''then
return A end if B<u then task.wait(0.25*B)end end return nil end local function 
loadStaleDiskFn(x,y)if not(q and o)then return nil end local z,A=pcall(o,s)if
not(z and type(A)=='table')then return nil end local B=x..'_'for C=#A,1,-1 do
local D=A[C]if type(D)=='string'then local E=D:match('[^/\\]+$')if E and E~=y
and E:sub(1,#B)==B and E:sub(-4)=='.lua'then local F,G=pcall(j,D)if F and type(G
)=='string'and G~=''then trace('stale-cache '..x)local H=compilePaced(x,G)if H
then return H end end end end end return nil end local function loadChunkFn(x,y)
local z=cacheFileName(x,y.h)local A=q and(s..'/'..z)or nil if A then local B,C=
pcall(l,A)if B and C then local D,E=pcall(j,A)if D and type(E)=='string'and E~=
''then trace('cache-hit '..x)local F=compilePaced(x,E)if F then return F end if
p then pcall(p,A)end end end end local B=fetchRaw(x,y)if B then local C=
compilePaced(x,B)if C then if A then task.wait()ensureCacheDir()if pcall(k,A,B)
then task.defer(pruneOldChunk,x,z)end end return C end end return
loadStaleDiskFn(x,z)end local function requireChunk(x)local y=v[x]if y then
return y.v end local z=b[x]if not z then error('[AXIOS] unknown chunk: '..
tostring(x))end if w[x]then while w[x]do task.wait()end local A=v[x]if A then
return A.v end end w[x]=true local A=loadChunkFn(x,z)if not A then w[x]=nil
error('[AXIOS] failed to load chunk: '..tostring(x))end trace('exec '..x)local B
,C=pcall(A,requireChunk)w[x]=nil if not B then error(C)end trace('done '..x)v[x]
={v=C}return C end return requireChunk(a)