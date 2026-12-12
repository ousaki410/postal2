Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MutantChamp.TakeDamage'
event TakeDamage()
{
	local int Damage;

	// End:0x1A
	if(__NFUN_132__(__NFUN_129__(bAcceptDamage), __NFUN_114__(MutantChampController, none)))
	{
		return;
	}
	// End:0x62
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_258__(DamageType, Class'PLFX.MutantChampBiteDamage'), __NFUN_258__(DamageType, Class'PLFX.MutantChampMeleeDamage')), __NFUN_258__(DamageType, Class'PLFX.MutantChampFireballDamage')), __NFUN_258__(DamageType, Class'BaseFX.BurnedDamage')))
	{
		return;
	}
	bAcceptDamage = false;
	// End:0xB8
	if(__NFUN_176__(float(__NFUN_147__(Health, Damage)), __NFUN_171__(HealthMax, MutantChampController.StunHealthPct)))
	{
		Damage = int(__NFUN_175__(float(Health), __NFUN_171__(HealthMax, MutantChampController.StunHealthPct)));
	}
	// End:0xED
	if(MutantChampController.IsStunned())
	{
		// End:0xEA
		if(__NFUN_258__(DamageType, Class'PLInventory.EnsmallenDamage'))
		{
			MutantChampController.__NFUN_113__('StunShot');
		}		
	}
	else
	{
		super.TakeDamage(Damage, EventInstigator, HitLocation, Momentum, DamageType);
	}
	return;
}
