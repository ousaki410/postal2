Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameReplicationInfo.RemovePRI'
simulated function RemovePRI()
{
	local @NULL PRI;

	i = 0;
	J0x07:

	// End:0x39 [Loop If]
	if(__NFUN_150__(i, PRIArray.Length))
	{
		// End:0x2F
		if(__NFUN_114__(PRIArray[i], PRI))
		{
			// [Explicit Break]
			goto J0x39;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	J0x39:

	// End:0x91
	if(__NFUN_154__(i, PRIArray.Length))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__("GameReplicationInfo::RemovePRI() pri=", string(PRI)), " not found."), 'Error');
		return;
	}
	PRIArray.Remove(i, 1);
	return;
}
