Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidTrailStarter.Tick'
function Tick()
{
	local float DeltaTime;

	// End:0x25
	if(__NFUN_132__(__NFUN_114__(FFlowTrail, none), FFlowTrail.bDeleteMe))
	{
		SpawnStreak();
	}
	Stopped = 1;
	checkvel = __NFUN_212__(DampenVelocity, DeltaTime);
	ApplyDampenClamp(Velocity.X, checkvel.X, MaxVelocity.X, vect(10.0000000, 10.0000000, 10.0000000).X, Stopped);
	ApplyDampenClamp(Velocity.Y, checkvel.Y, MaxVelocity.Y, vect(10.0000000, 10.0000000, 10.0000000).Y, Stopped);
	ApplyDampenClamp(Velocity.Z, checkvel.Z, MaxVelocity.Z, vect(10.0000000, 10.0000000, 10.0000000).Z, Stopped);
	NextPos = __NFUN_216__(Location, __NFUN_213__(float(200), OldHitNormal));
	PrevPos = __NFUN_215__(Location, __NFUN_213__(UseColRadius, OldHitNormal));
	HitActor = __NFUN_277__(HitPos, HitNormal, NextPos, PrevPos, false);
	__NFUN_223__(Velocity, __NFUN_212__(Acc, DeltaTime));
	// End:0x4A5
	if(__NFUN_119__(HitActor, none))
	{
		NextPos = __NFUN_215__(Location, __NFUN_213__(CollisionRadius, __NFUN_226__(Velocity)));
		PrevPos = Location;
		bForwardHit = __NFUN_119__(__NFUN_277__(ForwardPos, ForwardNormal, NextPos, PrevPos, false), none);
		// End:0x1C3
		if(__NFUN_129__(HitActor.bStatic))
		{
			bDestroyStarter = true;			
		}
		else
		{
			// End:0x1F4
			if(__NFUN_130__(__NFUN_176__(__NFUN_225__(Velocity), float(10)), __NFUN_179__(HitNormal.Z, 0.9500000)))
			{
				bDestroyStarter = true;				
			}
			else
			{
				// End:0x234
				if(__NFUN_132__(__NFUN_179__(HitNormal.Z, 1.0000000), __NFUN_130__(bForwardHit, __NFUN_179__(ForwardNormal.Z, 1.0000000))))
				{
					SpawnPuddle();
					return;					
				}
				else
				{
					// End:0x2AE
					if(__NFUN_130__(__NFUN_130__(__NFUN_119__(SpawnedFluid, none), __NFUN_119__(SuperSpriteEmitter(SpawnedFluid.Emitters[0]), none)), __NFUN_154__(SuperSpriteEmitter(SpawnedFluid.Emitters[0]).ActiveParticles, SuperSpriteEmitter(SpawnedFluid.Emitters[0]).MaxParticles)))
					{
						FitToSlope(HitNormal, true);						
					}
					else
					{
						PrevPos = Location;
						NextPos = __NFUN_215__(HitPos, __NFUN_213__(float(5), HitNormal));
						dotcheck = __NFUN_225__(__NFUN_216__(NextPos, PrevPos));
						// End:0x388
						if(__NFUN_177__(dotcheck, float(100)))
						{
							PrevPos = Location;
							NextPos = Location;
							__NFUN_185__(NextPos.Z, float(60));
							// End:0x37D
							if(__NFUN_119__(__NFUN_277__(HitPos, HitNormal, NextPos, PrevPos, false), none))
							{
								OldLocation = Location;
								__NFUN_267__(__NFUN_215__(HitPos, __NFUN_213__(float(5), HitNormal)));
								// End:0x374
								if(__NFUN_176__(HitNormal.Z, 1.0000000))
								{
									SpawnStreak();									
								}
								else
								{
									SpawnPuddle();
								}								
							}
							else
							{
								bDestroyStarter = true;
							}							
						}
						else
						{
							OldLocation = Location;
							__NFUN_267__(__NFUN_215__(HitPos, __NFUN_213__(float(5), HitNormal)));
							dotcheck = __NFUN_219__(HitNormal, OldHitNormal);
							// End:0x40B
							if(__NFUN_119__(SpawnedFluid, none))
							{
								Dist = __NFUN_225__(__NFUN_216__(FFlowTrail.LastEndPoint, Location));
								dotmax = __NFUN_174__(__NFUN_172__(__NFUN_171__(3.0000000, Dist), float(__NFUN_144__(4, 1200))), 0.7000000);								
							}
							else
							{
								dotmax = 0.9000000;
							}
							// End:0x434
							if(__NFUN_176__(dotcheck, dotmax))
							{
								FitToSlope(HitNormal, true);								
							}
							else
							{
								// End:0x486
								if(__NFUN_154__(Stopped, 0))
								{
									dotcheck = __NFUN_219__(OldVel, __NFUN_226__(Velocity));
									// End:0x478
									if(__NFUN_176__(dotcheck, 0.8000000))
									{
										OldVel = __NFUN_226__(Velocity);
										SpawnStreak();										
									}
									else
									{
										JumpAroundOnSurface(HitNormal);
									}									
								}
								else
								{
									// End:0x4A2
									if(__NFUN_179__(HitNormal.Z, 0.9500000))
									{
										bDestroyStarter = true;
									}
								}
							}
						}
					}
				}
			}
		}		
	}
	else
	{
		bMakeFeeder = true;
	}
	// End:0x65F
	if(bMakeFeeder)
	{
		UseLoc = __NFUN_215__(OldLocation, __NFUN_213__(float(5), __NFUN_226__(Velocity)));
		PrevPos = UseLoc;
		NextPos = UseLoc;
		__NFUN_185__(NextPos.Z, float(5000));
		// End:0x536
		if(__NFUN_119__(__NFUN_277__(HitPos, HitNormal, NextPos, PrevPos, false), none))
		{
			ZDist = __NFUN_175__(PrevPos.Z, HitPos.Z);			
		}
		else
		{
			ZDist = 5000.0000000;
		}
		// End:0x624
		if(__NFUN_130__(__NFUN_130__(__NFUN_177__(ZDist, float(60)), __NFUN_114__(FDripFeeder, none)), __NFUN_119__(FFlowTrail, none)))
		{
			FDripFeeder = __NFUN_278__(DripFeederClass,,, UseLoc);
			FDripFeeder.SetFluidType(MyType);
			FFlowTrail.Next = FDripFeeder;
			FDripFeeder.Prev = FFlowTrail;
			FDripFeeder.InitFlow();
			checkvel = __NFUN_226__(Velocity);
			FDripFeeder.SetDir(FDripFeeder.Location, checkvel, __NFUN_172__(__NFUN_225__(Velocity), float(8)));
			FDripFeeder.SetQuantityBasedOnFloor(ZDist);
			bDestroyStarter = true;			
		}
		else
		{
			// End:0x65F
			if(__NFUN_132__(__NFUN_179__(HitNormal.Z, 1.0000000), __NFUN_130__(bForwardHit, __NFUN_179__(ForwardNormal.Z, 1.0000000))))
			{
				SpawnPuddle();
			}
		}
	}
	// End:0x673
	if(bDestroyStarter)
	{
		SeverLinks();
		__NFUN_279__();
		return;
	}
	// End:0x6A6
	if(__NFUN_119__(Prev, none))
	{
		FFlowTrail.UpdateLineEnd(Location);
		FFlowTrail.CheckToSpawnParticles(Location);
	}
	super(Actor).Tick(DeltaTime);
	return;
}
