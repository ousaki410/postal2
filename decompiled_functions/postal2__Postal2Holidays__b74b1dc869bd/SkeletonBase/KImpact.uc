Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonBase.KImpact'
event KImpact()
{
	local @NULL Other;

	// End:0x57
	if(__NFUN_177__(Level.TimeSeconds, __NFUN_174__(LastBodyHitTime, TimeBetweenPainSounds)))
	{
		__NFUN_264__(BodyHitSounds[__NFUN_167__(BodyHitSounds.Length)], 2, 1.0000000,, 100.0000000, GetRandPitch());
		LastBodyHitTime = Level.TimeSeconds;
	}
	return;
}
