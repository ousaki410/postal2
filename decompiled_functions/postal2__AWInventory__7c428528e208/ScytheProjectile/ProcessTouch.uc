Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.ScytheProjectile.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x4C5
	if(__NFUN_129__(RelatedToMe(Pawn(Other))))
	{
		// End:0x56
		if(__NFUN_119__(DogPawn(Other), none))
		{
			DogPawn(Other).CheckCatchProjectile(self, PickupClass, StateChange);
			// End:0x56
			if(__NFUN_154__(int(StateChange), 1))
			{
				__NFUN_279__();
				return;
			}
		}
		// End:0x4C5
		if(__NFUN_154__(int(StateChange), 0))
		{
			// End:0x86
			if(__NFUN_119__(Window(Other), none))
			{
				Other.Bump(self);				
			}
			else
			{
				// End:0x3E6
				if(__NFUN_132__(__NFUN_132__(__NFUN_119__(PeoplePart(Other), none), __NFUN_119__(Projectile(Other), none)), __NFUN_119__(Pawn(Other), none)))
				{
					// End:0x3E3
					if(__NFUN_132__(__NFUN_114__(LastPawnHit, none), __NFUN_130__(__NFUN_119__(Other, LastPawnHit), __NFUN_119__(Other.Owner, LastPawnHit))))
					{
						// End:0x332
						if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
						{
							// End:0x141
							if(__NFUN_114__(PersonPawn(Other), none))
							{
								BlockedHit = 0;								
							}
							else
							{
								PersonPawn(Other).CheckBlockMelee(Location, BlockedHit);
							}
							// End:0x300
							if(__NFUN_154__(int(BlockedHit), 0))
							{
								Other.TakeDamage(int(Damage), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
								smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, Location);
								// End:0x1FE
								if(__NFUN_130__(__NFUN_150__(BloodTextureIndex, Class'AWInventory.SledgeWeapon'.default.BloodTextures.Length), __NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7))))
								{
									__NFUN_165__(BloodTextureIndex);
									SetupBloodSkin();
								}
								// End:0x2FD
								if(__NFUN_119__(P2MoCapPawn(Other), none))
								{
									// End:0x252
									if(__NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))
									{
										smoke1.__NFUN_264__(ScytheHitBody,, 1.0000000, false, 200.0000000, GetRandPitch());										
									}
									else
									{
										// End:0x296
										if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(7)))
										{
											smoke1.__NFUN_264__(ScytheHitBot,, 1.0000000, false, 200.0000000, GetRandPitch());											
										}
										else
										{
											// End:0x2DA
											if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(8)))
											{
												smoke1.__NFUN_264__(ScytheHitSkel,, 1.0000000, false, 200.0000000, GetRandPitch());												
											}
											else
											{
												smoke1.__NFUN_264__(ScytheHitBody,, 1.0000000, false, 200.0000000, GetRandPitch());
											}
										}
									}
								}								
							}
							else
							{
								Velocity = __NFUN_211__(Velocity);
								HitWall(__NFUN_226__(__NFUN_216__(Other.Location, Location)), Level);
							}							
						}
						else
						{
							Other.TakeDamage(int(DamageMP), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
							spark1 = __NFUN_278__(Class'FX.SparkHitProjectile', Owner,, Location);
							// End:0x3AC
							if(__NFUN_119__(spark1, none))
							{
								spark1.__NFUN_264__(WallHitSound,, 1.0000000, false, 200.0000000, GetRandPitch());
							}
						}
						// End:0x3D8
						if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Other, Instigator)))
						{
							LastPawnHit = Other;
						}
						ReduceFlight(FlyTimesLeft);
					}					
				}
				else
				{
					// End:0x452
					if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
					{
						Other.TakeDamage(int(Damage), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);						
					}
					else
					{
						Other.TakeDamage(int(DamageMP), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
					}
					__NFUN_264__(WallHitSound,,,, 1.0000000);
					Velocity = __NFUN_214__(__NFUN_211__(Velocity), float(2));
					__NFUN_184__(Velocity.Z, __NFUN_171__(__NFUN_195__(), float(100)));
					MakePickup();
					__NFUN_279__();
				}
			}
		}
	}
	return;
}
