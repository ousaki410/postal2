Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.NotifyGroundAttack'
function NotifyGroundAttack()
{
	local float GroundDamage;

	EmitterLocation = __NFUN_215__(Pawn.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Pawn.Rotation, GroundEmitterOffset));
	// End:0xA6
	if(bUseSuperAttacks)
	{
		GroundDamage = GroundAttacks[1].Damage;
		GroundRadius = GroundAttacks[1].Radius;
		GroundFlyVel = GroundAttacks[1].FlyVelocity;
		GroundDamageType = GroundAttacks[1].DamageType;
		// End:0xA3
		if(__NFUN_119__(GroundExplosionEmitter, none))
		{
			__NFUN_278__(GroundExplosionEmitter,,, EmitterLocation);
		}		
	}
	else
	{
		GroundDamage = GroundAttacks[0].Damage;
		GroundRadius = GroundAttacks[0].Radius;
		GroundFlyVel = GroundAttacks[0].FlyVelocity;
		GroundDamageType = GroundAttacks[0].DamageType;
		// End:0x108
		if(__NFUN_119__(GroundRockEmitter, none))
		{
			__NFUN_278__(GroundRockEmitter,,, EmitterLocation);
		}
	}
	// End:0x122
	if(bIsClone)
	{
		__NFUN_182__(GroundDamage, CloneSummon.CloneDamageCoef);
	}
	// End:0x165
	foreach __NFUN_312__(Class'Engine.Pawn', Victim, GroundRadius, Pawn.Location)
	{
		// End:0x164
		if(__NFUN_119__(Victim, Pawn))
		{
			SendPawnFlying(Victim, GroundFlyVel);
		}		
	}	
	Pawn.HurtRadius(GroundDamage, GroundRadius, GroundDamageType, 0.0000000, Pawn.Location);
	// End:0x1C0
	if(__NFUN_119__(GroundImpactSound, none))
	{
		Pawn.__NFUN_264__(GroundImpactSound, 2, 1.0000000, false, 300.0000000);
	}
	// End:0x222
	if(__NFUN_130__(__NFUN_176__(Level.TimeDilation, float(1)), __NFUN_119__(P2Player(PostalDude.Controller), none)))
	{
		P2Player(PostalDude.Controller).CatnipUseTime = 0.1000000;
		__NFUN_278__(GroundExplosionEmitter,,, EmitterLocation);
	}
	return;
}
