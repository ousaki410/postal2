Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.HandleSpecialShots'
function HandleSpecialShots()
{
	local int Damage;

	// End:0x810
	if(__NFUN_132__(FPSPawn(instigatedBy).bPlayer, __NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).InMasochistMode())))
	{
		// End:0x810
		if(__NFUN_151__(Health, 0))
		{
			// End:0x765
			if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_114__(ThisDamage, Class'BaseFX.ShotGunDamage'), __NFUN_114__(ThisDamage, Class'BaseFX.RifleDamage')), __NFUN_114__(ThisDamage, Class'BaseFX.BulletDamage')), __NFUN_258__(ThisDamage, Class'BaseFX.SuperRifleDamage')), __NFUN_114__(ThisDamage, Class'BaseFX.SuperShotgunDamage')), __NFUN_114__(ThisDamage, Class'BaseFX.SuperBulletDamage')))
			{
				// End:0x120
				if(__NFUN_132__(__NFUN_132__(__NFUN_180__(TakesShotgunHeadShot, 0.0000000), __NFUN_180__(TakesShotgunHeadShot, 0.0000000)), __NFUN_180__(TakesPistolHeadShot, 0.0000000)))
				{
					SparkHit(HitLocation, Momentum, 1);
					DustHit(HitLocation, Momentum);
					returnDamage = 0;
					return true;
				}
				PercentUpBody = __NFUN_172__(__NFUN_175__(HitLocation.Z, Location.Z), CollisionHeight);
				// End:0x762
				if(__NFUN_177__(PercentUpBody, HEAD_RATIO_OF_FULL_HEIGHT))
				{
					DistToMe = __NFUN_225__(XYdir);
					// End:0x42E
					if(__NFUN_130__(__NFUN_132__(__NFUN_176__(DistToMe, float(140)), __NFUN_130__(__NFUN_119__(P2GameInfo(Level.Game), none), P2GameInfo(Level.Game).PlayerGetsHeadShots())), __NFUN_132__(__NFUN_114__(ThisDamage, Class'BaseFX.BulletDamage'), __NFUN_114__(ThisDamage, Class'BaseFX.SuperBulletDamage'))))
					{
						// End:0x41C
						if(__NFUN_132__(__NFUN_130__(__NFUN_177__(__NFUN_219__(Momentum, Vector(Rotation)), float(0)), CheckHeadForHit(HitLocation, ZDist)), __NFUN_130__(__NFUN_119__(P2GameInfo(Level.Game), none), P2GameInfo(Level.Game).PlayerGetsHeadShots())))
						{
							// End:0x2D9
							if(__NFUN_129__(__NFUN_130__(__NFUN_119__(P2GameInfo(Level.Game), none), P2GameInfo(Level.Game).PlayerGetsHeadShots())))
							{
								// End:0x2C2
								if(__NFUN_114__(ThisDamage, Class'BaseFX.SuperBulletDamage'))
								{
									BoostDamage = __NFUN_171__(TakesPistolHeadShot, float(2));
									// End:0x2AB
									if(__NFUN_177__(BoostDamage, 1.0000000))
									{
										BoostDamage = 1.0000000;
									}
									returnDamage = int(__NFUN_171__(BoostDamage, HealthMax));									
								}
								else
								{
									returnDamage = int(__NFUN_171__(TakesPistolHeadShot, HealthMax));
								}								
							}
							else
							{
								returnDamage = int(HealthMax);
							}
							// End:0x412
							if(__NFUN_130__(__NFUN_130__(__NFUN_153__(returnDamage, Health), bHeadCanComeOff), __NFUN_129__(__NFUN_130__(__NFUN_119__(P2GameInfo(Level.Game), none), P2GameInfo(Level.Game).PlayerGetsHeadShots()))))
							{
								// End:0x3CE
								if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(P2Pawn(instigatedBy), none)), P2Pawn(instigatedBy).bPlayer))
								{
									__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.PistolHeadShot);
								}
								// End:0x412
								if(Class'Postal2Game.P2Player'.static.BloodMode())
								{
									// End:0x402
									if(__NFUN_114__(ThisDamage, Class'BaseFX.SuperBulletDamage'))
									{
										ExplodeHead(HitLocation, Momentum);										
									}
									else
									{
										PunctureHead(HitLocation, Momentum);
									}
								}
							}
							HeadShot = 1;
							return true;
						}
						// End:0x42B
						if(__NFUN_177__(ZDist, float(0)))
						{
							return false;
						}						
					}
					else
					{
						// End:0x613
						if(__NFUN_132__(__NFUN_130__(__NFUN_176__(DistToMe, float(220)), __NFUN_114__(ThisDamage, Class'BaseFX.ShotGunDamage')), __NFUN_114__(ThisDamage, Class'BaseFX.SuperShotgunDamage')))
						{
							// End:0x601
							if(CheckHeadForHit(HitLocation, ZDist))
							{
								// End:0x51F
								if(__NFUN_129__(__NFUN_130__(__NFUN_119__(P2GameInfo(Level.Game), none), P2GameInfo(Level.Game).PlayerGetsHeadShots())))
								{
									// End:0x508
									if(P2GameInfoSingle(Level.Game).xManager.bSPHeadshots)
									{
										// End:0x4F6
										if(__NFUN_179__(TakesShotgunHeadShot, 0.5000000))
										{
											returnDamage = int(HealthMax);											
										}
										else
										{
											returnDamage = __NFUN_144__(Damage, 4);
										}										
									}
									else
									{
										returnDamage = int(__NFUN_171__(TakesShotgunHeadShot, HealthMax));
									}									
								}
								else
								{
									returnDamage = int(HealthMax);
								}
								// End:0x5F7
								if(__NFUN_130__(__NFUN_153__(returnDamage, Health), bHeadCanComeOff))
								{
									// End:0x5D5
									if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(P2Pawn(instigatedBy), none)), P2Pawn(instigatedBy).bPlayer))
									{
										__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.ShotgunHeadShot);
									}
									// End:0x5F7
									if(Class'Postal2Game.P2Player'.static.BloodMode())
									{
										ExplodeHead(HitLocation, Momentum);
									}
								}
								HeadShot = 1;
								return true;
							}
							// End:0x610
							if(__NFUN_177__(ZDist, float(0)))
							{
								return false;
							}							
						}
						else
						{
							// End:0x762
							if(__NFUN_132__(__NFUN_114__(ThisDamage, Class'BaseFX.RifleDamage'), __NFUN_258__(ThisDamage, Class'BaseFX.SuperRifleDamage')))
							{
								returnDamage = int(__NFUN_171__(TakesRifleHeadShot, HealthMax));
								// End:0x758
								if(__NFUN_130__(__NFUN_153__(returnDamage, Health), bHeadCanComeOff))
								{
									// End:0x713
									if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(P2Pawn(instigatedBy), none)), P2Pawn(instigatedBy).bPlayer), __NFUN_132__(__NFUN_114__(ThisDamage, Class'BaseFX.RifleDamage'), __NFUN_114__(ThisDamage, Class'BaseFX.SuperRifleDamage'))))
									{
										__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.RifleHeadShot);
									}
									// End:0x758
									if(Class'Postal2Game.P2Player'.static.BloodMode())
									{
										// End:0x748
										if(__NFUN_258__(ThisDamage, Class'BaseFX.SuperRifleDamage'))
										{
											ExplodeHead(HitLocation, Momentum);											
										}
										else
										{
											PunctureHead(HitLocation, Momentum);
										}
									}
								}
								HeadShot = 1;
								return true;
							}
						}
					}
				}				
			}
			else
			{
				// End:0x810
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfo(Level.Game), none), P2GameInfo(Level.Game).PlayerGetsHeadShots()), __NFUN_114__(ThisDamage, Class'BaseFX.MachineGunDamage')))
				{
					PercentUpBody = __NFUN_172__(__NFUN_175__(HitLocation.Z, Location.Z), CollisionHeight);
					// End:0x801
					if(__NFUN_177__(PercentUpBody, HEAD_RATIO_OF_FULL_HEIGHT))
					{
						returnDamage = int(__NFUN_171__(0.5000000, HealthMax));
						HeadShot = 1;
						return true;
					}
					// End:0x810
					if(__NFUN_177__(ZDist, float(0)))
					{
						return false;
					}
				}
			}
		}
	}
	// End:0xAC6
	if(__NFUN_258__(ThisDamage, Class'BaseFX.BludgeonDamage'))
	{
		// End:0xA36
		if(CheckHeadForHit(HitLocation, ZDist, true))
		{
			// End:0x917
			if(__NFUN_114__(ThisDamage, Class'BaseFX.ShovelDamage'))
			{
				// End:0x8BB
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bHeadCanComeOff, Class'Postal2Game.P2Player'.static.BloodMode()), __NFUN_179__(__NFUN_195__(), __NFUN_172__(float(Health), HealthMax))), __NFUN_132__(__NFUN_119__(P2Player(instigatedBy.Controller), none), __NFUN_114__(P2Player(Controller), none))))
				{
					returnDamage = int(__NFUN_171__(TakesShovelHeadShot, HealthMax));					
				}
				else
				{
					returnDamage = Damage;
				}
				// End:0x902
				if(__NFUN_153__(returnDamage, Health))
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
			else
			{
				// End:0x9F7
				if(__NFUN_114__(ThisDamage, Class'BaseFX.BatonDamage'))
				{
					// End:0x9E9
					if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()), __NFUN_119__(P2Pawn(instigatedBy), none)), P2Pawn(instigatedBy).bPlayer))
					{
						returnDamage = int(__NFUN_171__(TakesShotgunHeadShot, HealthMax));
						// End:0x9DC
						if(__NFUN_130__(__NFUN_153__(returnDamage, Health), bHeadCanComeOff))
						{
							// End:0x9DC
							if(Class'Postal2Game.P2Player'.static.BloodMode())
							{
								ExplodeHead(HitLocation, Momentum);
							}
						}
						HeadShot = 1;
						return true;						
					}
					else
					{
						returnDamage = Damage;
					}					
				}
				else
				{
					// End:0xA26
					if(__NFUN_114__(ThisDamage, Class'BaseFX.KickingDamage'))
					{
						__NFUN_264__(FootKickHead,,,,, GetRandPitch());
						returnDamage = Damage;						
					}
					else
					{
						returnDamage = Damage;
					}
				}
			}
			return true;			
		}
		else
		{
			// End:0xA5A
			if(__NFUN_114__(ThisDamage, Class'BaseFX.ShovelDamage'))
			{
				__NFUN_264__(ShovelHitBody,,,,, GetRandPitch());				
			}
			else
			{
				// End:0xA7B
				if(__NFUN_114__(ThisDamage, Class'BaseFX.KickingDamage'))
				{
					__NFUN_264__(FootKickBody,,,,, GetRandPitch());
				}
			}
			// End:0xAC6
			if(__NFUN_129__(__NFUN_258__(ThisDamage, Class'BaseFX.CuttingDamage')))
			{
				// End:0xABB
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
