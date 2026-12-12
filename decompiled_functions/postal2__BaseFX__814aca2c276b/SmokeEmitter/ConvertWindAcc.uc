Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.SmokeEmitter.ConvertWindAcc'
function ConvertWindAcc()
{
	local @NULL Acc;

	// End:0x38
	if(__NFUN_177__(Acc.X, float(0)))
	{
		Acc.X = __NFUN_172__(__NFUN_171__(WindXPosDist, Acc.X), WindCheckDist);		
	}
	else
	{
		// End:0x6D
		if(__NFUN_176__(Acc.X, float(0)))
		{
			Acc.X = __NFUN_172__(__NFUN_171__(WindXNegDist, Acc.X), WindCheckDist);
		}
	}
	// End:0xA5
	if(__NFUN_177__(Acc.Y, float(0)))
	{
		Acc.Y = __NFUN_172__(__NFUN_171__(WindYPosDist, Acc.Y), WindCheckDist);		
	}
	else
	{
		// End:0xDA
		if(__NFUN_176__(Acc.Y, float(0)))
		{
			Acc.Y = __NFUN_172__(__NFUN_171__(WindYNegDist, Acc.Y), WindCheckDist);
		}
	}
	return Acc;
	return;
}
