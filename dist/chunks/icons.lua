local require=...;local a=require('http')local b=(function()if type(getcustomasset)=='function'
then return getcustomasset end if type(getsynasset)=='function'then return
getsynasset end return nil end)()local c=type(writefile)=='function'and
writefile or nil local d=type(isfile)=='function'and isfile or nil local e=type(
isfolder)=='function'and isfolder or nil local f=type(makefolder)=='function'and
makefolder or nil local g=type(listfiles)=='function'and listfiles or nil local
h=type(delfile)=='function'and delfile or nil local i='\137PNG\r\n\26\n'local j=
'AXIOS'local k='AXIOS/icons'local l='v1'local m=
[[https://raw.githubusercontent.com/Axiogenesis/AXIOS/main/assets/icons/]]local
n=2.5 local o={}local p=m local q={}local r=false local s=false local t={}local
u={}local v=false local function isSupported()return b~=nil and c~=nil and d~=
nil end local function ensureCacheDir()if r then return true end if e and f then
local w,x=pcall(e,j)if w and not x then pcall(f,j)end local y,z=pcall(e,k)if y
and not z then pcall(f,k)end end r=true return true end local function 
pruneStaleCache()if s or not(g and h)then return end s=true local w,x=pcall(g,k)
if not(w and type(x)=='table')then return end local y=l..'_'for z=1,#x do local
A=x[z]if type(A)=='string'then local B=A:match('[^/\\]+$')if B and B:sub(-4)==
'.png'and B:sub(1,#y)~=y then pcall(h,A)end end end end local function 
getCachePath(w)return k..'/'..l..'_'..w..'.png'end local function isValidPng(w)
return type(w)=='string'and#w>24 and w:sub(1,8)==i end function o.IsSupported()
return isSupported()end function o.SetBaseUrl(w)if type(w)=='string'and w~=''
then p=w:sub(-1)=='/'and w or(w..'/')end end function o.Get(w)if type(w)~=
'string'or w==''then return nil end local x=q[w]if x~=nil then return x or nil
end if not isSupported()then return nil end ensureCacheDir()pruneStaleCache()
local y=getCachePath(w)local z,A=pcall(d,y)if not(z and A)then local B=a.Get(p..
w..'.png')if not isValidPng(B)then return nil end local C=pcall(c,y,B)if not C
then return nil end end local B,C=pcall(b,y)if B and type(C)=='string'and C~=''
then q[w]=C return C end return nil end local function startDownloadWorker()if v
then return end v=true task.spawn(function()while#t>0 do local w=table.remove(t,
1)u[w]=nil if not q[w]then task.wait()o.Get(w)end end v=false end)end function o
.Preload(w,x)local y={}if type(w)~='table'or not isSupported()then return y end
ensureCacheDir()pruneStaleCache()local z={}for A=1,#w do local B=w[A]if type(B)
=='string'and B~=''then local C=q[B]if C then y[B]=C else local D=getCachePath(B
)local E,F=pcall(d,D)if E and F then local G,H=pcall(b,D)if G and type(H)==
'string'and H~=''then q[B]=H y[B]=H end else z[#z+1]=B if not u[B]then u[B]=true
t[#t+1]=B end end end end end if#z>0 then startDownloadWorker()end local A=type(
x)=='number'and x or n if#z>0 and A>0 then local B=os.clock()+A while os.clock()
<B do local C=0 for D=1,#z do local E=z[D]if q[E]then y[E]=q[E]else C=C+1 end
end if C==0 then break end task.wait(0.05)end end return y end return o