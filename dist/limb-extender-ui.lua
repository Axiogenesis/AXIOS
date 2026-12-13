local a='ui'local b={'util','http','icons','manager','core','ui'}local c={util={
p='dist/chunks/util.lua',h='429844ab'},http={p='dist/chunks/http.lua',h=
'05d1baed'},icons={p='dist/chunks/icons.lua',h='2df7d5f3'},manager={p=
'dist/chunks/manager.lua',h='9c3b5ca0'},esp={p='dist/chunks/esp.lua',h=
'f6614a53'},chams={p='dist/chunks/chams.lua',h='ab5e1043'},core={p=
'dist/chunks/core.lua',h='e646b959'},ui={p='dist/chunks/ui.lua',h='11b99c46'}}
local d=type(getgenv)=='function'and getgenv()or _G local e=(type(d.
AXIOS_BASE_URL)=='string'and d.AXIOS_BASE_URL~='')and d.AXIOS_BASE_URL or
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
return nil end local function httpGet(j)if i then local k=tryHttpMode(i,j)if k
then return k end end local k={'namecall','cached','request'}for l=1,#k do local
m=tryHttpMode(k[l],j)if m then i=k[l]return m end end return nil end local j=
type(readfile)=='function'and readfile or nil local k=type(writefile)==
'function'and writefile or nil local l=type(isfile)=='function'and isfile or nil
local m=type(isfolder)=='function'and isfolder or nil local n=type(makefolder)==
'function'and makefolder or nil local o=type(listfiles)=='function'and listfiles
or nil local p=type(delfile)=='function'and delfile or nil local q=j~=nil and k
~=nil and l~=nil local r='AXIOS'local s='AXIOS/cache'local t=false
local function ensureCacheDir()if t or not q then return end if m and n then
local u,v=pcall(m,r)if u and not v then pcall(n,r)end local w,x=pcall(m,s)if w
and not x then pcall(n,s)end end t=true end local function cacheFileName(u,v)
return u..'_'..v..'.lua'end local function cacheFilePath(u,v)return s..'/'..
cacheFileName(u,v)end local function pruneOldChunk(u,v)if not(o and p)then
return end local w,x=pcall(o,s)if not(w and type(x)=='table')then return end
local y=u..'_'for z=1,#x do local A=x[z]if type(A)=='string'then local B=A:
match('[^/\\]+$')if B and B~=v and B:sub(1,#y)==y and B:sub(-4)=='.lua'then
pcall(p,A)end end end end local u=0 local function compilePaced(v)if not f or
type(v)~='string'or v==''then return nil end local w=os.clock()if u>0 and(w-u)<
0.008 then task.wait()end u=os.clock()local x,y=pcall(loadstring,v)return(x and
type(y)=='function')and y or nil end local v={}local w={}local x={}local y={}
local function fetchRaw(z,A)local B=x[z]if B~=nil then return B or nil end if y[
z]then while y[z]do task.wait()end return x[z]or nil end y[z]=true local C=
httpGet(e..A.p)x[z]=C or false y[z]=nil return C end local function loadChunkFn(
z,A)local B=q and cacheFilePath(z,A.h)or nil if B then local C,D=pcall(l,B)if C
and D then local E,F=pcall(j,B)if E and type(F)=='string'and F~=''then local G=
compilePaced(F)if G then return G end if p then pcall(p,B)end end end end local
C=fetchRaw(z,A)if not C then return nil end local D=compilePaced(C)if not D then
return nil end if B then ensureCacheDir()if pcall(k,B,C)then pruneOldChunk(z,
cacheFileName(z,A.h))end end return D end local function requireChunk(z)local A=
v[z]if A then return A.v end local B=c[z]if not B then error(
'[AXIOS] unknown chunk: '..tostring(z))end if w[z]then while w[z]do task.wait()
end local C=v[z]if C then return C.v end end w[z]=true local C=loadChunkFn(z,B)
if not C then w[z]=nil error('[AXIOS] failed to load chunk: '..tostring(z))end
local D,E=pcall(C,requireChunk)w[z]=nil if not D then error(E)end v[z]={v=E}
return E end if type(b)=='table'then for z=1,#b do local A=b[z]local B=c[A]if B
then local C=false if q then local D,E=pcall(l,cacheFilePath(A,B.h))C=D and E==
true end if not C then task.spawn(fetchRaw,A,B)end end end end return
requireChunk(a)