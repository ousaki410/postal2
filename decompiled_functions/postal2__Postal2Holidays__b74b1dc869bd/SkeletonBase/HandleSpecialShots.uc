Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonBase.HandleSpecialShots'
function HandleSpecialShots()
{
	local int Damage;

	// End:0x182
	if(FPSPawn(instigatedBy).bPlayer)
	{
		// End:0x182
		if(__NFUN_151__(Health, 0))
		{
			// End:0x182
			if(__NFUN_132__(__NFUN_114__(ThisDamage, Class'BaseFX.ShotGunDamage'), __NFUN_114__(ThisDamage, Class'BaseFX.RifleDamage')))
			{
				// End:0x8D
				if(__NFUN_132__(__NFUN_180__(TakesShotgunHeadShot, 0.0000000), __NFUN_180__(TakesRifleHeadShot, 0.0000000)))
				{
					SparkHit(HitLocation, Momentum, 1);
					DustHit(HitLocation, Momentum);
					returnDamage = 0;
					return true;
				}
				PercentUpBody = __NFUN_172__(__NFUN_175__(HitLocation.Z, Location.Z), CollisionHeight);
				// End:0x182
				if(__NFUN_177__(PercentUpBody, HEAD_RATIO_OF_FULL_HEIGHT))
				{
					DistToMe = __NFUN_225__(XYdir);
					// End:0x145
					if(__NFUN_130__(__NFUN_176__(DistToMe, float(220)), __NFUN_114__(ThisDamage, Class'BaseFX.ShotGunDamage')))
					{
						// End:0x133
						if(CheckHeadForHit(HitLocation, ZDist))
						{
							// End:0x129
							if(bHeadCanComeOff)
							{
								// End:0x129
								if(Class'Postal2Game.P2Player'.static.BloodMode())
								{
									ExplodeHead(HitLocation, Momentum);
								}
							}
							HeadShot = 1;
							return true;
						}
						// End:0x142
						if(__NFUN_177__(ZDist, float(0)))
						{
							return false;
						}						
					}
					else
					{
						// End:0x182
						if(__NFUN_114__(ThisDamage, Class'BaseFX.RifleDamage'))
						{
							HandleSever(instigatedBy, Momentum, ThisDamage, -1, Damage, HitLocation);
							HeadShot = 1;
							return true;
						}
					}
				}
			}
		}
	}
	// End:0x2A6
	if(__NFUN_258__(ThisDamage, Class'BaseFX.BludgeonDamage'))
	{
		// End:0x216
		if(CheckHeadForHit(HitLocation, ZDist, true))
		{
			// End:0x211
			if(__NFUN_114__(ThisDamage, Class'BaseFX.ShovelDamage'))
			{
				// End:0x1FF
				if(__NFUN_130__(bHeadCanComeOff, Class'Postal2Game.P2Player'.static.BloodMode()))
				{
					PopOffHead(HitLocation, Momentum);
					HeadShot = 1;
					__NFUN_264__(ShovelCleaveHead,,,,, GetRandPitch());					
				}
				else
				{
					__NFUN_264__(ShovelHitHead,,,,, GetRandPitch());
				}
			}
			return true;			
		}
		else
		{
			// End:0x23A
			if(__NFUN_114__(ThisDamage, Class'BaseFX.ShovelDamage'))
			{
				__NFUN_264__(ShovelHitBody,,,,, GetRandPitch());				
			}
			else
			{
				// End:0x25B
				if(__NFUN_114__(ThisDamage, Class'BaseFX.KickingDamage'))
				{
					__NFUN_264__(FootKickBody,,,,, GetRandPitch());
				}
			}
			// End:0x2A6
			if(__NFUN_129__(__NFUN_258__(ThisDamage, Class'BaseFX.CuttingDamage')))
			{
				// End:0x29B
				if(__NFUN_132__(__NFUN_114__(ThisDamage, Class'BaseFX.CuttingDamageShovel'), __NFUN_114__(ThisDamage, Class'BaseFX.ShovelDamage')))
				{
					ThisDamage = Class'BaseFX.BodyDamageShovel';					
				}
				else
				{
					ThisDamage = Class'BaseFX.BodyDamage';
				}
			}
		}
	}
	return false;
	return;
}
