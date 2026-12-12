Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.NotifyLanded'
event NotifyLanded()
{
	local @NULL HitNormal;

	LogDebug("NotifyLanded method called...");
	// End:0x51
	if(__NFUN_132__(__NFUN_132__(__NFUN_281__('DiveKick'), __NFUN_281__('DiveKickWallHit')), __NFUN_281__('FinisherFall')))
	{
		__NFUN_113__('DiveKickEnd');
	}
	return true;
	return;
}
