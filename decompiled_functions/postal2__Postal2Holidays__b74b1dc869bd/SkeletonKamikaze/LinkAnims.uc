Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonKamikaze.LinkAnims'
simulated function LinkAnims()
{
	local int i;

	super.LinkAnims();
	i = 0;
	J0x0D:

	// End:0x38 [Loop If]
	if(__NFUN_150__(i, ExtraAnims.Length))
	{
		LinkSkelAnim(ExtraAnims[i]);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0D;
	}
	return;
}
