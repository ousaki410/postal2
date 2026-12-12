Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonController.Idle.BeginState'
function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	__NFUN_280__(ThinkInterval, true);
	PlayAnimInfo(SkeletonIdleAnim, AnimBlendTime);
	AddTimer(GetAnimDefaultDuration(SkeletonIdleAnim), 'LoopIdleAnimation', true);
	AddTimer(GetRangeValue(IdleWaitTime), 'IdleWaitTimer', true);
	return;
}
