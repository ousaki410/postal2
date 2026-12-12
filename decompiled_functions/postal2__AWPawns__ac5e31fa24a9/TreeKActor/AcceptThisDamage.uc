Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.TreeKActor.AcceptThisDamage'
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
		if(__NFUN_129__(bBlockDamageFilter))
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
