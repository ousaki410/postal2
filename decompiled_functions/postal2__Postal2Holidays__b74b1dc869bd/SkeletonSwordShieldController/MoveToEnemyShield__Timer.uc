Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonSwordShieldController.MoveToEnemyShield.Timer'
function Timer()
{
	// End:0x22
	if(__NFUN_180__(Pawn.GroundSpeed, float(0)))
	{
		SetPawnWalking(bWalksTowardEnemy);
	}
	CheckSurroundingPawns();
	// End:0x45
	if(__NFUN_132__(IsEnemyDead(), IsEnemyTooFar()))
	{
		ResetAttackTarget();		
	}
	else
	{
		// End:0x55
		if(IsCloseEnoughForSwing())
		{
			__NFUN_113__('AttackEnemy');
		}
	}
	return;
}
