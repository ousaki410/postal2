Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.SledgeAmmoInv.ProcessTraceHit'
function ProcessTraceHit()
{
	local @NULL W;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0x53
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		DamageAmount = DamageAmountMP;		
	}
	else
	{
		DamageAmount = default.DamageAmount;
	}
	// End:0xD3
	if(__NFUN_119__(PersonPawn(Other), none))
	{
		// End:0xD3
		if(__NFUN_130__(__NFUN_119__(W, none), __NFUN_119__(W.Owner, none)))
		{
			PersonPawn(Other).CheckBlockMelee(W.Owner.Location, BlockedHit);
			// End:0xD3
			if(__NFUN_154__(int(BlockedHit), 1))
			{
				Other = none;
			}
		}
	}
	// End:0x194
	if(__NFUN_130__(__NFUN_114__(Pawn(Other), none), __NFUN_114__(PeoplePart(Other), none)))
	{
		newRot = Rotator(__NFUN_211__(HitNormal));
		newRot.Roll = int(__NFUN_171__(float(65536), __NFUN_195__()));
		smoke1 = __NFUN_278__(Class'AWEffects.SmokeHitPuffSledge', Owner,, HitLocation, Rotator(HitNormal));
		// End:0x168
		if(__NFUN_176__(__NFUN_195__(), 0.3000000))
		{
			dirt1 = __NFUN_278__(Class'FX.DirtClodsMachineGun', Owner,, HitLocation, Rotator(HitNormal));
		}
		// End:0x194
		if(__NFUN_176__(__NFUN_195__(), 0.1500000))
		{
			spark1 = __NFUN_278__(Class'FX.SparkHitMachineGun', Owner,, HitLocation, Rotator(HitNormal));
		}
	}
	// End:0x520
	if(__NFUN_130__(__NFUN_119__(Other, self), __NFUN_119__(Other, Owner)))
	{
		// End:0x239
		if(__NFUN_119__(PeoplePart(Other), none))
		{
			Momentum = __NFUN_213__(MomentumHitMag, __NFUN_215__(__NFUN_211__(X), __NFUN_214__(__NFUN_252__(), float(2))));
			// End:0x207
			if(__NFUN_176__(Momentum.Z, float(0)))
			{
				Momentum.Z = __NFUN_169__(Momentum.Z);
			}
			Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, DamageTypeInflicted);			
		}
		else
		{
			// End:0x2A7
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				Momentum = __NFUN_213__(__NFUN_169__(MomentumHitMag), __NFUN_214__(Z, float(2)));
				Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, DamageTypeInflicted);
			}
		}
		// End:0x3FB
		if(__NFUN_119__(P2MoCapPawn(Other), none))
		{
			// End:0x323
			if(__NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))
			{
				Instigator.PlayOwnedSound(SledgeHitBody, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
				Instigator.__NFUN_264__(SledgeHitBody, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());				
			}
			else
			{
				// End:0x38F
				if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(7)))
				{
					Instigator.PlayOwnedSound(SledgeHitBot, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
					Instigator.__NFUN_264__(SledgeHitBot, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());					
				}
				else
				{
					// End:0x3F8
					if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(8)))
					{
						Instigator.PlayOwnedSound(SledgeHitSkel, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
						Instigator.__NFUN_264__(SledgeHitSkel, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());
					}
				}
			}			
		}
		else
		{
			// End:0x46B
			if(__NFUN_132__(__NFUN_119__(FPSPawn(Other), none), __NFUN_119__(PeoplePart(Other), none)))
			{
				Instigator.PlayOwnedSound(SledgeHitBody, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
				Instigator.__NFUN_264__(SledgeHitBody, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());				
			}
			else
			{
				// End:0x4D5
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(smoke1, none), __NFUN_119__(Level.Game, none)), FPSGameInfo(Level.Game).bIsSingleplayer))
				{
					smoke1.__NFUN_264__(SledgeHitWall, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());					
				}
				else
				{
					Instigator.PlayOwnedSound(SledgeHitWall, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
					Instigator.__NFUN_264__(SledgeHitWall, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());
				}
			}
		}
	}
	return;
}
