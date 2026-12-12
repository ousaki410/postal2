Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.StakeOut.BeginState'
function BeginState()
{
	Pawn.Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
	Pawn.bCanJump = false;
	SetAlertness(0.5000000);
	// End:0x4F
	if(bEnemyInfoValid)
	{
		FocalPoint = LastSeenPos;		
	}
	else
	{
		FocalPoint = Enemy.Location;
	}
	// End:0xB5
	if(__NFUN_132__(__NFUN_132__(__NFUN_129__(bEnemyInfoValid), __NFUN_129__(ClearShot(FocalPoint, false))), __NFUN_130__(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, LastSeenTime), float(6)), __NFUN_176__(__NFUN_195__(), 0.5000000))))
	{
		FindNewStakeOutDir();
	}
	return;
}
