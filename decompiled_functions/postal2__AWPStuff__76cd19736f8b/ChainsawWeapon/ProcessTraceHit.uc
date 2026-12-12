Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ChainsawWeapon.ProcessTraceHit'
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
	// End:0x1A9
	if(__NFUN_130__(__NFUN_114__(Pawn(Other), none), __NFUN_114__(PeoplePart(Other), none)))
	{
		newRot = Rotator(__NFUN_211__(HitNormal));
		newRot.Roll = int(__NFUN_171__(float(65536), __NFUN_195__()));
		smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, HitLocation, Rotator(HitNormal));
		// End:0x151
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(DoorMover(Other), none), __NFUN_181__(DoorMover(Other).Health, float(0))), __NFUN_129__(bAltFiring)))
		{
			// End:0x14E
			if(__NFUN_132__(__NFUN_176__(__NFUN_195__(), 0.1500000), __NFUN_180__(DoorMover(Other).Health, DoorMover(Other).default.Health)))
			{
				Chunks = __NFUN_278__(Class'BaseFX.WoodChunksDoor', self,, HitLocation, Rotation);
			}			
		}
		else
		{
			// End:0x17D
			if(__NFUN_176__(__NFUN_195__(), 0.3000000))
			{
				dirt1 = __NFUN_278__(Class'FX.DirtClodsMachineGun', Owner,, HitLocation, Rotator(HitNormal));
			}
			// End:0x1A9
			if(__NFUN_176__(__NFUN_195__(), 0.6500000))
			{
				spark1 = __NFUN_278__(Class'FX.SparkHitMachineGun', Owner,, HitLocation, Rotator(HitNormal));
			}
		}
	}
	// End:0x3E3
	if(__NFUN_130__(__NFUN_119__(Other, self), __NFUN_119__(Other, Owner)))
	{
		// End:0x24E
		if(__NFUN_119__(PeoplePart(Other), none))
		{
			Momentum = __NFUN_213__(SeverMag, __NFUN_215__(__NFUN_211__(X), __NFUN_214__(__NFUN_252__(), float(2))));
			// End:0x21C
			if(__NFUN_176__(Momentum.Z, float(0)))
			{
				Momentum.Z = __NFUN_169__(Momentum.Z);
			}
			Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, DamageTypeInflicted);			
		}
		else
		{
			// End:0x2FD
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				Momentum = __NFUN_213__(__NFUN_169__(MomentumHitMag), __NFUN_214__(Z, float(2)));
				// End:0x2CE
				if(bAltFiring)
				{
					Other.TakeDamage(int(__NFUN_171__(DamageAmount, float(5))), Pawn(Owner), HitLocation, Momentum, DamageTypeInflicted);					
				}
				else
				{
					Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, BodyDamage);
				}
			}
		}
		// End:0x352
		if(__NFUN_132__(__NFUN_119__(FPSPawn(Other), none), __NFUN_119__(PeoplePart(Other), none)))
		{
			Other.PlayOwnedSound(BodySound[__NFUN_167__(BodySound.Length)], 0, 1.0000000,, TransientSoundRadius, GetRandPitch());			
		}
		else
		{
			// End:0x3BC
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
	return;
}
