Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.MonsterBitchUlcer.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x12
	if(__NFUN_129__(AcceptThisDamage(DamageType)))
	{
		return;
	}
	__NFUN_278__(Class'Postal2Game.BloodImpactMaker', self,, HitLocation, Rotation);
	__NFUN_264__(HitSounds[__NFUN_167__(HitSounds.Length)]);
	super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	return;
}
