Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.WeedWeapon.ProcessTraceHit'
function ProcessTraceHit()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0x58
	if(__NFUN_119__(P2MoCapPawn(Other), none))
	{
		P2MoCapPawn(Other).CheckBlockMelee(Owner.Location, BlockedHit);
		// End:0x58
		if(__NFUN_154__(int(BlockedHit), 1))
		{
			Other = none;
		}
	}
	// End:0x78
	if(__NFUN_114__(Other.StaticMesh, WeedMesh))
	{
		bHitWeed = true;
	}
	// End:0x165
	if(__NFUN_130__(__NFUN_114__(Pawn(Other), none), __NFUN_114__(PeoplePart(Other), none)))
	{
		newRot = Rotator(__NFUN_211__(HitNormal));
		newRot.Roll = int(__NFUN_171__(float(65536), __NFUN_195__()));
		smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, HitLocation, Rotator(HitNormal));
		// End:0x10D
		if(bHitWeed)
		{
			WEED1 = __NFUN_278__(WeedHitEmitter, Owner,, HitLocation, Rotator(HitNormal));			
		}
		else
		{
			// End:0x139
			if(__NFUN_176__(__NFUN_195__(), 0.3000000))
			{
				dirt1 = __NFUN_278__(Class'FX.DirtClodsMachineGun', Owner,, HitLocation, Rotator(HitNormal));
			}
			// End:0x165
			if(__NFUN_176__(__NFUN_195__(), 0.1500000))
			{
				spark1 = __NFUN_278__(Class'FX.SparkHitMachineGun', Owner,, HitLocation, Rotator(HitNormal));
			}
		}
	}
	// End:0x426
	if(__NFUN_130__(__NFUN_119__(Other, self), __NFUN_119__(Other, Owner)))
	{
		// End:0x20A
		if(__NFUN_119__(PeoplePart(Other), none))
		{
			Momentum = __NFUN_213__(SeverMag, __NFUN_215__(__NFUN_211__(X), __NFUN_214__(__NFUN_252__(), float(2))));
			// End:0x1D8
			if(__NFUN_176__(Momentum.Z, float(0)))
			{
				Momentum.Z = __NFUN_169__(Momentum.Z);
			}
			Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, DamageTypeInflicted);			
		}
		else
		{
			// End:0x2B9
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				Momentum = __NFUN_213__(__NFUN_169__(MomentumHitMag), __NFUN_214__(Z, float(2)));
				// End:0x28A
				if(bAltFiring)
				{
					Other.TakeDamage(int(__NFUN_171__(DamageAmount, float(15))), Pawn(Owner), HitLocation, Momentum, BodyDamage);					
				}
				else
				{
					Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, BodyDamage);
				}
			}
		}
		// End:0x30E
		if(__NFUN_132__(__NFUN_119__(FPSPawn(Other), none), __NFUN_119__(PeoplePart(Other), none)))
		{
			Instigator.PlayOwnedSound(BodySound[__NFUN_167__(BodySound.Length)], 0, 1.0000000,, TransientSoundRadius, GetRandPitch());			
		}
		else
		{
			// End:0x395
			if(bHitWeed)
			{
				// End:0x36B
				if(__NFUN_130__(__NFUN_119__(WEED1, none), FPSGameInfo(Level.Game).bIsSingleplayer))
				{
					WEED1.__NFUN_264__(WeedHitSound, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());					
				}
				else
				{
					Instigator.PlayOwnedSound(WeedHitSound, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
				}				
			}
			else
			{
				// End:0x3FF
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(smoke1, none), __NFUN_119__(Level.Game, none)), FPSGameInfo(Level.Game).bIsSingleplayer))
				{
					smoke1.__NFUN_264__(HitWallSound, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());					
				}
				else
				{
					Instigator.PlayOwnedSound(HitWallSound, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
				}
			}
		}
	}
	return;
}
