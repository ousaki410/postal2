Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonMeleeController.MoveToEnemy.BeginState'
function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	SetPawnWalking(bWalksTowardEnemy);
	// End:0x63
	if(bWalksTowardEnemy)
	{
		PlayAnimInfo(SkeletonWalkAnim, AnimBlendTime);
		AddTimer(GetAnimDefaultDuration(SkeletonWalkAnim), 'LoopWalkingAnimation', true);		
	}
	else
	{
		PlayAnimInfo(SkeletonRunAnim, AnimBlendTime);
		AddTimer(GetAnimDefaultDuration(SkeletonRunAnim), 'LoopRunningAnimation', true);
	}
	__NFUN_280__(ThinkInterval, true);
	return;
}
