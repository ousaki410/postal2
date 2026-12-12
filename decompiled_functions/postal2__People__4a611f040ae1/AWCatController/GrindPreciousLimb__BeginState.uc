Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.GrindPreciousLimb.BeginState'
function BeginState()
{
	PrintThisState();
	// End:0x3A
	if(__NFUN_132__(__NFUN_114__(PreciousLimb, none), PreciousLimb.bDeleteMe))
	{
		PreciousLimb = none;
		GotoStateSave('DervishThink');		
	}
	else
	{
		CatPawn(MyPawn).StartGrindingLimb();
		PreciousLimb.__NFUN_113__('GettingGroundDown');
		MyPawn.Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
		MyPawn.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
	}
	return;
}
