Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ImOnFire.CheckToReturnToNormal'
function CheckToReturnToNormal()
{
	// End:0xAA
	if(__NFUN_132__(__NFUN_114__(MyPawn.MyBodyFire, none), MyPawn.MyBodyFire.bDeleteMe))
	{
		MyPawn.MyBodyFire = none;
		// End:0x57
		if(__NFUN_114__(Attacker, none))
		{
			SetAttacker(InterestPawn);
		}
		DangerPos = MyPawn.Location;
		UseSafeRangeMin = __NFUN_171__(2.0000000, MyPawn.SafeRangeMin);
		// End:0x9F
		if(__NFUN_119__(Attacker, none))
		{
			GotoStateSave('FleeFromAttacker');			
		}
		else
		{
			GotoStateSave('FleeFromDanger');
		}
	}
	return;
}
