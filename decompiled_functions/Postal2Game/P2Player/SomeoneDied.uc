Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.SomeoneDied'
function SomeoneDied()
{
	local @NULL DeadGuy;

	// End:0x642
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(Killer, MyPawn), __NFUN_119__(Level.Game, none)), FPSGameInfo(Level.Game).bIsSingleplayer))
	{
		bValidQuickKilling = __NFUN_130__(ValidQuickKill(DeadGuy), bQuickKilling);
		// End:0x10C
		if(bValidQuickKilling)
		{
			// End:0xDB
			if(__NFUN_176__(__NFUN_175__(Level.TimeSeconds, QuickKillLastTime), float(__NFUN_147__(16, QuickKillSoundIndex))))
			{
				QuickKillLastTime = Level.TimeSeconds;
				DelayedSayLine = QuickKillLine;
				bWaitingToTalk = true;
				SayTime = 0.8000000;
				DeadGuy.PickQuickKillPrize(QuickKillSoundIndex);				
			}
			else
			{
				bQuickKilling = false;
			}
			// End:0x10C
			if(__NFUN_132__(__NFUN_177__(SayTime, float(0)), bWaitingToTalk))
			{
				__NFUN_280__(SayTime, false);
				bStillTalking = true;
			}
		}
		// End:0x124
		if(__NFUN_177__(DualWieldUseTime, float(0)))
		{
			MadeDualWieldKill(DeadGuy);
		}
		// End:0x642
		if(__NFUN_130__(__NFUN_129__(bStillTalking), __NFUN_129__(bValidQuickKilling)))
		{
			// End:0x148
			if(__NFUN_178__(__NFUN_195__(), SayThingsOnGuyDeathFreq))
			{
			}
			// End:0x171
			if(__NFUN_132__(__NFUN_177__(SayTime, float(0)), bWaitingToTalk))
			{
				__NFUN_280__(SayTime, false);
				bStillTalking = true;
			}
			SayTime = 0.0000000;
			// End:0x1DF
			if(__NFUN_132__(__NFUN_114__(DeadDamageType, Class'BaseFX.OnFireDamage'), __NFUN_258__(DeadDamageType, Class'BaseFX.BurnedDamage')))
			{
				// End:0x1DC
				if(__NFUN_178__(__NFUN_195__(), SayThingsOnGuyBurningDeathFreq))
				{
					SayTime = __NFUN_174__(MyPawn.Say(MyPawn.myDialog.lDude_BurningPeople), 0.5000000);
				}				
			}
			else
			{
				// End:0x22A
				if(DudeIsCop())
				{
					// End:0x227
					if(__NFUN_178__(__NFUN_195__(), SayThingsOnGuyDeathFreq))
					{
						SayTime = __NFUN_174__(MyPawn.Say(MyPawn.myDialog.lDude_AttackAsCop), 0.5000000);
					}					
				}
				else
				{
					// End:0x296
					if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2MoCapPawn(DeadGuy), none), DeadGuy.__NFUN_303__('AWZombie')), __NFUN_178__(__NFUN_195__(), SayThingsOnZombieKillFreq)), __NFUN_151__(DudeZombieKill.Length, 0)))
					{
						DelayedSaySound = DudeZombieKill[__NFUN_167__(DudeZombieKill.Length)];
						SayTime = 0.8000000;
						bWaitingToTalk = true;						
					}
					else
					{
						// End:0x619
						if(__NFUN_130__(__NFUN_178__(__NFUN_195__(), SayThingsOnGuyDeathFreq), __NFUN_129__(DeadGuy.__NFUN_303__('AWZombie'))))
						{
							// End:0x331
							if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2MoCapPawn(DeadGuy), none), __NFUN_132__(P2MoCapPawn(DeadGuy).bHalloween, DeadGuy.__NFUN_303__('SkeletonBase'))), __NFUN_151__(DudeHalloweenKill.Length, 0)))
							{
								DelayedSaySound = DudeHalloweenKill[__NFUN_167__(DudeHalloweenKill.Length)];
								SayTime = 0.8000000;
								bWaitingToTalk = true;								
							}
							else
							{
								// End:0x3A3
								if(__NFUN_132__(__NFUN_132__(__NFUN_258__(DeadDamageType, Class'BaseFX.MacheteDamage'), __NFUN_258__(DeadDamageType, Class'BaseFX.ScytheDamage')), __NFUN_130__(__NFUN_258__(DeadDamageType, Class'BaseFX.BaliDamage'), __NFUN_129__(__NFUN_258__(DeadDamageType, Class'BaseFX.SuperShotgunBodyDamage')))))
								{
									DelayedSaySound = DudeBladeKill[__NFUN_167__(DudeBladeKill.Length)];
									SayTime = 0.8000000;
									bWaitingToTalk = true;									
								}
								else
								{
									// End:0x572
									if(__NFUN_258__(DeadDamageType, Class'BaseFX.BulletDamage'))
									{
										// End:0x44B
										if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bQuickKilling), __NFUN_176__(__NFUN_195__(), 0.0700000)), ValidQuickKill(DeadGuy)))
										{
											bQuickKilling = true;
											QuickKillSoundIndex = 0;
											// End:0x417
											if(__NFUN_176__(__NFUN_195__(), 0.5000000))
											{
												QuickKillLine = MyPawn.myDialog.lDude_QuickKills;												
											}
											else
											{
												QuickKillLine = MyPawn.myDialog.lDude_QuickKills2;
											}
											QuickKillLastTime = Level.TimeSeconds;											
										}
										else
										{
											// End:0x50B
											if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_176__(__NFUN_195__(), 0.4000000), __NFUN_132__(__NFUN_132__(__NFUN_132__(P2MoCapPawn(DeadGuy).bIsBlack, P2MoCapPawn(DeadGuy).bIsMexican), P2MoCapPawn(DeadGuy).bIsHindu), P2MoCapPawn(DeadGuy).bIsAsian)), __NFUN_129__(DeadGuy.__NFUN_303__('Military'))), __NFUN_129__(DeadGuy.__NFUN_303__('AWMilitary'))))
											{
												DelayedSayLine = MyPawn.myDialog.lDude_ShootMinorities;												
											}
											else
											{
												// End:0x53F
												if(DeadGuy.__NFUN_303__('Bums'))
												{
													DelayedSayLine = MyPawn.myDialog.lDude_ShootBum;													
												}
												else
												{
													DelayedSayLine = MyPawn.myDialog.lDude_KillWithGun;
												}
											}
											bWaitingToTalk = true;
											SayTime = 0.8000000;
										}										
									}
									else
									{
										// End:0x5D9
										if(__NFUN_132__(__NFUN_132__(__NFUN_258__(DeadDamageType, Class'BaseFX.BludgeonDamage'), __NFUN_258__(DeadDamageType, Class'BaseFX.SledgeDamage')), __NFUN_258__(DeadDamageType, Class'BaseFX.BaseballBatDamage')))
										{
											DelayedSayLine = MyPawn.myDialog.lDude_KillWithMelee;
											bWaitingToTalk = true;
											SayTime = 0.8000000;											
										}
										else
										{
											// End:0x619
											if(__NFUN_258__(DeadDamageType, Class'BaseFX.ExplodedDamage'))
											{
												DelayedSayLine = MyPawn.myDialog.lDude_KillWithProjectile;
												bWaitingToTalk = true;
												SayTime = 1.5000000;
											}
										}
									}
								}
							}
						}
					}
				}
			}
			// End:0x642
			if(__NFUN_132__(__NFUN_177__(SayTime, float(0)), bWaitingToTalk))
			{
				__NFUN_280__(SayTime, false);
				bStillTalking = true;
			}
		}
	}
	return;
}
