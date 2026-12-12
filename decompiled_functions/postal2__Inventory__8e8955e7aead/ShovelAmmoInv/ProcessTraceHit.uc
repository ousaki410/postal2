Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ShovelAmmoInv.ProcessTraceHit'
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
	// End:0x5AB
	if(__NFUN_130__(__NFUN_119__(Other, self), __NFUN_119__(Other, Owner)))
	{
		// End:0x13B
		if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).GetClassicMelee()))
		{
			DamageAmount = OldDamageAmount;
			AltDamageTypeInflictedSever = AltDamageTypeInflicted;
		}
		// End:0x266
		if(__NFUN_129__(P2Weapon(W).bAltFiring))
		{
			// End:0x263
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				Momentum = __NFUN_214__(__NFUN_215__(Y, Z), float(2));
				// End:0x1C6
				if(__NFUN_176__(Momentum.Z, __NFUN_171__(float(2), 0.3000000)))
				{
					Momentum.Z = __NFUN_174__(__NFUN_171__(0.3000000, __NFUN_195__()), 0.3000000);
				}
				Momentum = __NFUN_213__(MomentumHitMag, Momentum);
				// End:0x234
				if(__NFUN_132__(Other.__NFUN_303__('AWZombie'), Other.__NFUN_303__('ZombieHead')))
				{
					Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, ZombieHeadDamage);					
				}
				else
				{
					Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, DamageTypeInflicted);
				}
			}			
		}
		else
		{
			// End:0x398
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				Momentum = __NFUN_215__(__NFUN_213__(MomentumHitMag, X), __NFUN_212__(__NFUN_213__(MomentumHitMag, vect(0.0000000, 0.0000000, 1.0000000)), __NFUN_195__()));
				// End:0x369
				if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_130__(__NFUN_119__(FPSPawn(Other), none), __NFUN_178__(__NFUN_172__(float(FPSPawn(Other).Health), FPSPawn(Other).HealthMax), 0.2500000)), __NFUN_178__(__NFUN_195__(), 0.5000000)), Other.__NFUN_303__('AWZombie')), Other.__NFUN_303__('ZombieHead')))
				{
					Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, AltDamageTypeInflictedSever);					
				}
				else
				{
					Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, AltDamageTypeInflicted);
				}
			}
		}
		// End:0x4F6
		if(__NFUN_119__(FPSPawn(Other), none))
		{
			// End:0x40D
			if(P2Weapon(W).bAltFiring)
			{
				Instigator.PlayOwnedSound(ShovelStab, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
				Instigator.__NFUN_264__(ShovelStab, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());				
			}
			else
			{
				// End:0x483
				if(__NFUN_132__(__NFUN_119__(AnimalPawn(Other), none), __NFUN_152__(FPSPawn(Other).Health, 0)))
				{
					Instigator.PlayOwnedSound(ShovelHitBody, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
					Instigator.__NFUN_264__(ShovelHitBody, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());
				}
			}
			// End:0x4F3
			if(__NFUN_130__(__NFUN_130__(__NFUN_114__(W.Class, Class'Inventory.ShovelWeapon'), __NFUN_119__(Pawn(Other), none)), __NFUN_132__(__NFUN_114__(P2MoCapPawn(Other), none), __NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))))
			{
				P2BloodWeapon(W).DrewBlood();
			}			
		}
		else
		{
			// End:0x560
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(smoke1, none), __NFUN_119__(Level.Game, none)), FPSGameInfo(Level.Game).bIsSingleplayer))
			{
				smoke1.__NFUN_264__(ShovelHitWall, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());				
			}
			else
			{
				Instigator.PlayOwnedSound(ShovelHitWall, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
				Instigator.__NFUN_264__(ShovelHitWall, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());
			}
		}
	}
	return;
}
