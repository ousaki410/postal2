Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalPawn.Dying.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x2C
	if(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'))
	{
		SetOnFire(FPSPawn(instigatedBy), __NFUN_114__(DamageType, Class'BaseFX.NapalmDamage'));
	}
	// End:0x60
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(DamageType, Class'BaseFX.OnFireDamage'), __NFUN_258__(DamageType, Class'BaseFX.BurnedDamage')), __NFUN_119__(MyBodyFire, none)))
	{
		SwapToBurnVictim();
	}
	PlayHit(float(Damage), HitLocation, DamageType, Momentum);
	return;
}
