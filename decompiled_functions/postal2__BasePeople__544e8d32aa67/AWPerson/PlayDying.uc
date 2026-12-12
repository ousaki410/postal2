Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.PlayDying'
simulated event PlayDying()
{
	local Class DamageType;

	PreRagdollRotation = Rotation;
	bUsingRagdoll = AllowRagdoll(DamageType);
	bPlayedDeath = true;
	// End:0xC9
	if(bPhysicsAnimUpdate)
	{
		// End:0x3F
		if(__NFUN_129__(bUsingRagdoll))
		{
			PopUpDead();
		}
		// End:0x7D
		if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(Level.Game.bIsSingleplayer)))
		{
			TearOffNetworkConnection(DamageType);
		}
		HitDamageType = DamageType;
		TakeHitLocation = HitLoc;
		// End:0xC9
		if(__NFUN_130__(__NFUN_119__(HitDamageType, none), __NFUN_179__(HitDamageType.default.GibModifier, float(100))))
		{
			ChunkUp(__NFUN_144__(-1, Health));
		}
	}
	// End:0x108
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(KParams, none), __NFUN_132__(__NFUN_155__(int(PawnInitialState), int(19)), __NFUN_254__(StartAnimation, 'None'))), bUsingRagdoll))
	{
		GetKarmaSkeleton();
	}
	// End:0x262
	if(__NFUN_130__(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)), __NFUN_119__(KarmaParamsSkel(KParams), none)))
	{
		// End:0x15D
		if(bBottomHalfNewSpawn)
		{
			__NFUN_3970__(0);
			__NFUN_262__(false, false, false);
			__NFUN_299__(OldTopHalfRotationKarma);
			__NFUN_262__(true, false, false);
			bBottomHalfNewSpawn = false;
		}
		ShouldCrouch(false);
		ShouldDeathCrawl(false);
		StopAnimating();
		bPhysicsAnimUpdate = false;
		__NFUN_3970__(14);
		KWake();
		// End:0x1D5
		if(__NFUN_130__(__NFUN_132__(bIsDeathCrawling, bIsKnockedOut), __NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage'))))
		{
			DeathVel = vect(0.0000000, 0.0000000, 0.0000000);
			DeathImpulse = vect(0.0000000, 0.0000000, 0.0000000);			
		}
		else
		{
			// End:0x207
			if(__NFUN_176__(TearOffMomentum.Z, float(10)))
			{
				__NFUN_223__(TearOffMomentum, __NFUN_213__(float(10), __NFUN_252__()));
				TearOffMomentum.Z = 0.0000000;
			}
			DeathVel = __NFUN_213__(DeathVelMag, __NFUN_226__(TearOffMomentum));
			DeathImpulse = __NFUN_213__(Mass, TearOffMomentum);
		}
		CapKarmaMomentum(DeathImpulse, DamageType, 1.0000000, 1.0000000);
		KSetSkelVel(DeathVel);
		KAddImpulse(DeathImpulse, HitLoc);
	}
	SetTwistLook(0, 0);
	bDoTorsoTwist = false;
	TermSecondaryChannels();
	// End:0x2F2
	if(__NFUN_155__(int(Physics), int(14)))
	{
		// End:0x2B2
		if(bBottomHalfNewSpawn)
		{
			__NFUN_3970__(0);
			__NFUN_262__(false, false, false);
			__NFUN_299__(OldTopHalfRotationAnim);
			__NFUN_262__(true, false, false);
			bBottomHalfNewSpawn = false;
		}
		// End:0x2D0
		if(__NFUN_129__(bBottomWarpDeathAnim))
		{
			PlayDyingAnim(DamageType, HitLoc);			
		}
		else
		{
			PlayAnimAt(GetAnimDeathFallForward(), 1.0000000, 0.0000000, 0, 1.0000000);
		}
		StopAcc();
	}
	DyingDamageType = Class<P2Damage>(DamageType);
	AttachBloodEffectsWhenDead();
	// End:0x33F
	if(__NFUN_119__(AWHead(myHead), none))
	{
		// End:0x33F
		if(AWHead(myHead).CanDoDying())
		{
			myHead.__NFUN_113__('Dead');
		}
	}
	__NFUN_113__('Dying');
	return;
}
