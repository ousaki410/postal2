Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.IsInPain'
function IsInPain()
{
	local bool ReturnValue;

	// End:0x58
	foreach __NFUN_307__(Class'Engine.PhysicsVolume', V)
	{
		// End:0x57
		if(__NFUN_130__(__NFUN_130__(V.bPainCausing, __NFUN_119__(V.DamageType, ReducedDamageType)), __NFUN_177__(V.DamagePerSec, float(0))))
		{			
			return true;
		}		
	}	
	return false;
	return;
}
