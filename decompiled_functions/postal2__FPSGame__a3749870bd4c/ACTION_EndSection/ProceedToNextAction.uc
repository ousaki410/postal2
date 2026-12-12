Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.ACTION_EndSection.ProceedToNextAction'
function ProceedToNextAction()
{
	local @NULL C;

	// End:0x44
	if(__NFUN_151__(C.IterationCounter, 0))
	{
		C.ActionNum = C.IterationSectionStart;
		__NFUN_166__(C.IterationCounter);		
	}
	else
	{
		__NFUN_161__(C.ActionNum, 1);
		C.IterationSectionStart = -1;
	}
	return;
}
