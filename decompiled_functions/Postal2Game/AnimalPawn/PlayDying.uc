Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalPawn.PlayDying'
simulated event PlayDying()
{
	local Class DamageType;

	bPlayedDeath = true;
	// End:0x6D
	if(bPhysicsAnimUpdate)
	{
		bTearOff = true;
		bReplicateMovement = false;
		HitDamageType = DamageType;
		TakeHitLocation = HitLoc;
		// End:0x6D
		if(__NFUN_130__(__NFUN_119__(HitDamageType, none), __NFUN_179__(HitDamageType.default.GibModifier, float(100))))
		{
			ChunkUp(__NFUN_144__(-1, Health));
		}
	}
	__NFUN_223__(Velocity, TearOffMomentum);
	__NFUN_3970__(2);
	// End:0x12C
	if(__NFUN_155__(int(Physics), int(14)))
	{
		ChangeAnimation();
		AnimBlendToAlpha(12, 0.0000000, 0.0000000);
		AnimBlendToAlpha(1, 0.0000000, 0.0000000);
		AnimBlendToAlpha(2, 0.0000000, 0.0000000);
		// End:0xD9
		if(bReplicateAnimations)
		{
			SimAnimChannel = 0;
		}
		// End:0x119
		if(__NFUN_154__(int(PawnInitialState), int(19)))
		{
			// End:0x108
			if(__NFUN_255__(StartAnimation, 'None'))
			{
				__NFUN_259__(StartAnimation, 10000.0000000);				
			}
			else
			{
				__NFUN_259__(GetAnimDeath(), 10000.0000000);
			}			
		}
		else
		{
			PlayDyingAnim(DamageType, HitLoc);
		}		
	}
	else
	{
		StopAnimating();
	}
	AttachBloodEffectsWhenDead();
	bPlayedDeath = true;
	__NFUN_113__('Dying');
	return;
}
