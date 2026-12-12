Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.Window.AcceptThisDamage'
function AcceptThisDamage()
{
	local Class DamageType;

	// End:0x5E
	if(super.AcceptThisDamage(DamageType))
	{
		// End:0x59
		if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'), __NFUN_258__(DamageType, Class'BaseFX.OnFireDamage')), __NFUN_258__(DamageType, Class'BaseFX.ElectricalDamage')), __NFUN_258__(DamageType, Class'BaseFX.AnthDamage')))
		{
			return false;			
		}
		else
		{
			return true;
		}		
	}
	else
	{
		return false;
	}
	return;
}
