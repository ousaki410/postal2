Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x0D
	if(__NFUN_114__(Controller, none))
	{
		return;
	}
	StartDamage = Damage;
	DamageInstigator = instigatedBy;
	OriginalDamageType = DamageType;
	// End:0x57
	if(__NFUN_258__(DamageType, Class'BaseFX.MacheteDamage'))
	{
		Damage = int(__NFUN_171__(TakesMacheteDamage, float(Damage)));		
	}
	else
	{
		// End:0x80
		if(__NFUN_258__(DamageType, Class'BaseFX.SledgeDamage'))
		{
			Damage = int(__NFUN_171__(TakesSledgeDamage, float(Damage)));			
		}
		else
		{
			// End:0xA9
			if(__NFUN_258__(DamageType, Class'AWEffects.SwipeSmashDamage'))
			{
				Damage = int(__NFUN_171__(TakesZombieSmashDamage, float(Damage)));				
			}
			else
			{
				// End:0xCF
				if(__NFUN_258__(DamageType, Class'BaseFX.ScytheDamage'))
				{
					Damage = int(__NFUN_171__(TakesScytheDamage, float(Damage)));
				}
			}
		}
	}
	// End:0x3C5
	if(__NFUN_132__(__NFUN_114__(P2Player(Controller), none), __NFUN_130__(__NFUN_130__(__NFUN_119__(P2Player(Controller), none), bMasochistPlayer), __NFUN_129__(P2Player(Controller).bGodMode))))
	{
		// End:0x185
		if(__NFUN_258__(DamageType, Class'BaseFX.MacheteDamage'))
		{
			// End:0x177
			if(__NFUN_132__(__NFUN_153__(Damage, StartDamage), __NFUN_151__(Damage, Health)))
			{
				bUseSuper = __NFUN_129__(HandleSever(instigatedBy, Momentum, DamageType, -2, Damage, HitLocation));				
			}
			else
			{
				ConvertToCuttingDamage(DamageType);
			}			
		}
		else
		{
			// End:0x20D
			if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.SledgeDamage'), __NFUN_258__(DamageType, Class'AWEffects.SwipeSmashDamage')))
			{
				// End:0x1F2
				if(__NFUN_132__(__NFUN_153__(Damage, StartDamage), __NFUN_151__(Damage, Health)))
				{
					bUseSuper = __NFUN_129__(HandleSledge(instigatedBy, Momentum, DamageType, Damage, HitLocation));					
				}
				else
				{
					// End:0x20A
					if(__NFUN_177__(TakesSledgeDamage, float(0)))
					{
						DamageType = Class'BaseFX.BludgeonDamage';
					}
				}				
			}
			else
			{
				// End:0x28A
				if(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.ScytheDamage'), __NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.SuperShotgunBodyDamage'))))
				{
					// End:0x27C
					if(__NFUN_132__(__NFUN_153__(Damage, StartDamage), __NFUN_151__(Damage, Health)))
					{
						bUseSuper = __NFUN_129__(HandleScythe(instigatedBy, Momentum, DamageType, Damage, HitLocation));						
					}
					else
					{
						ConvertToCuttingDamage(DamageType);
					}					
				}
				else
				{
					// End:0x2F3
					if(__NFUN_258__(DamageType, Class'BaseFX.BaliDamage'))
					{
						// End:0x2E5
						if(__NFUN_132__(__NFUN_153__(Damage, StartDamage), __NFUN_151__(Damage, Health)))
						{
							bUseSuper = __NFUN_129__(HandleBali(instigatedBy, Momentum, DamageType, Damage, HitLocation));							
						}
						else
						{
							ConvertToCuttingDamage(DamageType);
						}						
					}
					else
					{
						// End:0x361
						if(__NFUN_258__(DamageType, Class'BaseFX.SuperShotgunBodyDamage'))
						{
							// End:0x353
							if(__NFUN_132__(__NFUN_153__(Damage, StartDamage), __NFUN_151__(Damage, Health)))
							{
								bUseSuper = __NFUN_129__(HandleBulletSever(instigatedBy, Momentum, DamageType, -2, Damage, HitLocation));								
							}
							else
							{
								ConvertToCuttingDamage(DamageType);
							}							
						}
						else
						{
							// End:0x3BA
							if(__NFUN_258__(DamageType, Class'BaseFX.SuperRifleDamage'))
							{
								// End:0x3AF
								if(__NFUN_179__(float(Damage), __NFUN_175__(float(Health), 30.0000000)))
								{
									HandleBulletSever(instigatedBy, Momentum, DamageType, -2, Damage, HitLocation);
								}
								bUseSuper = true;								
							}
							else
							{
								bUseSuper = true;
							}
						}
					}
				}
			}
		}		
	}
	else
	{
		bUseSuper = true;
	}
	// End:0x5CF
	if(__NFUN_129__(bUseSuper))
	{
		actualDamage = Level.Game.ReduceDamage(Damage, self, instigatedBy, HitLocation, Momentum, DamageType);
		LastDamageType = Class<P2Damage>(DamageType);
		// End:0x475
		if(__NFUN_130__(__NFUN_130__(__NFUN_177__(Armor, float(0)), bHasHead), __NFUN_132__(__NFUN_114__(Controller, none), __NFUN_129__(Controller.bGodMode))))
		{
			ArmorAbsorbDamage(instigatedBy, actualDamage, DamageType, HitLocation);
		}
		// End:0x4B7
		if(__NFUN_152__(Damage, 0))
		{
			// End:0x4B5
			if(__NFUN_119__(Controller, none))
			{
				Controller.NotifyTakeHit(instigatedBy, HitLocation, __NFUN_143__(StartDamage), DamageType, Momentum);
			}
			return;
		}
		PlayHit(float(actualDamage), HitLocation, DamageType, Momentum);
		Health = __NFUN_147__(Health, actualDamage);
		// End:0x543
		if(__NFUN_152__(Health, 0))
		{
			// End:0x510
			if(__NFUN_119__(instigatedBy, none))
			{
				Killer = instigatedBy.GetKillerController();
			}
			// End:0x52B
			if(bPhysicsAnimUpdate)
			{
				TearOffMomentum = __NFUN_214__(Momentum, Mass);
			}
			Died(Killer, DamageType, HitLocation);			
		}
		else
		{
			// End:0x58E
			if(__NFUN_132__(__NFUN_114__(Class<P2Damage>(DamageType), none), __NFUN_129__(Class<P2Damage>(DamageType).default.bAllowZThrow)))
			{
				// End:0x58E
				if(__NFUN_154__(int(Physics), int(1)))
				{
					Momentum.Z = 0.0000000;
				}
			}
			AddVelocity(Momentum);
			// End:0x5CC
			if(__NFUN_119__(Controller, none))
			{
				Controller.NotifyTakeHit(instigatedBy, HitLocation, Damage, DamageType, Momentum);
			}
		}		
	}
	else
	{
		super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
		// End:0x65A
		if(__NFUN_152__(Health, 0))
		{
			MultiplayerDismemberment(OriginalDamageType, HitLocation);
			// End:0x65A
			if(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage'), P2GameInfo(Level.Game).bEnableExplosionDismemberment))
			{
				HandleExplosionDead(Damage, instigatedBy, HitLocation, Momentum, DamageType);
			}
		}
	}
	return;
}
