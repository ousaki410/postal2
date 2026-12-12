Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.HandleSpecialShots'
function HandleSpecialShots()
{
	local int Damage;

	// End:0x3B9
	if(FPSPawn(instigatedBy).bPlayer)
	{
		// End:0x3B9
		if(__NFUN_151__(Health, 0))
		{
			// End:0x3B9
			if(__NFUN_132__(__NFUN_132__(__NFUN_114__(ThisDamage, Class'BaseFX.ShotGunDamage'), __NFUN_114__(ThisDamage, Class'BaseFX.SuperShotgunDamage')), __NFUN_258__(ThisDamage, Class'BaseFX.RifleDamage')))
			{
				// End:0x9F
				if(__NFUN_132__(__NFUN_180__(TakesShotgunHeadShot, 0.0000000), __NFUN_180__(TakesRifleHeadShot, 0.0000000)))
				{
					SparkHit(HitLocation, Momentum, 1);
					DustHit(HitLocation, Momentum);
					returnDamage = 0;
					return true;
				}
				PercentUpBody = __NFUN_172__(__NFUN_175__(HitLocation.Z, Location.Z), CollisionHeight);
				// End:0x3B9
				if(__NFUN_177__(PercentUpBody, HEAD_RATIO_OF_FULL_HEIGHT))
				{
					DistToMe = __NFUN_225__(XYdir);
					// End:0x26E
					if(__NFUN_132__(__NFUN_130__(__NFUN_176__(DistToMe, float(220)), __NFUN_114__(ThisDamage, Class'BaseFX.ShotGunDamage')), __NFUN_114__(ThisDamage, Class'BaseFX.SuperShotgunDamage')))
					{
						// End:0x25C
						if(CheckHeadForHit(HitLocation, ZDist))
						{
							// End:0x175
							if(__NFUN_129__(__NFUN_130__(__NFUN_119__(P2GameInfo(Level.Game), none), P2GameInfo(Level.Game).PlayerGetsHeadShots())))
							{
								returnDamage = int(__NFUN_171__(TakesShotgunHeadShot, HealthMax));								
							}
							else
							{
								returnDamage = int(__NFUN_174__(HealthMax, float(1)));
							}
							// End:0x252
							if(__NFUN_130__(__NFUN_153__(returnDamage, Health), bHeadCanComeOff))
							{
								// End:0x230
								if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(P2Pawn(instigatedBy), none)), P2Pawn(instigatedBy).bPlayer))
								{
									__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.ShotgunHeadShot);
								}
								// End:0x252
								if(Class'Postal2Game.P2Player'.static.BloodMode())
								{
									ExplodeHead(HitLocation, Momentum);
								}
							}
							HeadShot = 1;
							return true;
						}
						// End:0x26B
						if(__NFUN_177__(ZDist, float(0)))
						{
							return false;
						}						
					}
					else
					{
						// End:0x3B9
						if(__NFUN_258__(ThisDamage, Class'BaseFX.RifleDamage'))
						{
							// End:0x2D2
							if(__NFUN_129__(__NFUN_130__(__NFUN_119__(P2GameInfo(Level.Game), none), P2GameInfo(Level.Game).PlayerGetsHeadShots())))
							{
								returnDamage = int(__NFUN_171__(TakesShotgunHeadShot, HealthMax));								
							}
							else
							{
								returnDamage = int(__NFUN_174__(HealthMax, float(1)));
							}
							// End:0x3AF
							if(__NFUN_130__(__NFUN_153__(returnDamage, Health), bHeadCanComeOff))
							{
								// End:0x38D
								if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(P2Pawn(instigatedBy), none)), P2Pawn(instigatedBy).bPlayer))
								{
									__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.RifleHeadShot);
								}
								// End:0x3AF
								if(Class'Postal2Game.P2Player'.static.BloodMode())
								{
									ExplodeHead(HitLocation, Momentum);
								}
							}
							HeadShot = 1;
							return true;
						}
					}
				}
			}
		}
	}
	return false;
	return;
}
