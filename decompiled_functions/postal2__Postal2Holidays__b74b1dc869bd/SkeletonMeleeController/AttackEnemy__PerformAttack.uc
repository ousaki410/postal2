Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonMeleeController.AttackEnemy.PerformAttack'
function PerformAttack()
{
	local bool bHorizontalSwing;

	bHorizontalSwing = __NFUN_176__(__NFUN_195__(), 0.5000000);
	// End:0x52
	if(bHorizontalSwing)
	{
		PlayAnimByDuration(HSwingAnim, HSwingTime, AnimBlendTime);
		__NFUN_280__(HSwingTime, false);
		AddTimer(__NFUN_171__(HSwingTime, HSwingStopMovePct), 'HSwingStop', false);		
	}
	else
	{
		PlayAnimByDuration(VSwingAnim, VSwingTime, AnimBlendTime);
		__NFUN_280__(VSwingTime, false);
		AddTimer(__NFUN_171__(VSwingTime, VSwingStopMovePct), 'VSwingStop', false);
	}
	return;
}
