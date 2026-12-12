Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalPawn.TakeDamage'
function TakeDamage()
{
	local int Damage;

	lambc = LambController(Controller);
	// End:0x32
	if(Controller.bStasis)
	{
		lambc.ComeOutOfStasis(false);
	}
	// End:0x3F
	if(__NFUN_152__(Damage, 0))
	{
		return;
	}
	// End:0x5E
	if(__NFUN_130__(__NFUN_119__(MyBodyFire, none), __NFUN_258__(DamageType, Class'BaseFX.BurnedDamage')))
	{
		return;
	}
	// End:0x67
	if(__NFUN_155__(0, 0))
	{
		return;
	}
	DamageInstigator = instigatedBy;
	OldDamage = Damage;
	Damage = int(__NFUN_171__(TakeDamageModifier, float(Damage)));
	// End:0xB2
	if(__NFUN_130__(__NFUN_151__(OldDamage, 0), __NFUN_152__(Damage, 0)))
	{
		Damage = 1;
	}
	Damage = ModifyDamageByBodyLocation(Damage, instigatedBy, HitLocation, Momentum, DamageType, HeadShot);
	OrigMomentum = Momentum;
	// End:0x130
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " client damage type "), string(DamageType)), " by "), string(instigatedBy)));
		return;
	}
	bAlreadyDead = __NFUN_152__(Health, 0);
	// End:0x155
	if(__NFUN_154__(int(Physics), int(0)))
	{
		SetMovementPhysics();
	}
	// End:0x16C
	if(__NFUN_114__(instigatedBy, self))
	{
		__NFUN_221__(Momentum, 0.6000000);
	}
	Momentum = __NFUN_214__(Momentum, Mass);
	// End:0x1C9
	if(__NFUN_132__(__NFUN_114__(Class<P2Damage>(DamageType), none), __NFUN_129__(Class<P2Damage>(DamageType).default.bAllowZThrow)))
	{
		// End:0x1C9
		if(__NFUN_154__(int(Physics), int(1)))
		{
			Momentum.Z = 0.0000000;
		}
	}
	// End:0x228
	if(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'))
	{
		// End:0x20C
		if(__NFUN_119__(lambc, none))
		{
			lambc.CatchOnFire(FPSPawn(instigatedBy), __NFUN_114__(DamageType, Class'BaseFX.NapalmDamage'));			
		}
		else
		{
			SetOnFire(FPSPawn(instigatedBy), __NFUN_114__(DamageType, Class'BaseFX.NapalmDamage'));
		}
	}
	actualDamage = Level.Game.ReduceDamage(Damage, self, instigatedBy, HitLocation, Momentum, DamageType);
	__NFUN_162__(Health, actualDamage);
	// End:0x28E
	if(__NFUN_217__(HitLocation, vect(0.0000000, 0.0000000, 0.0000000)))
	{
		HitLocation = Location;
	}
	// End:0x31B
	if(bAlreadyDead)
	{
		Level.__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " took regular damage "), string(DamageType)), " from "), string(instigatedBy)), " while already dead at "), string(Level.TimeSeconds)));
		ChunkUp(__NFUN_144__(-1, Health));
		return;
	}
	PlayHit(float(actualDamage), HitLocation, DamageType, OrigMomentum);
	// End:0x3D1
	if(__NFUN_152__(Health, 0))
	{
		// End:0x376
		if(__NFUN_132__(__NFUN_132__(__NFUN_114__(DamageType, Class'BaseFX.OnFireDamage'), __NFUN_258__(DamageType, Class'BaseFX.BurnedDamage')), __NFUN_119__(MyBodyFire, none)))
		{
			SwapToBurnVictim();
		}
		TryToChunk(Instigator, DamageType);
		// End:0x3A5
		if(__NFUN_119__(instigatedBy, none))
		{
			Killer = instigatedBy.Controller;
		}
		// End:0x3B9
		if(bPhysicsAnimUpdate)
		{
			TearOffMomentum = Momentum;
		}
		Died(Killer, DamageType, HitLocation);		
	}
	else
	{
		AddVelocity(Momentum);
		// End:0x40F
		if(__NFUN_119__(Controller, none))
		{
			Controller.NotifyTakeHit(instigatedBy, HitLocation, actualDamage, DamageType, Momentum);
		}
	}
	__NFUN_512__(1.0000000);
	// End:0x438
	if(__NFUN_114__(DamageType, Class'BaseFX.ChemDamage'))
	{
		SetInfected(FPSPawn(instigatedBy));
		return;
	}
	// End:0x468
	if(__NFUN_114__(DamageType, Class'BaseFX.OnFireDamage'))
	{
		AmbientGlow = byte(__NFUN_172__(float(byte(__NFUN_144__(Health, int(default.AmbientGlow)))), HealthMax));
	}
	// End:0x4AE
	if(__NFUN_130__(__NFUN_114__(DamageType, Class'BaseFX.ElectricalDamage'), __NFUN_119__(LambController(Controller), none)))
	{
		LambController(Controller).GetShocked(P2Pawn(instigatedBy), HitLocation);
		return;
	}
	// End:0x568
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.KickingDamage'), __NFUN_119__(PlayerController(instigatedBy.Controller), none)), __NFUN_129__(bKickedByPlayer)), Controller.__NFUN_303__('DogController')))
	{
		bKickedByPlayer = true;
		// End:0x568
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			PlayerController(instigatedBy.Controller).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(instigatedBy.Controller), 'DogsKicked', 1, true);
		}
	}
	return;
}
