Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:570 Names Offset:64 Exports Count:242 Exports Offset:81079 Imports Count:412 Imports Offset:77399
GUID:082F2B314BF23459F6B366A67DFE0B03
Generations Count:1
Performing command: 'obj decompile MultiStuff.MpGary.HandleSpecialShots'
function HandleSpecialShots()
{
	local int Damage;

	// End:0x60C
	if(FPSPawn(instigatedBy).bPlayer)
	{
		// End:0x60C
		if(__NFUN_151__(Health, 0))
		{
			// End:0x584
			if(__NFUN_132__(__NFUN_132__(__NFUN_114__(ThisDamage, Class'BaseFX.ShotGunDamage'), __NFUN_114__(ThisDamage, Class'BaseFX.RifleDamage')), __NFUN_114__(ThisDamage, Class'BaseFX.BulletDamage')))
			{
				// End:0xAF
				if(__NFUN_132__(__NFUN_132__(__NFUN_180__(TakesShotgunHeadShot, 0.0000000), __NFUN_180__(TakesShotgunHeadShot, 0.0000000)), __NFUN_180__(TakesPistolHeadShot, 0.0000000)))
				{
					SparkHit(HitLocation, Momentum, 1);
					DustHit(HitLocation, Momentum);
					returnDamage = 0;
					return true;
				}
				// End:0x581
				if(__NFUN_177__(PercentOfBody, 0.0000000))
				{
					DistToMe = __NFUN_225__(XYdir);
					// End:0x316
					if(__NFUN_130__(__NFUN_132__(__NFUN_176__(DistToMe, float(140)), __NFUN_130__(__NFUN_119__(P2GameInfo(Level.Game), none), P2GameInfo(Level.Game).PlayerGetsHeadShots())), __NFUN_114__(ThisDamage, Class'BaseFX.BulletDamage')))
					{
						// End:0x304
						if(__NFUN_132__(__NFUN_130__(__NFUN_177__(__NFUN_219__(Momentum, Vector(Rotation)), float(0)), CheckHeadForHit(HitLocation, ZDist)), __NFUN_130__(__NFUN_119__(P2GameInfo(Level.Game), none), P2GameInfo(Level.Game).PlayerGetsHeadShots())))
						{
							// End:0x1E3
							if(__NFUN_129__(__NFUN_130__(__NFUN_119__(P2GameInfo(Level.Game), none), P2GameInfo(Level.Game).PlayerGetsHeadShots())))
							{
								returnDamage = int(__NFUN_171__(TakesPistolHeadShot, HealthMax));								
							}
							else
							{
								returnDamage = int(HealthMax);
							}
							// End:0x2FA
							if(__NFUN_130__(__NFUN_130__(__NFUN_153__(returnDamage, Health), bHeadCanComeOff), __NFUN_129__(__NFUN_130__(__NFUN_119__(P2GameInfo(Level.Game), none), P2GameInfo(Level.Game).PlayerGetsHeadShots()))))
							{
								// End:0x2D8
								if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(P2Pawn(instigatedBy), none)), P2Pawn(instigatedBy).bPlayer))
								{
									__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.PistolHeadShot);
								}
								// End:0x2FA
								if(Class'Postal2Game.P2Player'.static.BloodMode())
								{
									PunctureHead(HitLocation, Momentum);
								}
							}
							HeadShot = 1;
							return true;
						}
						// End:0x313
						if(__NFUN_177__(ZDist, float(0)))
						{
							return false;
						}						
					}
					else
					{
						// End:0x490
						if(__NFUN_130__(__NFUN_176__(DistToMe, float(220)), __NFUN_114__(ThisDamage, Class'BaseFX.ShotGunDamage')))
						{
							// End:0x47E
							if(CheckHeadForHit(HitLocation, ZDist))
							{
								// End:0x39C
								if(__NFUN_129__(__NFUN_130__(__NFUN_119__(P2GameInfo(Level.Game), none), P2GameInfo(Level.Game).PlayerGetsHeadShots())))
								{
									returnDamage = int(__NFUN_171__(TakesShotgunHeadShot, HealthMax));									
								}
								else
								{
									returnDamage = int(HealthMax);
								}
								// End:0x474
								if(__NFUN_130__(__NFUN_153__(returnDamage, Health), bHeadCanComeOff))
								{
									// End:0x452
									if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(P2Pawn(instigatedBy), none)), P2Pawn(instigatedBy).bPlayer))
									{
										__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.ShotgunHeadShot);
									}
									// End:0x474
									if(Class'Postal2Game.P2Player'.static.BloodMode())
									{
										ExplodeHead(HitLocation, Momentum);
									}
								}
								HeadShot = 1;
								return true;
							}
							// End:0x48D
							if(__NFUN_177__(ZDist, float(0)))
							{
								return false;
							}							
						}
						else
						{
							// End:0x581
							if(__NFUN_114__(ThisDamage, Class'BaseFX.RifleDamage'))
							{
								returnDamage = int(HealthMax);
								// End:0x577
								if(__NFUN_130__(__NFUN_153__(returnDamage, Health), bHeadCanComeOff))
								{
									// End:0x555
									if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(P2Pawn(instigatedBy), none)), P2Pawn(instigatedBy).bPlayer))
									{
										__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.RifleHeadShot);
									}
									// End:0x577
									if(Class'Postal2Game.P2Player'.static.BloodMode())
									{
										PunctureHead(HitLocation, Momentum);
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
				// End:0x60C
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfo(Level.Game), none), P2GameInfo(Level.Game).PlayerGetsHeadShots()), __NFUN_114__(ThisDamage, Class'BaseFX.MachineGunDamage')))
				{
					// End:0x5FD
					if(__NFUN_177__(PercentOfBody, 0.0000000))
					{
						returnDamage = int(__NFUN_171__(0.5000000, HealthMax));
						HeadShot = 1;
						return true;
					}
					// End:0x60C
					if(__NFUN_177__(ZDist, float(0)))
					{
						return false;
					}
				}
			}
		}
	}
	// End:0x894
	if(__NFUN_258__(ThisDamage, Class'BaseFX.BludgeonDamage'))
	{
		// End:0x832
		if(CheckHeadForHit(HitLocation, ZDist, true))
		{
			// End:0x713
			if(__NFUN_114__(ThisDamage, Class'BaseFX.ShovelDamage'))
			{
				// End:0x6B7
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bHeadCanComeOff, Class'Postal2Game.P2Player'.static.BloodMode()), __NFUN_179__(__NFUN_195__(), __NFUN_172__(float(Health), HealthMax))), __NFUN_132__(__NFUN_119__(P2Player(instigatedBy.Controller), none), __NFUN_114__(P2Player(Controller), none))))
				{
					returnDamage = int(__NFUN_171__(TakesShovelHeadShot, HealthMax));					
				}
				else
				{
					returnDamage = Damage;
				}
				// End:0x6FE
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
				// End:0x7F3
				if(__NFUN_114__(ThisDamage, Class'BaseFX.BatonDamage'))
				{
					// End:0x7E5
					if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()), __NFUN_119__(P2Pawn(instigatedBy), none)), P2Pawn(instigatedBy).bPlayer))
					{
						returnDamage = int(__NFUN_171__(TakesShotgunHeadShot, HealthMax));
						// End:0x7D8
						if(__NFUN_130__(__NFUN_153__(returnDamage, Health), bHeadCanComeOff))
						{
							// End:0x7D8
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
					// End:0x822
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
			// End:0x856
			if(__NFUN_114__(ThisDamage, Class'BaseFX.ShovelDamage'))
			{
				__NFUN_264__(ShovelHitBody,,,,, GetRandPitch());				
			}
			else
			{
				// End:0x877
				if(__NFUN_114__(ThisDamage, Class'BaseFX.KickingDamage'))
				{
					__NFUN_264__(FootKickBody,,,,, GetRandPitch());
				}
			}
			// End:0x894
			if(__NFUN_129__(__NFUN_258__(ThisDamage, Class'BaseFX.CuttingDamage')))
			{
				ThisDamage = Class'BaseFX.BodyDamage';
			}
		}
	}
	return false;
	return;
}
