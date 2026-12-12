Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.ApplyMapList'
function ApplyMapList()
{
	local @NULL ExcludeMaps;

	MapListClass = Class<MapList>(DynamicLoadObject(MapListType, Class'Core.Class'));
	IncludeMaps = none;
	ReloadExcludeMaps(ExcludeMaps, GameType);
	IncludeCount = 32;
	i = 0;
	J0x41:

	// End:0x14D [Loop If]
	if(__NFUN_150__(i, IncludeCount))
	{
		// End:0x6E
		if(__NFUN_122__(MapListClass.default.Maps[i], ""))
		{
			// [Explicit Break]
			goto J0x14D;
		}
		// End:0x11C
		if(__NFUN_119__(ExcludeMaps, none))
		{
			TempItem = ExcludeMaps.DeleteElement(ExcludeMaps, MapListClass.default.Maps[i]);
			// End:0xE2
			if(__NFUN_119__(TempItem, none))
			{
				// End:0xCB
				if(__NFUN_114__(IncludeMaps, none))
				{
					IncludeMaps = TempItem;					
				}
				else
				{
					IncludeMaps.AddElement(TempItem);
				}				
			}
			else
			{
				__NFUN_231__(__NFUN_112__("*** Unknown map in Map List: ", MapListClass.default.Maps[i]));
			}
			// [Explicit Continue]
			goto J0x143;
		}
		__NFUN_231__(__NFUN_112__("*** Empty exclude list, i=", string(i)));
		J0x143:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x41;
	}
	J0x14D:

	return;
}
