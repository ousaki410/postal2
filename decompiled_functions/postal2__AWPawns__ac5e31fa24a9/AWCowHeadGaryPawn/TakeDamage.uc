Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowHeadGaryPawn.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x24
	if(__NFUN_258__(DamageType, Class'BaseFX.AnthDamage'))
	{
		// End:0x21
		if(__NFUN_178__(TakesAnthraxDamage, 0.0000000))
		{
			return;
		}		
	}
	else
	{
		// End:0x4F
		if(__NFUN_258__(DamageType, Class'AWEffects.HeadKillDamage'))
		{
			ExplodeHead(HitLocation, Momentum);
			Damage = Health;
		}
		super(AWPerson).TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	}
	return;
}
