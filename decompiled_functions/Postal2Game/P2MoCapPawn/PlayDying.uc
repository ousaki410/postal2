Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.PlayDying'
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
	__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " PlayDying, use ragdoll "), string(bUsingRagdoll)));
	// End:0x133
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(KParams, none), __NFUN_132__(__NFUN_155__(int(PawnInitialState), int(19)), __NFUN_254__(StartAnimation, 'None'))), bUsingRagdoll))
	{
		GetKarmaSkeleton();
	}
	// End:0x231
	if(__NFUN_130__(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)), __NFUN_119__(KarmaParamsSkel(KParams), none)))
	{
		ShouldCrouch(false);
		ShouldDeathCrawl(false);
		StopAnimating();
		bPhysicsAnimUpdate = false;
		__NFUN_3970__(14);
		KWake();
		// End:0x1D6
		if(__NFUN_130__(__NFUN_132__(bIsDeathCrawling, bIsKnockedOut), __NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage'))))
		{
			DeathVel = vect(0.0000000, 0.0000000, 0.0000000);
			DeathImpulse = vect(0.0000000, 0.0000000, 0.0000000);			
		}
		else
		{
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
	// End:0x26D
	if(__NFUN_155__(int(Physics), int(14)))
	{
		PlayDyingAnim(DamageType, HitLoc);
		StopAcc();
	}
	DyingDamageType = Class<P2Damage>(DamageType);
	AttachBloodEffectsWhenDead();
	// End:0x2B0
	if(__NFUN_119__(myHead, none))
	{
		// End:0x2B0
		if(myHead.SetupAfterDetach())
		{
			myHead.__NFUN_113__('Dead');
		}
	}
	__NFUN_113__('Dying');
	return;
}
