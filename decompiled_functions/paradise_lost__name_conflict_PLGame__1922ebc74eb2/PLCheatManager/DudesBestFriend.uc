Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLCheatManager.DudesBestFriend'
exec function DudesBestFriend()
{
	local Class aClass;

	// End:0x1F
	if(__NFUN_129__(RecordCheater("DudesBestFriend", true)))
	{
		return;
	}
	aClass = Class<DogPawn>(DynamicLoadObject("PLPawns.PLSuperChamp", Class'Core.Class'));
	DogP = Outer.__NFUN_278__(aClass,,, Outer.Pawn.Location, Outer.Pawn.Rotation);
	AddController(DogP);
	DogC = DogController(DogP.Controller);
	DogC.HookHero(FPSPawn(Outer.Pawn));
	DogC.ChangeHeroLove(DogC.130, 0);
	DogC.GoToHero();
	return;
}
