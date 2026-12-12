Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitch.TakeDamage'
event TakeDamage()
{
	local int Damage;

	// End:0x1A
	if(__NFUN_132__(__NFUN_129__(bAcceptDamage), __NFUN_114__(ObeseBitchController, none)))
	{
		return;
	}
	// End:0x2C
	if(__NFUN_258__(DamageType, Class'PLFX.ObeseBitchMeleeDamage'))
	{
		return;
	}
	bAcceptDamage = false;
	super.TakeDamage(Damage, EventInstigator, HitLocation, Momentum, DamageType);
	return;
}
