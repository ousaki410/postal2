Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.AteFood'
function AteFood()
{
	local @NULL foodbits;

	ChangeHeroLove(15, 30);
	// End:0x23
	if(__NFUN_119__(Hero, none))
	{
		useowner = Hero;		
	}
	else
	{
		useowner = MyPawn;
	}
	foodbits = __NFUN_278__(Class'FX.FoodCrumbs', useowner,, Location);
	MyPawn.AttachToBone(foodbits, MouthBone);
	MyPawn.Health = int(MyPawn.HealthMax);
	__NFUN_165__(CrapCount);
	// End:0x9A
	if(__NFUN_151__(CrapCount, 10))
	{
		CrapCount = 10;
	}
	return;
}
