Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.ReloadIncludeMaps'
function ReloadIncludeMaps()
{
	local @NULL ExcludeMaps;

	// End:0x0D
	if(__NFUN_114__(ExcludeMaps, none))
	{
		return;
	}
	GameClass = Class<GameInfo>(DynamicLoadObject(GameType, Class'Core.Class'));
	// End:0x17A
	if(__NFUN_130__(__NFUN_119__(GameClass, none), __NFUN_123__(GameClass.default.MapListType, "")))
	{
		MapListClass = Class<MapList>(DynamicLoadObject(GameClass.default.MapListType, Class'Core.Class'));
		// End:0x17A
		if(__NFUN_119__(MapListClass, none))
		{
			i = 0;
			J0x80:

			// End:0x17A [Loop If]
			if(__NFUN_130__(__NFUN_150__(i, 32), __NFUN_123__(MapListClass.default.Maps[i], "")))
			{
				TempItem = ExcludeMaps.DeleteElement(ExcludeMaps, MapListClass.default.Maps[i]);
				// End:0x143
				if(__NFUN_114__(TempItem, none))
				{
					TempItem = new (none) Class'UTServerAdmin.ListItem';
					TempItem.Data = MapListClass.default.Maps[i];
					TempItem.Tag = Class'MultiBase.MPGameInfo'.static.CleanMapName(TempItem.Data);
					// [Explicit Continue]
					goto J0x170;
				}
				// End:0x15C
				if(__NFUN_114__(IncludeMaps, none))
				{
					IncludeMaps = TempItem;
					// [Explicit Continue]
					goto J0x170;
				}
				IncludeMaps.AddElement(TempItem);
				J0x170:

				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x80;
			}
		}
	}
	return;
}
