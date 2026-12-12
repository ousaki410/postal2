Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.TakeDamage'
function TakeDamage()
{
	local int Damage;

	lambc = LambController(Controller);
	// End:0x1D
	if(__NFUN_114__(Controller, none))
	{
		return;
	}
	// End:0x34
	if(__NFUN_129__(AcceptHit(HitLocation, Momentum)))
	{
		return;
	}
	// End:0x56
	if(Controller.bStasis)
	{
		lambc.ComeOutOfStasis(false);
	}
	// End:0x75
	if(__NFUN_130__(__NFUN_119__(MyBodyFire, none), __NFUN_258__(DamageType, Class'BaseFX.BurnedDamage')))
	{
		return;
	}
	// End:0x7E
	if(__NFUN_155__(0, 0))
	{
		return;
	}
	DamageInstigator = instigatedBy;
	StartDamage = Damage;
	Damage = ModifyDamageByBodyLocation(Damage, instigatedBy, HitLocation, Momentum, DamageType, HeadShot);
	OrigMomentum = Momentum;
	// End:0xE9
	if(__NFUN_154__(int(HeadShot), 1))
	{
		Momentum = vect(0.0000000, 0.0000000, 0.0000000);
	}
	// End:0x132
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " client damage type "), string(DamageType)), " by "), string(instigatedBy)));
		return;
	}
	bAlreadyDead = __NFUN_152__(Health, 0);
	// End:0x157
	if(__NFUN_154__(int(Physics), int(0)))
	{
		SetMovementPhysics();
	}
	// End:0x16E
	if(__NFUN_114__(instigatedBy, self))
	{
		__NFUN_221__(Momentum, 0.6000000);
	}
	Momentum = __NFUN_214__(Momentum, Mass);
	actualDamage = Level.Game.ReduceDamage(Damage, self, instigatedBy, HitLocation, Momentum, DamageType);
	// End:0x22B
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_177__(Armor, float(0)), __NFUN_154__(int(HeadShot), 0)), __NFUN_129__(bReceivedHeadShot)), __NFUN_132__(__NFUN_114__(Controller, none), __NFUN_129__(Controller.bGodMode))), __NFUN_151__(actualDamage, 0)))
	{
		ArmorAbsorbDamage(instigatedBy, actualDamage, DamageType, HitLocation);
	}
	// End:0x286
	if(__NFUN_130__(__NFUN_130__(__NFUN_153__(actualDamage, Health), __NFUN_132__(Controller.__NFUN_281__('PoisonedByAnthrax'), Controller.__NFUN_281__('RunFromAnthrax'))), __NFUN_258__(DamageType, Class'BaseFX.AnthDamage')))
	{
		actualDamage = __NFUN_147__(Health, 1);
	}
	// End:0x2C8
	if(__NFUN_152__(actualDamage, 0))
	{
		// End:0x2C6
		if(__NFUN_119__(Controller, none))
		{
			Controller.NotifyTakeHit(instigatedBy, HitLocation, __NFUN_143__(StartDamage), DamageType, Momentum);
		}
		return;
	}
	// End:0x327
	if(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'))
	{
		// End:0x30B
		if(__NFUN_119__(lambc, none))
		{
			lambc.CatchOnFire(FPSPawn(instigatedBy), __NFUN_114__(DamageType, Class'BaseFX.NapalmDamage'));			
		}
		else
		{
			SetOnFire(FPSPawn(instigatedBy), __NFUN_114__(DamageType, Class'BaseFX.NapalmDamage'));
		}
	}
	// End:0x35E
	if(__NFUN_130__(__NFUN_114__(DamageType, Class'BaseFX.ChemDamage'), __NFUN_119__(lambc, none)))
	{
		lambc.ChemicalInfection(FPSPawn(instigatedBy));
		return;
	}
	// End:0x3EA
	if(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.AnthDamage'), __NFUN_119__(lambc, none)))
	{
		// End:0x3CF
		if(__NFUN_178__(TakesAnthraxDamage, 0.0000000))
		{
			// End:0x3CA
			if(__NFUN_119__(lambc.Attacker, instigatedBy))
			{
				lambc.NotifyTakeHit(instigatedBy, HitLocation, actualDamage, DamageType, Momentum);
			}
			return;			
		}
		else
		{
			lambc.AnthraxPoisoning(P2Pawn(instigatedBy));
			return;
		}
	}
	// End:0x45C
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Pawn(instigatedBy), none), P2Pawn(instigatedBy).bPlayer), bPlayerIsFriend))
	{
		FriendDamageThreshold = float(__NFUN_147__(int(FriendDamageThreshold), actualDamage));
		// End:0x45C
		if(__NFUN_178__(FriendDamageThreshold, float(0)))
		{
			FriendDamageThreshold = 0.0000000;
			bPlayerIsFriend = false;
			bPlayerIsEnemy = true;
		}
	}
	// End:0x4AE
	if(__NFUN_130__(__NFUN_119__(Class<P2Damage>(DamageType), none), Class<P2Damage>(DamageType).default.bNonLethal))
	{
		__NFUN_185__(NonLethalHealth, float(actualDamage));
		// End:0x4AB
		if(__NFUN_176__(NonLethalHealth, float(0)))
		{
			NonLethalHealth = 0.0000000;
		}		
	}
	else
	{
		// End:0x523
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Class<P2Damage>(DamageType), none), __NFUN_132__(__NFUN_129__(Class<P2Damage>(DamageType).default.bCanKill), __NFUN_130__(Class<P2Damage>(DamageType).default.bNoKillPlayers, bPlayer))), __NFUN_150__(__NFUN_147__(Health, actualDamage), OneUnitInHealth)))
		{
			Health = OneUnitInHealth;			
		}
		else
		{
			Health = __NFUN_147__(Health, actualDamage);
		}
	}
	LastDamageType = Class<P2Damage>(DamageType);
	// End:0x567
	if(__NFUN_217__(HitLocation, vect(0.0000000, 0.0000000, 0.0000000)))
	{
		HitLocation = Location;
	}
	// End:0x5EE
	if(bAlreadyDead)
	{
		__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " took regular damage "), string(DamageType)), " from "), string(instigatedBy)), " while already dead at "), string(Level.TimeSeconds)), " in state "), string(__NFUN_284__())));
		return;
	}
	// End:0x628
	if(__NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage'))
	{
		// End:0x625
		if(__NFUN_151__(Health, 0))
		{
			Momentum.Z = __NFUN_171__(0.2500000, Momentum.Z);
		}		
	}
	else
	{
		// End:0x673
		if(__NFUN_132__(__NFUN_114__(Class<P2Damage>(DamageType), none), __NFUN_129__(Class<P2Damage>(DamageType).default.bAllowZThrow)))
		{
			// End:0x673
			if(__NFUN_154__(int(Physics), int(1)))
			{
				Momentum.Z = 0.0000000;
			}
		}
	}
	PlayHit(float(actualDamage), HitLocation, DamageType, OrigMomentum);
	// End:0x75B
	if(__NFUN_152__(Health, 0))
	{
		// End:0x708
		if(__NFUN_132__(__NFUN_132__(__NFUN_114__(DamageType, Class'BaseFX.OnFireDamage'), __NFUN_258__(DamageType, Class'BaseFX.BurnedDamage')), __NFUN_119__(MyBodyFire, none)))
		{
			// End:0x702
			if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
			{
				SwapToBurnVictim();				
			}
			else
			{
				SwapToBurnMPStart();
			}
		}
		// End:0x728
		if(__NFUN_119__(instigatedBy, none))
		{
			Killer = instigatedBy.GetKillerController();
		}
		// End:0x743
		if(bPhysicsAnimUpdate)
		{
			TearOffMomentum = __NFUN_214__(OrigMomentum, Mass);
		}
		Died(Killer, DamageType, HitLocation);		
	}
	else
	{
		// End:0x78B
		if(__NFUN_258__(DamageType, Class'BaseFX.BulletDamage'))
		{
			AddVelocity(__NFUN_213__(__NFUN_174__(__NFUN_171__(__NFUN_195__(), 0.1000000), 0.1000000), Momentum));			
		}
		else
		{
			AddVelocity(Momentum);
		}
		// End:0x7C9
		if(__NFUN_119__(Controller, none))
		{
			Controller.NotifyTakeHit(instigatedBy, HitLocation, actualDamage, DamageType, Momentum);
		}
	}
	__NFUN_512__(1.0000000);
	// End:0x876
	if(__NFUN_130__(__NFUN_114__(DamageType, Class'BaseFX.OnFireDamage'), __NFUN_151__(actualDamage, 0)))
	{
		SetAmbientGlow(int(__NFUN_172__(float(__NFUN_144__(Health, int(default.AmbientGlow))), HealthMax)));
		// End:0x876
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_151__(Health, 0), __NFUN_176__(float(Health), __NFUN_171__(__NFUN_195__(), float(25)))), __NFUN_119__(PersonController(Controller), none)), __NFUN_129__(PersonController(Controller).__NFUN_281__('DeathCrawlFromAttacker'))))
		{
			PersonController(Controller).DoDeathCrawlAway();
			SwapToBurnVictim();
		}
	}
	// End:0x8E2
	if(__NFUN_119__(lambc, none))
	{
		// End:0x8B3
		if(__NFUN_114__(DamageType, Class'BaseFX.ElectricalDamage'))
		{
			lambc.GetShocked(P2Pawn(instigatedBy), HitLocation);
			return;			
		}
		else
		{
			// End:0x8E2
			if(__NFUN_114__(DamageType, Class'BaseFX.RifleDamage'))
			{
				lambc.WingedByRifle(P2Pawn(instigatedBy), HitLocation);
				return;
			}
		}
	}
	// End:0x918
	if(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.BatonDamage'), __NFUN_119__(lambc, none)))
	{
		lambc.HitByBaton(P2Pawn(instigatedBy));
	}
	return;
}
