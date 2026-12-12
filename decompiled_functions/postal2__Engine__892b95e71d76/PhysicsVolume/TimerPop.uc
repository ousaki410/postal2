Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PhysicsVolume.TimerPop'
function TimerPop()
{
	local @NULL t;

	// End:0x4D
	if(__NFUN_114__(t, PainTimer))
	{
		// End:0x1C
		if(__NFUN_129__(bPainCausing))
		{
			return;
		}
		// End:0x4C
		foreach __NFUN_307__(Class'Engine.Actor', A)
		{
			// End:0x4B
			if(__NFUN_129__(A.bStatic))
			{
				CausePainTo(A);
			}			
		}		
	}
	return;
}
