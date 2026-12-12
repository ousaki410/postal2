Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunny.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x12
	if(__NFUN_114__(EasterBunnyController(Controller), none))
	{
		return;
	}
	// End:0x24
	if(__NFUN_119__(EasterBunny(instigatedBy), none))
	{
		return;
	}
	// End:0x51
	if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.RifleDamage'), __NFUN_258__(DamageType, Class'BaseFX.ShotGunDamage')))
	{
		DamageType = Class'BaseFX.BulletDamage';
	}
	// End:0x86
	if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.SuperShotgunDamage'), __NFUN_258__(DamageType, Class'BaseFX.SuperShotgunBodyDamage')))
	{
		Damage = 11;
		DamageType = Class'BaseFX.BulletDamage';
	}
	// End:0x98
	if(__NFUN_258__(DamageType, Class'BaseFX.AnthDamage'))
	{
		return;
	}
	// End:0xC1
	if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.ChainSawBodyDamage'), __NFUN_258__(DamageType, Class'BaseFX.ChainSawDamage')))
	{
		Damage = 1;
	}
	// End:0xFE
	if(__NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage'))
	{
		super(AWPerson).TakeDamage(int(__NFUN_171__(float(Damage), BludgeonDamageCoef)), instigatedBy, HitLocation, Momentum, DamageType);		
	}
	else
	{
		super(AWPerson).TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	}
	return;
}
