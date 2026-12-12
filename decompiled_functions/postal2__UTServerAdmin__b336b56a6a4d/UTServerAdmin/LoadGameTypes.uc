Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdmin.LoadGameTypes'
function LoadGameTypes()
{
	local Class TempClass;

	GameTypeList = none;
	TempClass = Class'MultiBase.MPGameInfo';
	NextGame = Level.GetNextInt("MultiBase.MpGameInfo", 0);
	J0x3E:

	// End:0x117 [Loop If]
	if(__NFUN_123__(NextGame, ""))
	{
		pos = __NFUN_126__(NextGame, ".");
		TempClass = Class<GameInfo>(DynamicLoadObject(NextGame, Class'Core.Class'));
		TempItem = new (none) Class'UTServerAdmin.ListItem';
		TempItem.Tag = TempClass.default.GameName;
		TempItem.Data = NextGame;
		// End:0xCE
		if(__NFUN_114__(GameTypeList, none))
		{
			GameTypeList = TempItem;			
		}
		else
		{
			GameTypeList.AddElement(TempItem);
		}
		NextGame = Level.GetNextInt("MultiBase.MpGameInfo", __NFUN_163__(i));
		// [Loop Continue]
		goto J0x3E;
	}
	return;
}
