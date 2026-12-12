Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopGameMapListCW.LoadMapList'
function LoadMapList()
{
	local string FirstMap;

	FirstMap = GetPlayerOwner().__NFUN_539__("", "", 0);
	NextMap = FirstMap;
	J0x23:

	// End:0x10E [Loop If]
	if(__NFUN_129__(__NFUN_124__(FirstMap, TestMap)))
	{
		// End:0xE5
		if(__NFUN_132__(__NFUN_124__(__NFUN_128__(NextMap, 4), "cus-"), __NFUN_124__(__NFUN_128__(NextMap, 3), "ws-")))
		{
			item = UMenuMapList(MapListBox.Items.Append(Class'UTBrowser.UMenuMapList'));
			item.MapName = NextMap;
			// End:0xD1
			if(__NFUN_124__(__NFUN_234__(NextMap, 4), ".fuk"))
			{
				item.DisplayName = __NFUN_128__(NextMap, __NFUN_147__(__NFUN_125__(NextMap), 4));				
			}
			else
			{
				item.DisplayName = NextMap;
			}
		}
		NextMap = GetPlayerOwner().__NFUN_539__("", NextMap, 1);
		TestMap = NextMap;
		// [Loop Continue]
		goto J0x23;
	}
	MapListBox.Sort();
	return;
}
