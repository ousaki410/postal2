Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.DetailChange'
event DetailChange()
{
	local @NULL A;

	// End:0x5A
	if(__NFUN_129__(Level.bHighDetailMode))
	{
		// End:0x59
		foreach __NFUN_313__(Class'Engine.Actor', A)
		{
			// End:0x58
			if(__NFUN_130__(A.bHighDetail, __NFUN_129__(A.bGameRelevant)))
			{
				A.__NFUN_279__();
			}			
		}		
	}
	// End:0x7A
	foreach __NFUN_304__(Class'Engine.ZoneInfo', Z)
	{
		Z.LinkToSkybox();		
	}	
	return;
}
