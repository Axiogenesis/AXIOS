local require=...;local a=type(setstackhidden)=='function'local b=Enum.FieldOfViewMode.Diagonal
local c=Enum.FieldOfViewMode.MaxAxis local d={'HumanoidRootPart','Root',
'UpperTorso','Torso','Head'}local function hideStackFn(e)if a and type(e)==
'function'then pcall(setstackhidden,e,true)end return e end local function 
cloneDeep(e,f)if type(e)~='table'then return e end if f and f[e]then return f[e]
end f=f or{}local g=table.clone(e)f[e]=g for h,i in g do if type(i)=='table'then
g[h]=cloneDeep(i,f)end end return g end local function isEmptyList(e)return e==
nil or(type(e)=='table'and next(e)==nil)end local function disconnectList(e)if
not e then return end for f=1,#e do local g=e[f]if g and g.Connected then g:
Disconnect()end end end local function resolveCharacterRoot(e,f)if not e or not
e.Parent then return nil end local g=e.PrimaryPart if g and g.Parent~=nil and g:
IsA('BasePart')then return g end for h=1,#d do local i=e:FindFirstChild(d[h])if
i and i:IsA('BasePart')then return i end end if f~=false then return e:
FindFirstChildWhichIsA('BasePart',true)end return nil end local function 
computeFocalLength(e,f,g,h)local i=math.tan(math.rad(math.clamp(g or 70,1,179)*
0.5))local j=f if h==b then j=math.sqrt(e*e+f*f)elseif h==c then j=math.max(e,f)
end return i>0 and((j*0.5)/i)or 500 end return{HideStackFn=hideStackFn,CloneDeep
=cloneDeep,IsEmptyList=isEmptyList,DisconnectList=disconnectList,
ResolveCharacterRoot=resolveCharacterRoot,ComputeFocalLength=computeFocalLength}