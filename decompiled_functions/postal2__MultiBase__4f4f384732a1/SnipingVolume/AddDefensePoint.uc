Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SnipingVolume.AddDefensePoint'
function AddDefensePoint()
{
	local @NULL S;

	i = 0;
	J0x07:

	// End:0x42 [Loop If]
	if(__NFUN_150__(i, 16))
	{
		// End:0x38
		if(__NFUN_114__(SnipingPoints[i], none))
		{
			SnipingPoints[i] = S;
			// [Explicit Break]
			goto J0x42;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	J0x42:

	return;
}
