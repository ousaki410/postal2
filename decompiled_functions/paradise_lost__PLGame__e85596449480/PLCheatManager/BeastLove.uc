Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.PLCheatManager.BeastLove'
exec function BeastLove()
{
	local Class aClass;

	// End:0x19
	if(__NFUN_129__(RecordCheater("BeastLove", true)))
	{
		return;
	}
	aClass = Class<MutantDoghousePawn>(DynamicLoadObject("PLPawns.MutantDoghousePawn", Class'Core.Class'));
	DogP = Outer.__NFUN_278__(aClass,,, Outer.Pawn.Location, Outer.Pawn.Rotation);
	DogP.Skins[0] = MutantSkins[__NFUN_167__(MutantSkins.Length)];
	AddController(DogP);
	DogC = AWPDoghouseController(DogP.Controller);
	DogC.HookHero(FPSPawn(Outer.Pawn));
	DogC.ChangeHeroLove(DogC.130, 0);
	DogC.GoToHero();
	return;
}
