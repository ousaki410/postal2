Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerController.MoveToHoldPosition.Timer'
function Timer()
{
	// End:0x78
	if(__NFUN_119__(AttackTarget, none))
	{
		Focus = AttackTarget;
		// End:0x28
		if(ShouldOpenFire())
		{
			StartFiring();			
		}
		else
		{
			StopFiring();
		}
		// End:0x75
		if(__NFUN_132__(IsTargetDead(), __NFUN_129__(__NFUN_130__(IsInAttackRange(), __NFUN_514__(AttackTarget)))))
		{
			PreviousStateLookDir = Vector(Pawn.Rotation);
			AttackTarget = none;
			__NFUN_113__('Idle');
		}		
	}
	else
	{
		CheckForPlayerEnemy();
	}
	// End:0x92
	if(__NFUN_129__(IsCloseToHoldPosition()))
	{
		SetRunning();		
	}
	else
	{
		SetWalking();
	}
	// End:0xBE
	if(HasReachedHoldPosition())
	{
		PreviousStateLookDir = Vector(Pawn.Rotation);
		__NFUN_113__('Idle');
	}
	return;
}
