Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.MightyFootAmmoInv.ProcessTraceHit'
function ProcessTraceHit()
{
	local @NULL W;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0xB1
	if(__NFUN_114__(Pawn(Other), none))
	{
		newRot = Rotator(__NFUN_211__(HitNormal));
		newRot.Roll = int(__NFUN_171__(float(65536), __NFUN_195__()));
		smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, HitLocation, Rotator(HitNormal));
		// End:0xB1
		if(__NFUN_130__(__NFUN_176__(__NFUN_195__(), 0.3000000), Other.bStatic))
		{
			dirt1 = __NFUN_278__(Class'FX.DirtClodsMachineGun', Owner,, HitLocation);
			dirt1.FitToNormal(HitNormal);
		}
	}
	// End:0x69D
	if(__NFUN_130__(__NFUN_119__(Other, self), __NFUN_119__(Other, Owner)))
	{
		// End:0x10D
		if(__NFUN_154__(int(Instigator.Physics), int(2)))
		{
			UseMom = __NFUN_171__(2.0000000, MomentumHitMag);
			usedamage = __NFUN_171__(2.0000000, DamageAmount);			
		}
		else
		{
			// End:0x144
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
		UseMom = __NFUN_171__(4.0000000, UseMom);
		// End:0x2DB
		if(__NFUN_119__(SplitMover(Other), none))
		{
			// End:0x20B
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_119__(P2Pawn(Instigator), none)), P2Pawn(Instigator).bPlayer))
			{
				__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.DoorsKicked);
			}
			SplitMover(Other).KickedIn(Instigator);
			// End:0x28D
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
			// End:0x344
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(smoke1, none), __NFUN_119__(Level.Game, none)), FPSGameInfo(Level.Game).bIsSingleplayer))
			{
				smoke1.__NFUN_264__(FootKickWall,, 1.0000000,, TransientSoundRadius, GetRandPitch());				
			}
			else
			{
				Instigator.__NFUN_264__(FootKickWall, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());
				Instigator.PlayOwnedSound(FootKickWall, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());
			}
			// End:0x69D
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				Momentum = __NFUN_214__(__NFUN_215__(X, Z), float(2));
				// End:0x401
				if(__NFUN_176__(Momentum.Z, __NFUN_171__(float(2), 0.2500000)))
				{
					Momentum.Z = __NFUN_174__(__NFUN_171__(0.2500000, __NFUN_195__()), 0.2500000);
				}
				Momentum = __NFUN_213__(UseMom, Momentum);
				Other.TakeDamage(int(usedamage), Pawn(Owner), HitLocation, Momentum, DamageTypeInflicted);
				PercentUpBody = __NFUN_172__(__NFUN_175__(HitLocation.Z, Other.Location.Z), Other.CollisionHeight);
				// End:0x55C
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_178__(__NFUN_195__(), 0.1000000), __NFUN_119__(AWPerson(Other), none)), P2Pawn(Other).bHasHead), P2Pawn(Other).bHeadCanComeOff), __NFUN_119__(P2MoCapPawn(Other).myHead, none)))
				{
					AWPerson(Other).BlowOffHeadAndLimbs(Pawn(Owner), Momentum, OutDamage);
					// End:0x559
					if(__NFUN_119__(PlayerController(Pawn(Owner).Controller), none))
					{
						PlayerController(Pawn(Owner).Controller).ClientMessage("CRITICAL HIT!");
					}					
				}
				else
				{
					// End:0x69D
					if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2MoCapPawn(Other), none), P2Pawn(Other).bHasHead), P2Pawn(Other).bHeadCanComeOff), __NFUN_132__(__NFUN_152__(Pawn(Other).Health, 0), __NFUN_119__(AWZombie(Other), none))), __NFUN_119__(P2MoCapPawn(Other).myHead, none)), __NFUN_177__(PercentUpBody, P2Pawn(Other).HEAD_RATIO_OF_FULL_HEIGHT)))
					{
						// End:0x67F
						if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()), Pawn(Owner).Controller.bIsPlayer))
						{
							PopTheirHeadOff(P2MoCapPawn(Other), HitLocation, Momentum);							
						}
						else
						{
							P2MoCapPawn(Other).PopOffHead(HitLocation, Momentum);
						}
					}
				}
			}
		}
	}
	return;
}
