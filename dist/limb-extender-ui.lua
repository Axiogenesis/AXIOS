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
type(y)=='function')and y or nil end local v=3 local w=2 local x={}local y={}
local z={}local A={}local function fetchRaw(B,C)local D=z[B]if type(D)=='string'
and D~=''then return D end if A[B]then while A[B]do task.wait()end local E=z[B]
if type(E)=='string'and E~=''then return E end end A[B]=true local E=e..C.p
local F for G=1,v do F=httpGet(E)if type(F)=='string'and F~=''then break end if
G<v then task.wait(0.25*G)end end if type(F)=='string'and F~=''then z[B]=F end A
[B]=nil return F end local function loadStaleDiskFn(B,C)if not(q and o)then
return nil end local D,E=pcall(o,s)if not(D and type(E)=='table')then return nil
end local F=B..'_'for G=#E,1,-1 do local H=E[G]if type(H)=='string'then local I=
H:match('[^/\\]+$')if I and I~=C and I:sub(1,#F)==F and I:sub(-4)=='.lua'then
local J,K=pcall(j,H)if J and type(K)=='string'and K~=''then local L=
compilePaced(K)if L then return L end end end end end return nil end
local function loadChunkFn(B,C)local D=cacheFileName(B,C.h)local E=q and(s..'/'
..D)or nil if E then local F,G=pcall(l,E)if F and G then local H,I=pcall(j,E)if
H and type(I)=='string'and I~=''then local J=compilePaced(I)if J then return J
end if p then pcall(p,E)end end end end local F=fetchRaw(B,C)if F then local G=
compilePaced(F)if G then if E then ensureCacheDir()if pcall(k,E,F)then
pruneOldChunk(B,D)end end return G end z[B]=nil end return loadStaleDiskFn(B,D)
end local function requireChunk(B)local C=x[B]if C then return C.v end local D=c
[B]if not D then error('[AXIOS] unknown chunk: '..tostring(B))end if y[B]then
while y[B]do task.wait()end local E=x[B]if E then return E.v end end y[B]=true
local E=loadChunkFn(B,D)if not E then y[B]=nil error(
'[AXIOS] failed to load chunk: '..tostring(B))end local F,G=pcall(E,requireChunk
)y[B]=nil if not F then error(G)end x[B]={v=G}return G end if type(b)=='table'
then local B={}for C=1,#b do local D=b[C]local E=c[D]if E then local F=false if
q then local G,H=pcall(l,cacheFilePath(D,E.h))F=G and H==true end if not F then
B[#B+1]=D end end end if#B>0 then local C=0 local D=math.min(w,#B)for E=1,D do
task.spawn(function()while true do C=C+1 local F=B[C]if not F then break end
fetchRaw(F,c[F])end end)end end end return requireChunk(a)