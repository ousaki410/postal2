Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonBase.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x11
	if(__NFUN_114__(DamageType, Class'AWEffects.HeadKillDamage'))
	{
		return;
	}
	// End:0x23
	if(__NFUN_119__(AWZombie(instigatedBy), none))
	{
		return;
	}
	// End:0x30
	if(__NFUN_114__(Controller, none))
	{
		return;
	}
	StartDamage = Damage;
	DamageInstigator = instigatedBy;
	// End:0x6F
	if(__NFUN_258__(DamageType, Class'BaseFX.MacheteDamage'))
	{
		Damage = int(__NFUN_171__(TakesMacheteDamage, float(Damage)));		
	}
	else
	{
		// End:0x98
		if(__NFUN_258__(DamageType, Class'BaseFX.SledgeDamage'))
		{
			Damage = int(__NFUN_171__(TakesSledgeDamage, float(Damage)));			
		}
		else
		{
			// End:0xC1
			if(__NFUN_258__(DamageType, Class'AWEffects.SwipeSmashDamage'))
			{
				Damage = int(__NFUN_171__(TakesZombieSmashDamage, float(Damage)));				
			}
			else
			{
				// End:0xE7
				if(__NFUN_258__(DamageType, Class'BaseFX.ScytheDamage'))
				{
					Damage = int(__NFUN_171__(TakesScytheDamage, float(Damage)));
				}
			}
		}
	}
	// End:0x24C
	if(__NFUN_114__(P2Player(Controller), none))
	{
		// End:0x154
		if(__NFUN_258__(DamageType, Class'BaseFX.MacheteDamage'))
		{
			// End:0x146
			if(__NFUN_153__(Damage, StartDamage))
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
			// End:0x1CB
			if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.SledgeDamage'), __NFUN_258__(DamageType, Class'AWEffects.SwipeSmashDamage')))
			{
				// End:0x1B0
				if(__NFUN_153__(Damage, StartDamage))
				{
					bUseSuper = __NFUN_129__(HandleSledge(instigatedBy, Momentum, DamageType, Damage, HitLocation));					
				}
				else
				{
					// End:0x1C8
					if(__NFUN_177__(TakesSledgeDamage, float(0)))
					{
						DamageType = Class'BaseFX.BludgeonDamage';
					}
				}				
			}
			else
			{
				// End:0x223
				if(__NFUN_258__(DamageType, Class'BaseFX.ScytheDamage'))
				{
					// End:0x215
					if(__NFUN_153__(Damage, StartDamage))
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
					// End:0x241
					if(__NFUN_258__(DamageType, Class'BaseFX.BaliDamage'))
					{
						ConvertToCuttingDamage(DamageType);						
					}
					else
					{
						bUseSuper = true;
					}
				}
			}
		}		
	}
	else
	{
		bUseSuper = true;
	}
	// End:0x456
	if(__NFUN_129__(bUseSuper))
	{
		actualDamage = Level.Game.ReduceDamage(Damage, self, instigatedBy, HitLocation, Momentum, DamageType);
		LastDamageType = Class<P2Damage>(DamageType);
		// End:0x2FC
		if(__NFUN_130__(__NFUN_130__(__NFUN_177__(Armor, float(0)), bHasHead), __NFUN_132__(__NFUN_114__(Controller, none), __NFUN_129__(Controller.bGodMode))))
		{
			ArmorAbsorbDamage(instigatedBy, actualDamage, DamageType, HitLocation);
		}
		// End:0x33E
		if(__NFUN_152__(Damage, 0))
		{
			// End:0x33C
			if(__NFUN_119__(Controller, none))
			{
				Controller.NotifyTakeHit(instigatedBy, HitLocation, __NFUN_143__(StartDamage), DamageType, Momentum);
			}
			return;
		}
		PlayHit(float(actualDamage), HitLocation, DamageType, Momentum);
		Health = __NFUN_147__(Health, actualDamage);
		// End:0x3CA
		if(__NFUN_152__(Health, 0))
		{
			// End:0x397
			if(__NFUN_119__(instigatedBy, none))
			{
				Killer = instigatedBy.GetKillerController();
			}
			// End:0x3B2
			if(bPhysicsAnimUpdate)
			{
				TearOffMomentum = __NFUN_214__(Momentum, Mass);
			}
			Died(Killer, DamageType, HitLocation);			
		}
		else
		{
			// End:0x415
			if(__NFUN_132__(__NFUN_114__(Class<P2Damage>(DamageType), none), __NFUN_129__(Class<P2Damage>(DamageType).default.bAllowZThrow)))
			{
				// End:0x415
				if(__NFUN_154__(int(Physics), int(1)))
				{
					Momentum.Z = 0.0000000;
				}
			}
			AddVelocity(Momentum);
			// End:0x453
			if(__NFUN_119__(Controller, none))
			{
				Controller.NotifyTakeHit(instigatedBy, HitLocation, Damage, DamageType, Momentum);
			}
		}		
	}
	else
	{
		super(PersonPawn).TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	}
	return;
}
