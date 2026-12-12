Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.UpdateDefaultMaps'
function UpdateDefaultMaps()
{
	local string GameType;

	GameClass = Class<GameInfo>(DynamicLoadObject(GameType, Class'Core.Class'));
	// End:0xF4
	if(__NFUN_130__(__NFUN_119__(GameClass, none), __NFUN_123__(GameClass.default.MapListType, "")))
	{
		MapListClass = Class<MapList>(DynamicLoadObject(GameClass.default.MapListType, Class'Core.Class'));
		// End:0xF4
		if(__NFUN_119__(MapListClass, none))
		{
			i = 0;
			J0x73:

			// End:0xE5 [Loop If]
			if(__NFUN_150__(i, 32))
			{
				// End:0xC4
				if(__NFUN_119__(TempItem, none))
				{
					MapListClass.default.Maps[i] = TempItem.Data;
					TempItem = TempItem.Next;
					// [Explicit Continue]
					goto J0xDB;
				}
				MapListClass.default.Maps[i] = "";
				J0xDB:

				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x73;
			}
			MapListClass.static.StaticSaveConfig();
		}
	}
	return;
}
