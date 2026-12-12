Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.AxeAmmoInv.ProcessTraceHit'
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
	// End:0x186
	if(Other.bStatic)
	{
		newRot = Rotator(__NFUN_211__(Vector(Rotation)));
		newRot.Roll = int(__NFUN_171__(float(65536), __NFUN_195__()));
		smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, HitLocation, Rotator(HitNormal));
		// End:0x15A
		if(__NFUN_176__(__NFUN_195__(), 0.3000000))
		{
			dirt1 = __NFUN_278__(Class'FX.DirtClodsMachineGun', Owner,, HitLocation, Rotator(HitNormal));
		}
		// End:0x186
		if(__NFUN_176__(__NFUN_195__(), 0.1500000))
		{
			spark1 = __NFUN_278__(Class'FX.SparkHitMachineGun', Owner,, HitLocation, Rotator(HitNormal));
		}
	}
	// End:0x56A
	if(__NFUN_130__(__NFUN_119__(Other, self), __NFUN_119__(Other, Owner)))
	{
		UseDamageType = DamageTypeInflicted;
		UseDamageAmount = DamageAmount;
		// End:0x1DF
		if(bCharged)
		{
			UseDamageType = AltDamageTypeInflicted;
			UseDamageAmount = MaxDamageAmount;
			bCharged = false;
		}
		// End:0x268
		if(__NFUN_119__(PeoplePart(Other), none))
		{
			Momentum = __NFUN_213__(SeverMag, __NFUN_215__(__NFUN_211__(X), __NFUN_214__(__NFUN_252__(), float(2))));
			// End:0x236
			if(__NFUN_176__(Momentum.Z, float(0)))
			{
				Momentum.Z = __NFUN_169__(Momentum.Z);
			}
			Other.TakeDamage(int(UseDamageAmount), Pawn(Owner), HitLocation, Momentum, UseDamageType);			
		}
		else
		{
			// End:0x2F1
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				Momentum = __NFUN_213__(__NFUN_169__(MomentumHitMag), __NFUN_214__(Z, float(2)));
				// End:0x2C2
				if(__NFUN_114__(FPSPawn(Other), none))
				{
					UseDamageType = DamageTypeInflicted;
				}
				Other.TakeDamage(int(UseDamageAmount), Pawn(Owner), HitLocation, Momentum, UseDamageType);
			}
		}
		// End:0x445
		if(__NFUN_119__(P2MoCapPawn(Other), none))
		{
			// End:0x36D
			if(__NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))
			{
				Instigator.PlayOwnedSound(MacheteHitBody, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
				Instigator.__NFUN_264__(MacheteHitBody, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());				
			}
			else
			{
				// End:0x3D9
				if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(7)))
				{
					Instigator.PlayOwnedSound(MacheteHitBot, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
					Instigator.__NFUN_264__(MacheteHitBot, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());					
				}
				else
				{
					// End:0x442
					if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(8)))
					{
						Instigator.PlayOwnedSound(MacheteHitSkel, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
						Instigator.__NFUN_264__(MacheteHitSkel, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());
					}
				}
			}			
		}
		else
		{
			// End:0x4B5
			if(__NFUN_132__(__NFUN_119__(FPSPawn(Other), none), __NFUN_119__(PeoplePart(Other), none)))
			{
				Instigator.PlayOwnedSound(MacheteHitBody, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
				Instigator.__NFUN_264__(MacheteHitBody, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());				
			}
			else
			{
				// End:0x51F
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(smoke1, none), __NFUN_119__(Level.Game, none)), FPSGameInfo(Level.Game).bIsSingleplayer))
				{
					smoke1.__NFUN_264__(machetehitwall, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());					
				}
				else
				{
					Instigator.PlayOwnedSound(machetehitwall, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
					Instigator.__NFUN_264__(machetehitwall, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());
				}
			}
		}
	}
	return;
}
