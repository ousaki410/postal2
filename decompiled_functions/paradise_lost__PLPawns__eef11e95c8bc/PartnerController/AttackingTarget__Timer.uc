Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerController.AttackingTarget.Timer'
function Timer()
{
	Focus = AttackTarget;
	// End:0x38
	if(IsTargetDead())
	{
		PreviousStateLookDir = Vector(Pawn.Rotation);
		AttackTarget = none;
		__NFUN_113__('Idle');
	}
	// End:0x4A
	if(ShouldOpenFire())
	{
		StartFiring();		
	}
	else
	{
		StopFiring();
	}
	// End:0x83
	if(__NFUN_130__(__NFUN_155__(int(CurrentCommand), int(2)), __NFUN_132__(__NFUN_129__(IsInAttackRange()), __NFUN_129__(__NFUN_514__(AttackTarget)))))
	{
		__NFUN_113__('MoveToAttackTarget');
	}
	return;
}
