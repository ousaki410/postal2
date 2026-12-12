Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.FootAmmoInv.ProcessTraceHit'
function ProcessTraceHit()
{
	local @NULL W;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0x31
	if(__NFUN_132__(__NFUN_119__(Emitter(Other), none), __NFUN_119__(Keypoint(Other), none)))
	{
		return;
	}
	// End:0xD9
	if(__NFUN_130__(__NFUN_130__(Other.__NFUN_303__('Head'), __NFUN_119__(Pawn(Owner), none)), __NFUN_119__(PlayerController(Pawn(Owner).Controller), none)))
	{
		// End:0xD9
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			PlayerController(Pawn(Owner).Controller).GetEntryLevel().EvaluateAchievement(PlayerController(Pawn(Owner).Controller), 'KickSeveredHead');
		}
	}
	// End:0x17D
	if(__NFUN_114__(Pawn(Other), none))
	{
		newRot = Rotator(__NFUN_211__(HitNormal));
		newRot.Roll = int(__NFUN_171__(float(65536), __NFUN_195__()));
		smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, HitLocation, Rotator(HitNormal));
		// End:0x17D
		if(__NFUN_130__(__NFUN_176__(__NFUN_195__(), 0.3000000), Other.bStatic))
		{
			dirt1 = __NFUN_278__(Class'FX.DirtClodsMachineGun', Owner,, HitLocation);
			dirt1.FitToNormal(HitNormal);
		}
	}
	// End:0x6AC
	if(__NFUN_130__(__NFUN_119__(Other, self), __NFUN_119__(Other, Owner)))
	{
		// End:0x1D9
		if(__NFUN_154__(int(Instigator.Physics), int(2)))
		{
			UseMom = __NFUN_171__(2.0000000, MomentumHitMag);
			usedamage = __NFUN_171__(2.0000000, DamageAmount);			
		}
		else
		{
			// End:0x210
			if(Instigator.bIsCrouched)
			{
				UseMom = __NFUN_172__(MomentumHitMag, float(3));
				usedamage = __NFUN_172__(DamageAmount, float(3));				
			}
			else
			{
				UseMom = MomentumHitMag;
				usedamage = DamageAmount;
			}
		}
		// End:0x3ED
		if(__NFUN_119__(SplitMover(Other), none))
		{
			// End:0x31D
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(P2Pawn(Instigator), none)), P2Pawn(Instigator).bPlayer))
			{
				__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.DoorsKicked);
				// End:0x31D
				if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					PlayerController(Instigator.Controller).GetEntryLevel().EvaluateAchievement(PlayerController(Instigator.Controller), 'DoorKick');
				}
			}
			SplitMover(Other).KickedIn(Instigator);
			// End:0x39F
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(smoke1, none), __NFUN_119__(Level.Game, none)), FPSGameInfo(Level.Game).bIsSingleplayer))
			{
				smoke1.__NFUN_264__(FootKickDoor,, 1.0000000,, TransientSoundRadius, GetRandPitch());				
			}
			else
			{
				Instigator.__NFUN_264__(FootKickDoor, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());
				Instigator.PlayOwnedSound(FootKickDoor, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());
			}			
		}
		else
		{
			// End:0x456
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(smoke1, none), __NFUN_119__(Level.Game, none)), FPSGameInfo(Level.Game).bIsSingleplayer))
			{
				smoke1.__NFUN_264__(FootKickWall,, 1.0000000,, TransientSoundRadius, GetRandPitch());				
			}
			else
			{
				Instigator.__NFUN_264__(FootKickWall, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());
				Instigator.PlayOwnedSound(FootKickWall, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());
			}
			// End:0x6AC
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				Momentum = __NFUN_214__(__NFUN_215__(X, Z), float(2));
				// End:0x513
				if(__NFUN_176__(Momentum.Z, __NFUN_171__(float(2), 0.2500000)))
				{
					Momentum.Z = __NFUN_174__(__NFUN_171__(0.2500000, __NFUN_195__()), 0.2500000);
				}
				Momentum = __NFUN_213__(UseMom, Momentum);
				// End:0x550
				if(__NFUN_119__(Pawn(Other), none))
				{
					OldHealth = float(Pawn(Other).Health);
				}
				Other.TakeDamage(int(usedamage), Pawn(Owner), HitLocation, Momentum, DamageTypeInflicted);
				// End:0x5D5
				if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_132__(__NFUN_119__(P2MoCapPawn(Other), none), __NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))))
				{
					P2BloodWeapon(W).DrewBlood();
				}
				// End:0x6AC
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2MoCapPawn(Other), none), __NFUN_152__(P2MoCapPawn(Other).Health, 0)), __NFUN_177__(OldHealth, float(0))), __NFUN_119__(PlayerController(Pawn(Owner).Controller), none)), __NFUN_154__(int(Instigator.Physics), int(2))))
				{
					// End:0x6AC
					if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
					{
						PlayerController(Pawn(Owner).Controller).GetEntryLevel().EvaluateAchievement(PlayerController(Pawn(Owner).Controller), 'BootTotheHead');
					}
				}
			}
		}
	}
	return;
}
