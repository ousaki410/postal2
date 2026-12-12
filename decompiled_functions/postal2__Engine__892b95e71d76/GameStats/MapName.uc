Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameStats.MapName'
function MapName()
{
	local string ReturnValue;

	tab = __NFUN_112__("", __NFUN_236__(9));
	MapName = __NFUN_112__("", GetMapFileName());
	// End:0x4F
	if(__NFUN_155__(__NFUN_126__(MapName, ".ut2"), -1))
	{
		MapName = __NFUN_128__(MapName, __NFUN_126__(MapName, ".ut2"));
	}
	ReplaceText(MapName, tab, "_");
	return MapName;
	return;
}
