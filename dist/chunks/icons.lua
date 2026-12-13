local require=...;local a=require('http')local b=(function()if type(getcustomasset)=='function'
then return getcustomasset end if type(getsynasset)=='function'then return
getsynasset end return nil end)()local c=type(writefile)=='function'and
writefile or nil local d=type(isfile)=='function'and isfile or nil local e=type(
isfolder)=='function'and isfolder or nil local f=type(makefolder)=='function'and
makefolder or nil local g=type(listfiles)=='function'and listfiles or nil local
h=type(delfile)=='function'and delfile or nil local i='\137PNG\r\n\26\n'local j=
'AXIOS'local k='AXIOS/icons'local l='v1'local m=
[[https://raw.githubusercontent.com/Axiogenesis/AXIOS/main/assets/icons/]]local
n=2.5 local o={}local p=m local q={}local r=false local s=false local function
isSupported()return b~=nil and c~=nil and d~=nil end local function
ensureCacheDir()if r then return true end if e and f then local t,u=pcall(e,j)if
t and not u then pcall(f,j)end local v,w=pcall(e,k)if v and not w then pcall(f,k
)end end r=true return true end local function pruneStaleCache()if s or not(g
and h)then return end s=true local t,u=pcall(g,k)if not(t and type(u)=='table')
then return end local v=l..'_'for w=1,#u do local x=u[w]if type(x)=='string'then
local y=x:match('[^/\\]+$')if y and y:sub(-4)=='.png'and y:sub(1,#v)~=v then
pcall(h,x)end end end end local function getCachePath(t)return k..'/'..l..'_'..t
..'.png'end local function isValidPng(t)return type(t)=='string'and#t>24 and t:
sub(1,8)==i end function o.IsSupported()return isSupported()end function o.
SetBaseUrl(t)if type(t)=='string'and t~=''then p=t:sub(-1)=='/'and t or(t..'/')
end end function o.Get(t)if type(t)~='string'or t==''then return nil end local u
=q[t]if u~=nil then return u or nil end if not isSupported()then return nil end
ensureCacheDir()pruneStaleCache()local v=getCachePath(t)local w,x=pcall(d,v)if
not(w and x)then local y=a.Get(p..t..'.png')if not isValidPng(y)then return nil
end local z=pcall(c,v,y)if not z then return nil end end local y,z=pcall(b,v)if
y and type(z)=='string'and z~=''then q[t]=z return z end return nil end function
o.Preload(t,u)local v={}if type(t)~='table'or not isSupported()then return v end
ensureCacheDir()pruneStaleCache()local w=0 for x=1,#t do local y=t[x]if type(y)
=='string'and y~=''then local z=q[y]if z then v[y]=z else local A=getCachePath(y
)local B,C=pcall(d,A)if B and C then local D,E=pcall(b,A)if D and type(E)==
'string'and E~=''then q[y]=E v[y]=E end else w=w+1 task.spawn(function()local D=
o.Get(y)if D then v[y]=D end w=w-1 end)end end end end local x=type(u)=='number'
and u or n if w>0 and x>0 then local y=os.clock()+x while w>0 and os.clock()<y
do task.wait(0.05)end end return v end return o