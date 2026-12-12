Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.BanditLeader.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x38
	if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.SuperShotgunDamage'), __NFUN_258__(DamageType, Class'BaseFX.SuperShotgunBodyDamage')))
	{
		Damage = int(Class'Inventory.ShotGunBulletAmmoInv'.default.DamageAmount);
	}
	// End:0x61
	if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.ChainSawBodyDamage'), __NFUN_258__(DamageType, Class'BaseFX.ChainSawDamage')))
	{
		Damage = 1;
	}
	super(AWPerson).TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	return;
}
