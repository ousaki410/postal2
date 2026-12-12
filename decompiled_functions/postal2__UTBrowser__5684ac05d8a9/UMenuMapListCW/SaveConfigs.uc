Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuMapListCW.SaveConfigs'
function SaveConfigs()
{
	local int i;

	super(UWindowWindow).SaveConfigs();
	L = UMenuMapList(Include.Items.Next);
	MapListClass = Class<MapList>(DynamicLoadObject(BotmatchParent.GameClass.default.MapListType, Class'Core.Class'));
	IncludeCount = 32;
	i = 0;
	J0x64:

	// End:0xDE [Loop If]
	if(__NFUN_150__(i, IncludeCount))
	{
		// End:0x98
		if(__NFUN_114__(L, none))
		{
			MapListClass.default.Maps[i] = "";
			// [Explicit Continue]
			goto J0xD4;
		}
		MapListClass.default.Maps[i] = L.MapName;
		L = UMenuMapList(L.Next);
		J0xD4:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x64;
	}
	MapListClass.static.StaticSaveConfig();
	return;
}
