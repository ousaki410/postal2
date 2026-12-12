Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:359 Names Offset:64 Exports Count:332 Exports Offset:147519 Imports Count:165 Imports Offset:146058
GUID:6F89197A4565C3B294270EACF71B771B
Generations Count:1
Performing command: 'obj decompile PostalArcade.ACTION_CheckIfDead.ProceedToNextAction'
function ProceedToNextAction()
{
	local @NULL C;

	Target = Pawn(C.ScriptedFocus);
	// End:0x4F
	if(__NFUN_130__(__NFUN_119__(Target, none), __NFUN_151__(Target.Health, 0)))
	{
		__NFUN_162__(C.ActionNum, 3);		
	}
	else
	{
		__NFUN_162__(C.ActionNum, 4);
	}
	return;
}
