Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatGrenadePawn.TakeDamage'
function TakeDamage()
{
	local int Damage;

	super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	// End:0x3B
	if(__NFUN_176__(float(Damage), __NFUN_171__(float(Health), 0.5000000)))
	{
		return;
	}
	// End:0x55
	if(__NFUN_119__(Grenade, none))
	{
		Grenade.ExplodeCat();
	}
	return;
}
