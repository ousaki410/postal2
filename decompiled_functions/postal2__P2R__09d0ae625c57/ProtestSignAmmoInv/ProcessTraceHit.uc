Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:281 Names Offset:64 Exports Count:98 Exports Offset:32794 Imports Count:166 Imports Offset:31327
GUID:6B0DB2D945E09F9F2BBD13987A2BFE8B
Generations Count:1
Performing command: 'obj decompile P2R.ProtestSignAmmoInv.ProcessTraceHit'
function ProcessTraceHit()
{
	local @NULL W;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0xCE
	if(__NFUN_130__(__NFUN_114__(Pawn(Other), none), __NFUN_114__(PeoplePart(Other), none)))
	{
		newRot = Rotator(__NFUN_211__(HitNormal));
		newRot.Roll = int(__NFUN_171__(float(65536), __NFUN_195__()));
		smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, HitLocation, Rotator(HitNormal));
		// End:0xA2
		if(__NFUN_176__(__NFUN_195__(), 0.3000000))
		{
			dirt1 = __NFUN_278__(Class'FX.DirtClodsMachineGun', Owner,, HitLocation, Rotator(HitNormal));
		}
		// End:0xCE
		if(__NFUN_176__(__NFUN_195__(), 0.1500000))
		{
			spark1 = __NFUN_278__(Class'FX.SparkHitMachineGun', Owner,, HitLocation, Rotator(HitNormal));
		}
	}
	// End:0x3B1
	if(__NFUN_130__(__NFUN_119__(Other, self), __NFUN_119__(Other, Owner)))
	{
		// End:0x1B9
		if(__NFUN_129__(P2Weapon(W).bAltFiring))
		{
			// End:0x1B6
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				Momentum = __NFUN_214__(__NFUN_215__(Y, Z), float(2));
				// End:0x175
				if(__NFUN_176__(Momentum.Z, __NFUN_171__(float(2), 0.3000000)))
				{
					Momentum.Z = __NFUN_174__(__NFUN_171__(0.3000000, __NFUN_195__()), 0.3000000);
				}
				Momentum = __NFUN_213__(MomentumHitMag, Momentum);
				Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, DamageTypeInflicted);
			}			
		}
		else
		{
			// End:0x239
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				Momentum = __NFUN_215__(__NFUN_213__(MomentumHitMag, X), __NFUN_212__(__NFUN_213__(MomentumHitMag, vect(0.0000000, 0.0000000, 1.0000000)), __NFUN_195__()));
				Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, AltDamageTypeInflicted);
			}
		}
		// End:0x2FC
		if(__NFUN_119__(FPSPawn(Other), none))
		{
			// End:0x2AE
			if(P2Weapon(W).bAltFiring)
			{
				Instigator.PlayOwnedSound(SignStab, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
				Instigator.__NFUN_264__(SignStab, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());				
			}
			else
			{
				Instigator.PlayOwnedSound(SignHitBody, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
				Instigator.__NFUN_264__(SignHitBody, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());
			}			
		}
		else
		{
			// End:0x366
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(smoke1, none), __NFUN_119__(Level.Game, none)), FPSGameInfo(Level.Game).bIsSingleplayer))
			{
				smoke1.__NFUN_264__(SignHitWall, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());				
			}
			else
			{
				Instigator.PlayOwnedSound(SignHitWall, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
				Instigator.__NFUN_264__(SignHitWall, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());
			}
		}
	}
	// End:0x421
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(W.Class, Class'P2R.ProtestSignWeapon'), __NFUN_119__(Pawn(Other), none)), __NFUN_132__(__NFUN_114__(P2MoCapPawn(Other), none), __NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))))
	{
		P2BloodWeapon(W).DrewBlood();
	}
	return;
}
