Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidFeeder.FeederTrace'
function FeederTrace()
{
	local @NULL StartPos;

	keepdist = 600.0000000;
	HitActor = __NFUN_277__(HitLocation, HitNormal, EndPos, StartPos, bCanHitActors);
	// End:0x2F5
	if(__NFUN_119__(HitActor, none))
	{
		// End:0x1C8
		if(__NFUN_114__(FPuddle, none))
		{
			// End:0x14A
			foreach __NFUN_309__(Class'Engine.Actor', CheckA, PuddleLocation, HitNormal, EndPos, StartPos)
			{
				HitPuddle = FluidPuddle(CheckA);
				// End:0xE4
				if(__NFUN_119__(HitPuddle, none))
				{
					// End:0xE1
					if(__NFUN_154__(int(HitPuddle.MyType), int(MyType)))
					{
						Dist = __NFUN_225__(__NFUN_216__(HitPuddle.Location, PuddleLocation));
						// End:0xE1
						if(__NFUN_177__(keepdist, Dist))
						{
							keepdist = Dist;
							KeepPuddle = HitPuddle;
						}
					}
					// End:0x149
					continue;
				}
				feederreturn = FeederHitActor(CheckA, PuddleLocation, HitNormal, StartPos, EndPos, DeltaTime);
				// End:0x133
				if(__NFUN_154__(feederreturn, 2))
				{
					HitActor = CheckA;
					bGoodFeederReturn = true;
					// End:0x14A
					break;
					// End:0x149
					continue;
				}
				// End:0x149
				if(__NFUN_154__(feederreturn, 1))
				{
					FeederCheck = CheckA;
				}				
			}			
			// End:0x1A5
			if(__NFUN_119__(KeepPuddle, none))
			{
				// End:0x1A5
				if(__NFUN_178__(keepdist, __NFUN_174__(KeepPuddle.UseColRadius, float(30))))
				{
					HitLocation = PuddleLocation;
					FPuddle = KeepPuddle;
					FPuddle.CheckToDissolve();
					SeverTrail(0.0000000, false);
				}
			}
			// End:0x1C8
			if(__NFUN_130__(__NFUN_129__(bGoodFeederReturn), __NFUN_119__(FeederCheck, none)))
			{
				HitActor = FeederCheck;
			}
		}
		// End:0x207
		if(__NFUN_119__(FSplash, none))
		{
			FSplash.TurnOnSplash();
			FSplash.__NFUN_267__(HitLocation);
			FSplash.FitToNormal(HitNormal);
		}
		p2p = FPSPawn(HitActor);
		// End:0x246
		if(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_119__(HitActor, MyOwner)))
		{
			HittingPawn(p2p, HitLocation);			
		}
		else
		{
			// End:0x2C3
			if(HitActor.bStatic)
			{
				// End:0x2C0
				if(bFlowing)
				{
					// End:0x2C0
					if(__NFUN_129__(VectorsInFuzz(HitLocation, StartPos, 0.1000000)))
					{
						LastHitPos = HitLocation;
						LastHitNormal = HitNormal;
						ArcIndexHit = Index;
						CheckForFluidHit(StartPos, EndPos, Vel, HitLocation, HitNormal, DeltaTime);
					}
				}				
			}
			else
			{
				HitActor.TakeDamage(0, Pawn(MyOwner), HitLocation, __NFUN_213__(MomentumTransfer, Vel), MyDamageType);
			}
		}
		return true;
	}
	return false;
	return;
}
