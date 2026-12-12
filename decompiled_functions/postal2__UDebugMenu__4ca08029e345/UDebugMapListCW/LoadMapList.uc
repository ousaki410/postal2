Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugMapListCW.LoadMapList'
function LoadMapList()
{
	local string FirstMap;

	FirstMap = GetPlayerOwner().__NFUN_539__("", "", 0);
	NextMap = FirstMap;
	J0x23:

	// End:0xE5 [Loop If]
	if(__NFUN_129__(__NFUN_124__(FirstMap, TestMap)))
	{
		L = UDebugMapList(MapList.Items.Append(Class'UDebugMenu.UDebugMapList'));
		L.MapName = NextMap;
		// End:0xA8
		if(__NFUN_124__(__NFUN_234__(NextMap, 4), ".fuk"))
		{
			L.DisplayName = __NFUN_128__(NextMap, __NFUN_147__(__NFUN_125__(NextMap), 4));			
		}
		else
		{
			L.DisplayName = NextMap;
		}
		NextMap = GetPlayerOwner().__NFUN_539__("", NextMap, 1);
		TestMap = NextMap;
		// [Loop Continue]
		goto J0x23;
	}
	MapList.Sort();
	return;
}
