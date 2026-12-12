Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CatController.ImOnFire.CheckToReturnToNormal'
function CheckToReturnToNormal()
{
	// End:0x91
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
		GotoStateSave('Thinking');
	}
	return;
}
