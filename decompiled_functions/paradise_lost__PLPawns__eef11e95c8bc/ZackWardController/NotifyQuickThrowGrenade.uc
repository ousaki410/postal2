Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ZackWardController.NotifyQuickThrowGrenade'
function NotifyQuickThrowGrenade()
{
	local bool bThrowMolotov;

	// End:0x30
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Player, none), __NFUN_114__(ZackWard, none)), __NFUN_114__(ZackWard.GrenadeBolton, none)))
	{
		return;
	}
	SpawnLoc = ZackWard.GrenadeBolton.Location;
	SpawnRot = ZackWard.GrenadeBolton.Rotation;
	bThrowMolotov = ShouldUseMolotov();
	bHasLineOfSight = HasLineOfSightToPlayer();
	// End:0x19D
	if(__NFUN_130__(bThrowMolotov, __NFUN_119__(MolotovClass, none)))
	{
		Grenade = __NFUN_278__(MolotovClass,,, SpawnLoc, SpawnRot);
		GrenadeSpeed = MolotovThrowSpeed;
		// End:0x11C
		if(bHasLineOfSight)
		{
			GrenadeTrajectory = Class'Postal2Extras.P2EMath'.static.GetProjectileTrajectory(SpawnLoc, Player.Location, MolotovThrowSpeed, Player.Velocity, GrenadeThrowSpread, MolotovGravity, bLeadTarget, bMolotovsUseHigherArcsInLineOfSight);			
		}
		else
		{
			CoverFlushLocation = GetCoverFlushLocation(SpawnLoc);
			// End:0x18B
			if(__NFUN_218__(CoverFlushLocation, vect(0.0000000, 0.0000000, 0.0000000)))
			{
				GrenadeTrajectory = Class'Postal2Extras.P2EMath'.static.GetProjectileTrajectory(SpawnLoc, CoverFlushLocation, MolotovThrowSpeed, vect(0.0000000, 0.0000000, 0.0000000), GrenadeThrowSpread, MolotovGravity, bLeadTarget, bMolotovsUseHigherArcsForCoverFlush);
			}
		}
		ZackWard.PlayMolotovThrowSound();		
	}
	else
	{
		// End:0x2A8
		if(__NFUN_119__(GrenadeClass, none))
		{
			Grenade = __NFUN_278__(GrenadeClass,,, SpawnLoc, SpawnRot);
			GrenadeSpeed = GrenadeThrowSpeed;
			// End:0x22A
			if(bHasLineOfSight)
			{
				GrenadeTrajectory = Class'Postal2Extras.P2EMath'.static.GetProjectileTrajectory(SpawnLoc, Player.Location, GrenadeThrowSpeed, Player.Velocity, GrenadeThrowSpread, GrenadeGravity, bLeadTarget, bGrenadesUseHigherArcsInLineOfSight);				
			}
			else
			{
				CoverFlushLocation = GetCoverFlushLocation(SpawnLoc);
				// End:0x299
				if(__NFUN_218__(CoverFlushLocation, vect(0.0000000, 0.0000000, 0.0000000)))
				{
					GrenadeTrajectory = Class'Postal2Extras.P2EMath'.static.GetProjectileTrajectory(SpawnLoc, CoverFlushLocation, GrenadeThrowSpeed, vect(0.0000000, 0.0000000, 0.0000000), GrenadeThrowSpread, GrenadeGravity, bLeadTarget, bGrenadesUseHigherArcsForCoverFlush);
				}
			}
			ZackWard.PlayGrenadeThrowSound();
		}
	}
	// End:0x2F5
	if(__NFUN_142__(GrenadeTrajectory, rot(0, 0, 0)))
	{
		GrenadeTrajectory = Rotator(__NFUN_216__(Player.Location, Pawn.Location));
		GrenadeTrajectory.Pitch = 8192;
	}
	// End:0x3EA
	if(__NFUN_119__(Grenade, none))
	{
		Grenade.Instigator = ZackWard;
		Grenade.__NFUN_3970__(6);
		Grenade.bBounce = true;
		Grenade.MakeSmokeTrail();
		Grenade.RandSpin(Grenade.StartSpinMag);
		// End:0x387
		if(bDropGrenade)
		{
			Grenade.Velocity = vect(0.0000000, 0.0000000, 0.0000000);			
		}
		else
		{
			Grenade.Velocity = __NFUN_212__(Vector(GrenadeTrajectory), GrenadeSpeed);
		}
		// End:0x3CD
		if(bThrowMolotov)
		{
			Grenade.Acceleration.Z = __NFUN_169__(__NFUN_186__(MolotovGravity));			
		}
		else
		{
			Grenade.Acceleration.Z = __NFUN_169__(__NFUN_186__(GrenadeGravity));
		}
	}
	bPreppingGrenade = false;
	bDropGrenade = false;
	return;
}
