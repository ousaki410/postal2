Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x57
	if(__NFUN_114__(DamageType, none))
	{
		__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__("No damagetype for damage by ", string(instigatedBy)), " with weapon "), string(instigatedBy.Weapon)));
	}
	// End:0xA0
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " client damage type "), string(DamageType)), " by "), string(instigatedBy)));
		return;
	}
	bAlreadyDead = __NFUN_152__(Health, 0);
	// End:0xC5
	if(__NFUN_154__(int(Physics), int(0)))
	{
		SetMovementPhysics();
	}
	// End:0xFA
	if(__NFUN_154__(int(Physics), int(1)))
	{
		Momentum.Z = __NFUN_245__(Momentum.Z, __NFUN_171__(0.4000000, __NFUN_225__(Momentum)));
	}
	// End:0x111
	if(__NFUN_114__(instigatedBy, self))
	{
		__NFUN_221__(Momentum, 0.6000000);
	}
	Momentum = __NFUN_214__(Momentum, Mass);
	actualDamage = Level.Game.ReduceDamage(Damage, self, instigatedBy, HitLocation, Momentum, DamageType);
	__NFUN_162__(Health, actualDamage);
	// End:0x189
	if(__NFUN_217__(HitLocation, vect(0.0000000, 0.0000000, 0.0000000)))
	{
		HitLocation = Location;
	}
	// End:0x20D
	if(bAlreadyDead)
	{
		__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " took regular damage "), string(DamageType)), " from "), string(instigatedBy)), " while already dead at "), string(Level.TimeSeconds)));
		ChunkUp(__NFUN_144__(-1, Health));
		return;
	}
	PlayHit(float(actualDamage), HitLocation, DamageType, Momentum);
	// End:0x280
	if(__NFUN_152__(Health, 0))
	{
		// End:0x254
		if(__NFUN_119__(instigatedBy, none))
		{
			Killer = instigatedBy.GetKillerController();
		}
		// End:0x268
		if(bPhysicsAnimUpdate)
		{
			TearOffMomentum = Momentum;
		}
		Died(Killer, DamageType, HitLocation);		
	}
	else
	{
		AddVelocity(Momentum);
		// End:0x2BE
		if(__NFUN_119__(Controller, none))
		{
			Controller.NotifyTakeHit(instigatedBy, HitLocation, actualDamage, DamageType, Momentum);
		}
	}
	__NFUN_512__(1.0000000);
	return;
}
