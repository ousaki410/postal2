Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.KActorExplodable.AcceptThisDamage'
function AcceptThisDamage()
{
	local Class DamageType;

	// End:0x0B
	if(bTriggerControlled)
	{
		return false;
	}
	// End:0x18
	if(__NFUN_114__(DamageType, none))
	{
		return true;
	}
	// End:0x57
	if(__NFUN_119__(DamageFilter, none))
	{
		// End:0x45
		if(__NFUN_129__(bBlockFilter))
		{
			// End:0x42
			if(__NFUN_129__(__NFUN_258__(DamageType, DamageFilter)))
			{
				return false;
			}			
		}
		else
		{
			// End:0x57
			if(__NFUN_258__(DamageType, DamageFilter))
			{
				return false;
			}
		}
	}
	return true;
	return;
}
