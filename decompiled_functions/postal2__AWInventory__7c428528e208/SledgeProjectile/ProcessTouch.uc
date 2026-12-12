Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.SledgeProjectile.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x10
	if(__NFUN_119__(DoorMover(Other), none))
	{
	}
	// End:0x575
	if(__NFUN_129__(RelatedToMe(Pawn(Other))))
	{
		// End:0x55
		if(__NFUN_119__(CowPawn(Other), none))
		{
			// End:0x55
			if(CowPawn(Other).CheckHammerGetsStuckProj(self))
			{
				SetupForDestroy();
				return;
			}
		}
		// End:0x96
		if(__NFUN_119__(DogPawn(Other), none))
		{
			DogPawn(Other).CheckCatchProjectile(self, PickupClass, StateChange);
			// End:0x96
			if(__NFUN_154__(int(StateChange), 1))
			{
				__NFUN_279__();
				return;
			}
		}
		// End:0x575
		if(__NFUN_154__(int(StateChange), 0))
		{
			// End:0xC6
			if(__NFUN_119__(Window(Other), none))
			{
				Other.Bump(self);				
			}
			else
			{
				// End:0x17D
				if(__NFUN_132__(__NFUN_119__(PeoplePart(Other), none), __NFUN_119__(Projectile(Other), none)))
				{
					// End:0x137
					if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
					{
						Other.TakeDamage(int(Damage), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);						
					}
					else
					{
						Other.TakeDamage(int(DamageMP), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
					}
					__NFUN_264__(WallHitSound,,,, 1.0000000);					
				}
				else
				{
					// End:0x4AD
					if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
					{
						// End:0x1CE
						if(__NFUN_114__(PersonPawn(Other), none))
						{
							BlockedHit = 0;							
						}
						else
						{
							PersonPawn(Other).CheckBlockMelee(Location, BlockedHit);
						}
						// End:0x3EE
						if(__NFUN_154__(int(BlockedHit), 0))
						{
							// End:0x25A
							if(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_119__(PawnHitMarkerMade, none)))
							{
								PawnHitMarkerMade.static.NotifyControllersStatic(Level, PawnHitMarkerMade, FPSPawn(Instigator), FPSPawn(Instigator), PawnHitMarkerMade.default.CollisionRadius, Other.Location);
							}
							Other.TakeDamage(int(Damage), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
							smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, Location);
							// End:0x2EC
							if(__NFUN_130__(__NFUN_150__(BloodTextureIndex, Class'AWInventory.SledgeWeapon'.default.BloodTextures.Length), __NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7))))
							{
								__NFUN_165__(BloodTextureIndex);
								SetupBloodSkin();
							}
							// End:0x3EB
							if(__NFUN_119__(P2MoCapPawn(Other), none))
							{
								// End:0x340
								if(__NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))
								{
									smoke1.__NFUN_264__(SledgeHitBody,, 1.0000000, false, 200.0000000, GetRandPitch());									
								}
								else
								{
									// End:0x384
									if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(7)))
									{
										smoke1.__NFUN_264__(SledgeHitBot,, 1.0000000, false, 200.0000000, GetRandPitch());										
									}
									else
									{
										// End:0x3C8
										if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(8)))
										{
											smoke1.__NFUN_264__(SledgeHitSkel,, 1.0000000, false, 200.0000000, GetRandPitch());											
										}
										else
										{
											smoke1.__NFUN_264__(SledgeHitBody,, 1.0000000, false, 200.0000000, GetRandPitch());
										}
									}
								}
							}							
						}
						else
						{
							// End:0x47B
							if(__NFUN_119__(DoorMover(Other), none))
							{
								Other.TakeDamage(int(Damage), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
								spark1 = __NFUN_278__(Class'FX.SparkHitProjectile', Owner,, Location);
								// End:0x478
								if(__NFUN_119__(spark1, none))
								{
									spark1.__NFUN_264__(WallHitSound,, 1.0000000, false, 200.0000000, GetRandPitch());
								}								
							}
							else
							{
								Velocity = __NFUN_211__(Velocity);
								HitWall(__NFUN_226__(__NFUN_216__(Other.Location, Location)), Level);
							}
						}						
					}
					else
					{
						Other.TakeDamage(int(DamageMP), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
						spark1 = __NFUN_278__(Class'FX.SparkHitProjectile', Owner,, Location);
						// End:0x527
						if(__NFUN_119__(spark1, none))
						{
							spark1.__NFUN_264__(WallHitSound,, 1.0000000, false, 200.0000000, GetRandPitch());
						}
					}
					Velocity = __NFUN_214__(__NFUN_211__(Velocity), float(2));
					__NFUN_184__(Velocity.Z, __NFUN_171__(__NFUN_195__(), float(100)));
					MakePickup();
					// End:0x56F
					if(__NFUN_129__(bMadePickup))
					{
						PerformBounce(__NFUN_226__(Velocity));						
					}
					else
					{
						SetupForDestroy();
					}
				}
			}
		}
	}
	return;
}
