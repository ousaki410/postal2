Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.WarpZoneInfo.ForceGenerate'
simulated event ForceGenerate()
{
	// End:0x21
	if(__NFUN_153__(__NFUN_126__(OtherSideURL, "/"), 0))
	{
		OtherSideLevel = none;
		OtherSideActor = none;		
	}
	else
	{
		OtherSideLevel = XLevel;
		// End:0x67
		foreach __NFUN_304__(Class'Engine.WarpZoneInfo', OtherSideActor)
		{
			// End:0x66
			if(__NFUN_130__(__NFUN_124__(string(OtherSideActor.ThisTag), OtherSideURL), __NFUN_119__(OtherSideActor, self)))
			{
				// End:0x67
				break;
			}			
		}		
	}
	return;
}
