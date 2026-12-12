Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPawn.SetMaxHealth'
simulated function SetMaxHealth()
{
	local int NewMax;

	HealthMax = float(NewMax);
	// End:0x31
	if(__NFUN_177__(HealthMax, float(100)))
	{
		OneUnitInHealth = int(__NFUN_172__(HealthMax, float(100)));		
	}
	else
	{
		OneUnitInHealth = 1;
	}
	HealthPctConversion = __NFUN_172__(HealthMax, float(100));
	return;
}
