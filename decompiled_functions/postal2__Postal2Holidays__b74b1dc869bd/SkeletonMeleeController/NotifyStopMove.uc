Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonMeleeController.NotifyStopMove'
function NotifyStopMove()
{
	local bool bHorizontalSwing;

	// End:0x2C
	if(bHorizontalSwing)
	{
		InterpolateSpeed(__NFUN_175__(HSwingTime, __NFUN_171__(HSwingTime, HSwingStopMovePct)), 0.0000000, 0);		
	}
	else
	{
		InterpolateSpeed(__NFUN_175__(VSwingTime, __NFUN_171__(VSwingTime, VSwingStopMovePct)), 0.0000000, 0);
	}
	return;
}
