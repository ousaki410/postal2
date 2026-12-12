Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Mutator.IsRelevant'
function IsRelevant()
{
	local @NULL Other;

	bResult = CheckReplacement(Other, bSuperRelevant);
	// End:0x4D
	if(__NFUN_130__(bResult, __NFUN_119__(NextMutator, none)))
	{
		bResult = NextMutator.IsRelevant(Other, bSuperRelevant);
	}
	return bResult;
	return;
}
