Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteProjectile.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x50D
	if(__NFUN_129__(bDeleteMe))
	{
		// End:0x2E
		if(__NFUN_130__(CanTouchThrower(), __NFUN_114__(Other, Instigator)))
		{
			TouchThrower();			
		}
		else
		{
			// End:0x50D
			if(__NFUN_129__(RelatedToMe(Pawn(Other))))
			{
				// End:0x101
				if(__NFUN_119__(DogPawn(Other), none))
				{
					DogPawn(Other).CheckCatchProjectile(self, PickupClass, StateChange);
					// End:0x101
					if(__NFUN_154__(int(StateChange), 1))
					{
						// End:0xFC
						if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Instigator, none), __NFUN_119__(P2Player(Instigator.Controller), none)), __NFUN_119__(MacheteWeapon(Instigator.Weapon), none)), Instigator.Weapon.__NFUN_281__('WaitingOnBlade')))
						{
							P2Player(Instigator.Controller).NextWeapon();
						}
						__NFUN_279__();
						return;
					}
				}
				// End:0x50D
				if(__NFUN_154__(int(StateChange), 0))
				{
					// End:0x131
					if(__NFUN_119__(Window(Other), none))
					{
						Other.Bump(self);						
					}
					else
					{
						// End:0x43D
						if(__NFUN_130__(__NFUN_132__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(PeoplePart(Other), none)), bBounce))
						{
							// End:0x40E
							if(__NFUN_132__(__NFUN_114__(LastPawnHit, none), __NFUN_130__(__NFUN_119__(Other, LastPawnHit), __NFUN_119__(Other.Owner, LastPawnHit))))
							{
								// End:0x394
								if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
								{
									// End:0x1E5
									if(__NFUN_114__(PersonPawn(Other), none))
									{
										BlockedHit = 0;										
									}
									else
									{
										PersonPawn(Other).CheckBlockMelee(Location, BlockedHit);
									}
									// End:0x36F
									if(__NFUN_154__(int(BlockedHit), 0))
									{
										Other.TakeDamage(int(Damage), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
										smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, Location);
										SetupBloodSkin();
										// End:0x36C
										if(__NFUN_119__(smoke1, none))
										{
											// End:0x36C
											if(__NFUN_119__(P2MoCapPawn(Other), none))
											{
												// End:0x2C1
												if(__NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))
												{
													smoke1.__NFUN_264__(MacheteHitBody,, 1.0000000, false, 200.0000000, GetRandPitch());													
												}
												else
												{
													// End:0x305
													if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(7)))
													{
														smoke1.__NFUN_264__(MacheteHitBot,, 1.0000000, false, 200.0000000, GetRandPitch());														
													}
													else
													{
														// End:0x349
														if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(8)))
														{
															smoke1.__NFUN_264__(MacheteHitSkel,, 1.0000000, false, 200.0000000, GetRandPitch());															
														}
														else
														{
															smoke1.__NFUN_264__(MacheteHitBody,, 1.0000000, false, 200.0000000, GetRandPitch());
														}
													}
												}
											}
										}										
									}
									else
									{
										HitWall(__NFUN_226__(__NFUN_216__(Other.Location, Location)), Level);
									}									
								}
								else
								{
									Other.TakeDamage(int(DamageMP), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
									spark1 = __NFUN_278__(Class'FX.SparkHitProjectile', Owner,, Location);
									// End:0x40E
									if(__NFUN_119__(spark1, none))
									{
										spark1.__NFUN_264__(WallHitSound,, 1.0000000, false, 200.0000000, GetRandPitch());
									}
								}
							}
							// End:0x43A
							if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Other, Instigator)))
							{
								LastPawnHit = Other;
							}							
						}
						else
						{
							__NFUN_264__(WallHitSound,,,, 1.0000000);
							PerformBounce(__NFUN_216__(Location, HitLocation));
							// End:0x507
							if(bBounce)
							{
								// End:0x4D4
								if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
								{
									Other.TakeDamage(int(Damage), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);									
								}
								else
								{
									Other.TakeDamage(int(DamageMP), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
								}
							}
							StartReturn();
						}
					}
				}
			}
		}
	}
	return;
}
