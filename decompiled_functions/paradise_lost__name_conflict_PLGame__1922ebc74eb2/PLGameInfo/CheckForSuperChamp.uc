Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLGameInfo.CheckForSuperChamp'
function CheckForSuperChamp()
{
	local @NULL Doge;

	DudePawn = FPSPawn(GetPlayer().Pawn);
	// End:0x27
	if(__NFUN_114__(DudePawn, none))
	{
		return;
	}
	// End:0x53
	foreach __NFUN_313__(Class'People.DogPawn', Doge)
	{
		// End:0x52
		if(__NFUN_114__(Doge.Class, SuperChampClass))
		{
			// End:0x53
			break;
		}		
	}	
	// End:0xBD
	if(__NFUN_132__(__NFUN_114__(Doge, none), __NFUN_119__(Doge.Class, SuperChampClass)))
	{
		Doge = __NFUN_278__(SuperChampClass,,, DudePawn.Location, DudePawn.Rotation);
		// End:0xB2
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
