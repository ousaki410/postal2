// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.PL_DildoAmmoInv.ProcessTraceHit

function ProcessTraceHit()
{
	local @NULL W;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0xC2
	if(__NFUN_130__(__NFUN_114__(Pawn(Other), none), __NFUN_114__(PeoplePart(Other), none)))
	{
		newRot = Rotator(__NFUN_211__(HitNormal));
		newRot.Roll = int(__NFUN_171__(float(65536), __NFUN_195__()));
		smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee',,, HitLocation, Rotator(HitNormal));
		// End:0x9A
		if(__NFUN_176__(__NFUN_195__(), 0.3000000))
		{
			dirt1 = __NFUN_278__(Class'FX.DirtClodsMachineGun',,, HitLocation, Rotator(HitNormal));
		}
		// End:0xC2
		if(__NFUN_176__(__NFUN_195__(), 0.1500000))
		{
			spark1 = __NFUN_278__(Class'FX.SparkHitMachineGun',,, HitLocation, Rotator(HitNormal));
		}
	}
	// End:0x28B
	if(__NFUN_130__(__NFUN_119__(Other, self), __NFUN_119__(Other, Owner)))
	{
		Instigator.__NFUN_264__(BatonHit, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
		// End:0x141
		if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
		{
			usedamage = DamageAmount;			
		}
		else
		{
			usedamage = DamageAmountMP;
		}
		// End:0x1E6
		if(__NFUN_129__(P2Weapon(W).bAltFiring))
		{
			// End:0x1E3
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				Other.TakeDamage(int(usedamage), Pawn(Owner), HitLocation, __NFUN_215__(__NFUN_213__(__NFUN_169__(MomentumHitMag), Y), __NFUN_212__(__NFUN_213__(MomentumHitMag, vect(0.0000000, 0.0000000, 1.0000000)), __NFUN_174__(__NFUN_195__(), 0.2000000))), DamageTypeInflicted);
			}			
		}
		else
		{
			// End:0x28B
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				mom = __NFUN_252__();
				mom.Z = 0.0000000;
				__NFUN_182__(mom.X, 0.1000000);
				__NFUN_182__(mom.Y, 0.1000000);
				Other.TakeDamage(int(usedamage), Pawn(Owner), HitLocation, __NFUN_215__(__NFUN_213__(__NFUN_169__(MomentumHitMag), Z), __NFUN_213__(MomentumHitMag, mom)), DamageTypeInflicted);
			}
		}
	}
	return;
}
