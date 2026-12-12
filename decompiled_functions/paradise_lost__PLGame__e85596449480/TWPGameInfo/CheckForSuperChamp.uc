Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPGameInfo.CheckForSuperChamp'
function CheckForSuperChamp()
{
	local @NULL Doge;

	DudePawn = FPSPawn(GetPlayer().Pawn);
	// End:0x34
	if(__NFUN_132__(__NFUN_114__(DudePawn, none), __NFUN_129__(IsSecondWeek())))
	{
		return;
	}
	// End:0x60
	foreach __NFUN_313__(Class'People.DogPawn', Doge)
	{
		// End:0x5F
		if(__NFUN_114__(Doge.Class, SuperChampClass))
		{
			// End:0x60
			break;
		}		
	}	
	// End:0xCA
	if(__NFUN_132__(__NFUN_114__(Doge, none), __NFUN_119__(Doge.Class, SuperChampClass)))
	{
		Doge = __NFUN_278__(SuperChampClass,,, DudePawn.Location, DudePawn.Rotation);
		// End:0xBF
		if(__NFUN_114__(Doge, none))
		{
			return;
		}
		AddController(Doge);
	}
	DogC = DogController(Doge.Controller);
	DogC.HookHero(DudePawn);
	DogC.ChangeHeroLove(DogC.130, 0);
	DogC.GoToHero();
	return;
}
