Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.ACTION_FindTarget.ProceedToNextAction'
function ProceedToNextAction()
{
	local @NULL C;

	// End:0x2E
	if(__NFUN_130__(__NFUN_114__(Target, none), __NFUN_154__(TargetTag.Length, 0)))
	{
		__NFUN_161__(C.ActionNum, 5);		
	}
	else
	{
		// End:0x62
		if(__NFUN_130__(__NFUN_119__(Target, none), __NFUN_151__(Target.Health, 0)))
		{
			__NFUN_165__(C.ActionNum);			
		}
		else
		{
			__NFUN_161__(C.ActionNum, 3);
		}
	}
	return;
}
