Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.DogLover'
exec function DogLover()
{
	local Class aClass;

	// End:0x18
	if(__NFUN_129__(RecordCheater("DogLover", true)))
	{
		return;
	}
	aClass = Class<AWPDoghousePawn>(DynamicLoadObject("AWPStuff.AWPDoghousePawn", Class'Core.Class'));
	DogP = Outer.__NFUN_278__(aClass,,, Outer.Pawn.Location, Outer.Pawn.Rotation);
	DogP.Skins[0] = DogSkins[__NFUN_167__(DogSkins.Length)];
	AddController(DogP);
	DogC = AWPDoghouseController(DogP.Controller);
	DogC.HookHero(FPSPawn(Outer.Pawn));
	DogC.ChangeHeroLove(DogC.130, 0);
	DogC.GoToHero();
	return;
}
