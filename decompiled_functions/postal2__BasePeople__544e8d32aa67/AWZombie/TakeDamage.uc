Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.TakeDamage'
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
	// End:0x9C
	if(__NFUN_130__(__NFUN_114__(lambc.Hero, instigatedBy), __NFUN_119__(instigatedBy, none)))
	{
		return;
	}
	// End:0xA5
	if(__NFUN_155__(0, 0))
	{
		return;
	}
	DamageInstigator = instigatedBy;
	StartDamage = Damage;
	// End:0xE4
	if(__NFUN_258__(DamageType, Class'BaseFX.MacheteDamage'))
	{
		Damage = int(__NFUN_171__(TakesMacheteDamage, float(Damage)));		
	}
	else
	{
		// End:0x10D
		if(__NFUN_258__(DamageType, Class'BaseFX.SledgeDamage'))
		{
			Damage = int(__NFUN_171__(TakesSledgeDamage, float(Damage)));			
		}
		else
		{
			// End:0x136
			if(__NFUN_258__(DamageType, Class'BaseFX.ScytheDamage'))
			{
				Damage = int(__NFUN_171__(TakesScytheDamage, float(Damage)));				
			}
			else
			{
				// End:0x15C
				if(__NFUN_258__(DamageType, Class'AWEffects.SwipeSmashDamage'))
				{
					Damage = int(__NFUN_171__(TakesZombieSmashDamage, float(Damage)));
				}
			}
		}
	}
	// End:0x2B9
	if(__NFUN_130__(Class'Postal2Game.P2Player'.static.BloodMode(), __NFUN_114__(P2Player(Controller), none)))
	{
		// End:0x1C8
		if(__NFUN_130__(__NFUN_153__(Damage, StartDamage), __NFUN_258__(DamageType, Class'BaseFX.MacheteDamage')))
		{
			HandleSever(instigatedBy, Momentum, DamageType, -2, Damage, HitLocation);			
		}
		else
		{
			// End:0x228
			if(__NFUN_130__(__NFUN_153__(Damage, StartDamage), __NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.SledgeDamage'), __NFUN_258__(DamageType, Class'AWEffects.SwipeSmashDamage'))))
			{
				// End:0x225
				if(HandleSledge(instigatedBy, Momentum, DamageType, Damage, HitLocation))
				{
					HeadShot = 1;
				}				
			}
			else
			{
				// End:0x26B
				if(__NFUN_130__(__NFUN_153__(Damage, StartDamage), __NFUN_258__(DamageType, Class'BaseFX.ScytheDamage')))
				{
					HandleScythe(instigatedBy, Momentum, DamageType, Damage, HitLocation);					
				}
				else
				{
					// End:0x2B9
					if(__NFUN_130__(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage'), __NFUN_258__(DamageType, Class'BaseFX.SmashDamage')), __NFUN_129__(bFloating)))
					{
						HandleExplosion(Damage, instigatedBy, HitLocation, Momentum, DamageType);
					}
				}
			}
		}
	}
	// End:0x2F0
	if(__NFUN_154__(int(HeadShot), 0))
	{
		Damage = ModifyDamageByBodyLocation(Damage, instigatedBy, HitLocation, Momentum, DamageType, HeadShot);
	}
	OrigMomentum = Momentum;
	// End:0x31B
	if(__NFUN_154__(int(HeadShot), 1))
	{
		Momentum = vect(0.0000000, 0.0000000, 0.0000000);
	}
	// End:0x33E
	if(__NFUN_258__(DamageType, Class'BaseFX.BulletDamage'))
	{
		Momentum = vect(0.0000000, 0.0000000, 0.0000000);
	}
	// End:0x387
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " client damage type "), string(DamageType)), " by "), string(instigatedBy)));
		return;
	}
	bAlreadyDead = __NFUN_152__(Health, 0);
	// End:0x3AC
	if(__NFUN_154__(int(Physics), int(0)))
	{
		SetMovementPhysics();
	}
	// End:0x3C3
	if(__NFUN_114__(instigatedBy, self))
	{
		__NFUN_221__(Momentum, 0.6000000);
	}
	Momentum = __NFUN_214__(Momentum, Mass);
	actualDamage = Level.Game.ReduceDamage(Damage, self, instigatedBy, HitLocation, Momentum, DamageType);
	// End:0x480
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_177__(Armor, float(0)), __NFUN_154__(int(HeadShot), 0)), __NFUN_129__(bReceivedHeadShot)), __NFUN_132__(__NFUN_114__(Controller, none), __NFUN_129__(Controller.bGodMode))), __NFUN_151__(actualDamage, 0)))
	{
		ArmorAbsorbDamage(instigatedBy, actualDamage, DamageType, HitLocation);
	}
	// End:0x4C2
	if(__NFUN_152__(actualDamage, 0))
	{
		// End:0x4C0
		if(__NFUN_119__(Controller, none))
		{
			Controller.NotifyTakeHit(instigatedBy, HitLocation, __NFUN_143__(StartDamage), DamageType, Momentum);
		}
		return;
	}
	// End:0x521
	if(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'))
	{
		// End:0x505
		if(__NFUN_119__(lambc, none))
		{
			lambc.CatchOnFire(FPSPawn(instigatedBy), __NFUN_114__(DamageType, Class'BaseFX.NapalmDamage'));			
		}
		else
		{
			SetOnFire(FPSPawn(instigatedBy), __NFUN_114__(DamageType, Class'BaseFX.NapalmDamage'));
		}
	}
	// End:0x558
	if(__NFUN_130__(__NFUN_114__(DamageType, Class'BaseFX.ChemDamage'), __NFUN_119__(lambc, none)))
	{
		lambc.ChemicalInfection(FPSPawn(instigatedBy));
		return;
	}
	// End:0x5E4
	if(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.AnthDamage'), __NFUN_119__(lambc, none)))
	{
		// End:0x5C9
		if(__NFUN_178__(TakesAnthraxDamage, 0.0000000))
		{
			// End:0x5C4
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
	// End:0x656
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Pawn(instigatedBy), none), P2Pawn(instigatedBy).bPlayer), bPlayerIsFriend))
	{
		FriendDamageThreshold = float(__NFUN_147__(int(FriendDamageThreshold), actualDamage));
		// End:0x656
		if(__NFUN_178__(FriendDamageThreshold, float(0)))
		{
			FriendDamageThreshold = 0.0000000;
			bPlayerIsFriend = false;
			bPlayerIsEnemy = true;
		}
	}
	// End:0x6CB
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Class<P2Damage>(DamageType), none), __NFUN_132__(__NFUN_129__(Class<P2Damage>(DamageType).default.bCanKill), __NFUN_130__(Class<P2Damage>(DamageType).default.bNoKillPlayers, bPlayer))), __NFUN_150__(__NFUN_147__(Health, actualDamage), OneUnitInHealth)))
	{
		Health = OneUnitInHealth;		
	}
	else
	{
		// End:0x743
		if(__NFUN_132__(__NFUN_114__(DamageType, Class'AWEffects.HeadKillDamage'), __NFUN_130__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.ShotGunDamage'), __NFUN_258__(DamageType, Class'BaseFX.RifleDamage')), __NFUN_258__(DamageType, Class'BaseFX.SledgeDamage')), __NFUN_258__(DamageType, Class'AWEffects.SwipeSmashDamage')), __NFUN_154__(int(HeadShot), 1))))
		{
			Health = __NFUN_147__(Health, actualDamage);
		}
	}
	LastDamageType = Class<P2Damage>(DamageType);
	// End:0x775
	if(__NFUN_217__(HitLocation, vect(0.0000000, 0.0000000, 0.0000000)))
	{
		HitLocation = Location;
	}
	// End:0x7FC
	if(bAlreadyDead)
	{
		__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " took regular damage "), string(DamageType)), " from "), string(instigatedBy)), " while already dead at "), string(Level.TimeSeconds)), " in state "), string(__NFUN_284__())));
		return;
	}
	// End:0x836
	if(__NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage'))
	{
		// End:0x833
		if(__NFUN_151__(Health, 0))
		{
			Momentum.Z = __NFUN_171__(0.2500000, Momentum.Z);
		}		
	}
	else
	{
		// End:0x881
		if(__NFUN_132__(__NFUN_114__(Class<P2Damage>(DamageType), none), __NFUN_129__(Class<P2Damage>(DamageType).default.bAllowZThrow)))
		{
			// End:0x881
			if(__NFUN_154__(int(Physics), int(1)))
			{
				Momentum.Z = 0.0000000;
			}
		}
	}
	// End:0x94D
	if(__NFUN_152__(Health, 0))
	{
		// End:0x8FA
		if(__NFUN_132__(__NFUN_132__(__NFUN_114__(DamageType, Class'BaseFX.OnFireDamage'), __NFUN_258__(DamageType, Class'BaseFX.BurnedDamage')), __NFUN_119__(MyBodyFire, none)))
		{
			// End:0x8F4
			if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
			{
				SwapToBurnVictim();				
			}
			else
			{
				SwapToBurnMPStart();
			}
		}
		// End:0x91A
		if(__NFUN_119__(instigatedBy, none))
		{
			Killer = instigatedBy.GetKillerController();
		}
		// End:0x935
		if(bPhysicsAnimUpdate)
		{
			TearOffMomentum = __NFUN_214__(OrigMomentum, Mass);
		}
		Died(Killer, DamageType, HitLocation);		
	}
	else
	{
		// End:0x97D
		if(__NFUN_258__(DamageType, Class'BaseFX.BulletDamage'))
		{
			AddVelocity(__NFUN_213__(__NFUN_174__(__NFUN_171__(__NFUN_195__(), 0.1000000), 0.1000000), Momentum));			
		}
		else
		{
			AddVelocity(Momentum);
		}
		// End:0x9BB
		if(__NFUN_119__(Controller, none))
		{
			Controller.NotifyTakeHit(instigatedBy, HitLocation, actualDamage, DamageType, Momentum);
		}
	}
	PlayHit(float(actualDamage), HitLocation, DamageType, OrigMomentum);
	__NFUN_512__(1.0000000);
	// End:0xA84
	if(__NFUN_130__(__NFUN_114__(DamageType, Class'BaseFX.OnFireDamage'), __NFUN_151__(actualDamage, 0)))
	{
		SetAmbientGlow(int(__NFUN_172__(float(__NFUN_144__(Health, int(default.AmbientGlow))), HealthMax)));
		// End:0xA84
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_151__(Health, 0), __NFUN_176__(float(Health), __NFUN_171__(__NFUN_195__(), float(25)))), __NFUN_119__(PersonController(Controller), none)), __NFUN_129__(PersonController(Controller).__NFUN_281__('DeathCrawlFromAttacker'))))
		{
			PersonController(Controller).DoDeathCrawlAway();
			SwapToBurnVictim();
		}
	}
	// End:0xAF0
	if(__NFUN_119__(lambc, none))
	{
		// End:0xAC1
		if(__NFUN_114__(DamageType, Class'BaseFX.ElectricalDamage'))
		{
			lambc.GetShocked(P2Pawn(instigatedBy), HitLocation);
			return;			
		}
		else
		{
			// End:0xAF0
			if(__NFUN_114__(DamageType, Class'BaseFX.RifleDamage'))
			{
				lambc.WingedByRifle(P2Pawn(instigatedBy), HitLocation);
				return;
			}
		}
	}
	return;
}
