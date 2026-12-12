Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.TriggerSuper.AcceptThisDamage'
function AcceptThisDamage()
{
	local Class DamageType;

	// End:0x0D
	if(__NFUN_114__(DamageType, none))
	{
		return true;
	}
	// End:0x4C
	if(__NFUN_119__(DamageFilter, none))
	{
		// End:0x3A
		if(__NFUN_129__(bBlockFilter))
		{
			// End:0x37
			if(__NFUN_129__(__NFUN_258__(DamageType, DamageFilter)))
			{
				return false;
			}			
		}
		else
		{
			// End:0x4C
			if(__NFUN_258__(DamageType, DamageFilter))
			{
				return false;
			}
		}
	}
	return true;
	return;
}
