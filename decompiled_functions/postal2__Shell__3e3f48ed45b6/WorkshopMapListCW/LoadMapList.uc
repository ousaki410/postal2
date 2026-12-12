Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopMapListCW.LoadMapList'
function LoadMapList()
{
	local string FirstMap;

	item = UMenuMapList(Exclude.Items.Append(Class'UTBrowser.UMenuMapList'));
	item.MapName = DefaultText;
	item.DisplayName = DefaultText;
	FirstMap = GetPlayerOwner().__NFUN_539__("", "", 0);
	NextMap = FirstMap;
	J0x73:

	// End:0x1D6 [Loop If]
	if(__NFUN_129__(__NFUN_124__(FirstMap, TestMap)))
	{
		// End:0x1AD
		if(__NFUN_132__(__NFUN_124__(__NFUN_128__(NextMap, 4), "cus-"), __NFUN_124__(__NFUN_128__(NextMap, 3), "ws-")))
		{
			MapName = NextMap;
			i = __NFUN_126__(__NFUN_235__(MapName), ".FUK");
			// End:0xEE
			if(__NFUN_155__(i, -1))
			{
				MapName = __NFUN_128__(MapName, i);
			}
			L = LevelSummary(DynamicLoadObject(__NFUN_112__(MapName, ".LevelSummary"), Class'Engine.LevelSummary'));
			// End:0x1AD
			if(__NFUN_119__(L, none))
			{
				item = UMenuMapList(Exclude.Items.Append(Class'UTBrowser.UMenuMapList'));
				item.MapName = NextMap;
				// End:0x199
				if(__NFUN_124__(__NFUN_234__(NextMap, 4), ".fuk"))
				{
					item.DisplayName = __NFUN_128__(NextMap, __NFUN_147__(__NFUN_125__(NextMap), 4));					
				}
				else
				{
					item.DisplayName = NextMap;
				}
			}
		}
		NextMap = GetPlayerOwner().__NFUN_539__("", NextMap, 1);
		TestMap = NextMap;
		// [Loop Continue]
		goto J0x73;
	}
	Exclude.Sort();
	return;
}
