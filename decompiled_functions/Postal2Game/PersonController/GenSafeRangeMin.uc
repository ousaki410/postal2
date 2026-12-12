Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.GenSafeRangeMin'
function GenSafeRangeMin()
{
	UseSafeRangeMin = __NFUN_174__(MyPawn.SafeRangeMin, __NFUN_171__(MyPawn.Cowardice, MyPawn.SafeRangeMin));
	// End:0x57
	if(MyPawn.bHasViolentWeapon)
	{
		UseSafeRangeMin = __NFUN_172__(UseSafeRangeMin, float(2));
	}
	// End:0x70
	if(__NFUN_176__(UseSafeRangeMin, float(150)))
	{
		UseSafeRangeMin = 150.0000000;
	}
	return;
}
