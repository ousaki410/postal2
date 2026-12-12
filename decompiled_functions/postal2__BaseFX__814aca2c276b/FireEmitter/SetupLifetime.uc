Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.FireEmitter.SetupLifetime'
simulated function SetupLifetime()
{
	local float UseLife;

	// End:0x36
	if(__NFUN_177__(UseLife, float(0)))
	{
		OrigLifeSpan = int(UseLife);
		LifeSpan = __NFUN_174__(UseLife, __NFUN_174__(FadeTime, WaitAfterFadeTime));		
	}
	else
	{
		OrigLifeSpan = int(UseLife);
		LifeSpan = 0.0000000;
	}
	return;
}
