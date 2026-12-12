Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonSwordShield.SetupBoltons'
function SetupBoltons()
{
	local int i;

	super(AWPerson).SetupBoltons();
	i = 0;
	J0x0D:

	// End:0xB0 [Loop If]
	if(__NFUN_150__(i, 8))
	{
		// End:0xA6
		if(__NFUN_130__(__NFUN_119__(Boltons[i].part, none), __NFUN_114__(Boltons[i].part.StaticMesh, ShieldStaticMesh)))
		{
			Boltons[i].part.__NFUN_262__(true, true, true);
			Boltons[i].part.bBlockZeroExtentTraces = true;
			Boltons[i].part.bBlockNonZeroExtentTraces = false;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0D;
	}
	return;
}
