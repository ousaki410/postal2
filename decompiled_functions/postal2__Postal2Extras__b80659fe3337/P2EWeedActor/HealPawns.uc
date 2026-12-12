Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EWeedActor.HealPawns'
function HealPawns()
{
	local float HealAmount;

	// End:0xDF
	foreach __NFUN_312__(Class'FPSGame.FPSPawn', FPSP, WeedHealRadius, __NFUN_215__(Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Rotation, WeedHealOffset)))
	{
		HealAmount = __NFUN_171__(FPSP.HealthMax, WeedHealPct);
		OverhealAmount = __NFUN_171__(FPSP.HealthMax, WeedOverhealPct);
		// End:0xA6
		if(bCanOverheal)
		{
			FPSP.Health = int(__NFUN_244__(__NFUN_174__(float(FPSP.Health), HealAmount), OverhealAmount));
			// End:0xDE
			continue;
		}
		FPSP.Health = int(__NFUN_244__(__NFUN_174__(float(FPSP.Health), HealAmount), FPSP.HealthMax));		
	}	
	return;
}
