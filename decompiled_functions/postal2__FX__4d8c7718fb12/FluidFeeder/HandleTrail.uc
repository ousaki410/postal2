Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidFeeder.HandleTrail'
function HandleTrail()
{
	local @NULL GroundHit;

	// End:0x0D
	if(__NFUN_119__(FPuddle, none))
	{
		return;
	}
	// End:0x173
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(FTrail, none), FTrail.bDeleteMe), FTrail.bPendingDelete))
	{
		// End:0x170
		if(__NFUN_119__(TrailClass, none))
		{
			FTrail = __NFUN_278__(TrailClass, MyOwner,, GroundHit);
			// End:0x170
			if(__NFUN_119__(FTrail, none))
			{
				FTrail.Prev = self;
				// End:0xB0
				if(__NFUN_130__(__NFUN_119__(Next, none), __NFUN_114__(Next.Prev, self)))
				{
					Next.Prev = none;
				}
				Next = FTrail;
				FTrail.FitToNormal(HitNormal);
				FTrail.SetProjectionNormal(HitNormal);
				// End:0x110
				if(__NFUN_119__(Instigator, none))
				{
					vdist1 = __NFUN_172__(__NFUN_225__(Instigator.Velocity), float(600));					
				}
				else
				{
					vdist1 = 1.0000000;
				}
				FTrail.CalcParticleNeed(vdist1);
				FTrail.SetFluidType(MyType);
				FTrail.StartLineDirection = __NFUN_226__(__NFUN_216__(Location, LastHitPos));
				FTrail.Feeder = self;
			}
		}		
	}
	else
	{
		DistToNewPoint = __NFUN_225__(__NFUN_216__(GroundHit, FTrail.LastEndPoint));
		// End:0x1A9
		if(__NFUN_177__(DistToNewPoint, float(200)))
		{
			bSeverStream = true;			
		}
		else
		{
			// End:0x1C9
			if(__NFUN_152__(FTrail.ParticlesInactive(), 0))
			{
				bExtendStream = true;				
			}
			else
			{
				// End:0x369
				if(__NFUN_151__(FTrail.Emitters.Length, 0))
				{
					dotcheck = __NFUN_219__(SuperSpriteEmitter(FTrail.Emitters[0]).ProjectionNormal, HitNormal);
					vdist1 = __NFUN_225__(__NFUN_216__(FTrail.LastEndPoint, FTrail.Location));
					dotmax = __NFUN_174__(__NFUN_172__(__NFUN_171__(3.0000000, vdist1), float(__NFUN_144__(4, 1600))), 0.7500000);
					// End:0x26F
					if(__NFUN_176__(dotcheck, dotmax))
					{
						bExtendStream = true;						
					}
					else
					{
						v1 = FTrail.StartLineDirection;
						v2 = __NFUN_216__(GroundHit, FTrail.Location);
						vdist2 = __NFUN_225__(v2);
						v2 = __NFUN_226__(v2);
						dotcheck = __NFUN_219__(v2, v1);
						// End:0x332
						if(__NFUN_177__(dotcheck, 0.9700000))
						{
							// End:0x32F
							if(__NFUN_177__(vdist2, vdist1))
							{
								// End:0x327
								if(__NFUN_176__(vdist2, __NFUN_175__(FTrail.default.CollisionRadius, FTrail.default.UseColRadius)))
								{
									FTrail.UpdateLineEnd(GroundHit);									
								}
								else
								{
									bExtendStream = true;
								}
							}							
						}
						else
						{
							// End:0x361
							if(__NFUN_176__(vdist2, FTrail.default.UseColRadius))
							{
								FTrail.UpdateLineEnd(GroundHit);								
							}
							else
							{
								bExtendStream = true;
							}
						}
					}
				}
			}
		}
		// End:0x382
		if(bExtendStream)
		{
			ExtendTheStream(GroundHit, HitNormal);
		}
		// End:0x397
		if(bSeverStream)
		{
			SeverTrail(0.0000000, false);
		}
	}
	return;
}
