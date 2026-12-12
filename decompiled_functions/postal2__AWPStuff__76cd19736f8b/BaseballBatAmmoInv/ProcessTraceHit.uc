Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.BaseballBatAmmoInv.ProcessTraceHit'
function ProcessTraceHit()
{
	local @NULL W;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0x82
	if(__NFUN_119__(P2MoCapPawn(Other), none))
	{
		// End:0x82
		if(__NFUN_130__(__NFUN_119__(W, none), __NFUN_119__(W.Owner, none)))
		{
			P2MoCapPawn(Other).CheckBlockMelee(W.Owner.Location, BlockedHit);
			// End:0x82
			if(__NFUN_154__(int(BlockedHit), 1))
			{
				Other = none;
			}
		}
	}
	// End:0x143
	if(__NFUN_130__(__NFUN_114__(Pawn(Other), none), __NFUN_114__(PeoplePart(Other), none)))
	{
		newRot = Rotator(__NFUN_211__(HitNormal));
		newRot.Roll = int(__NFUN_171__(float(65536), __NFUN_195__()));
		smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, HitLocation, Rotator(HitNormal));
		// End:0x117
		if(__NFUN_176__(__NFUN_195__(), 0.3000000))
		{
			dirt1 = __NFUN_278__(Class'FX.DirtClodsMachineGun', Owner,, HitLocation, Rotator(HitNormal));
		}
		// End:0x143
		if(__NFUN_176__(__NFUN_195__(), 0.1500000))
		{
			spark1 = __NFUN_278__(Class'FX.SparkHitMachineGun', Owner,, HitLocation, Rotator(HitNormal));
		}
	}
	// End:0x993
	if(__NFUN_130__(__NFUN_119__(Other, self), __NFUN_119__(Other, Owner)))
	{
		perc = PersonController(Instigator.Controller);
		bDoAlt = false;
		// End:0x19F
		if(P2Weapon(W).bAltFiring)
		{
			bDoAlt = true;
		}
		// End:0x1E3
		if(__NFUN_130__(__NFUN_119__(perc, none), __NFUN_119__(perc.Target, none)))
		{
			// End:0x1E3
			if(perc.MyPawn.bAdvancedFiring)
			{
				bDoAlt = true;
			}
		}
		// End:0x625
		if(__NFUN_129__(bDoAlt))
		{
			// End:0x596
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				Momentum = __NFUN_214__(__NFUN_215__(__NFUN_211__(Y), Z), float(2));
				// End:0x262
				if(__NFUN_176__(Momentum.Z, __NFUN_171__(float(2), 0.3000000)))
				{
					Momentum.Z = __NFUN_174__(__NFUN_171__(0.3000000, __NFUN_195__()), 0.3000000);
				}
				Momentum = __NFUN_213__(MomentumHitMag, Momentum);
				Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, DamageTypeInflicted);
				// End:0x313
				if(__NFUN_130__(__NFUN_130__(__NFUN_114__(W.Class, Class'AWPStuff.BaseballBatWeapon'), __NFUN_119__(Pawn(Other), none)), __NFUN_132__(__NFUN_114__(P2MoCapPawn(Other), none), __NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))))
				{
					P2BloodWeapon(W).DrewBlood();
				}
				PercentUpBody = __NFUN_172__(__NFUN_175__(HitLocation.Z, Other.Location.Z), Other.CollisionHeight);
				// End:0x593
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(PersonPawn(Other), none), P2Pawn(Other).bHasHead), P2Pawn(Other).bHeadCanComeOff), __NFUN_132__(__NFUN_152__(Pawn(Other).Health, 0), __NFUN_119__(AWZombie(Other), none))), __NFUN_119__(PersonPawn(Other).myHead, none)), __NFUN_177__(PercentUpBody, P2Pawn(Other).HEAD_RATIO_OF_FULL_HEIGHT)))
				{
					PersonPawn(Other).myHead.__NFUN_264__(BatCrack, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
					// End:0x4B9
					if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).xManager.bBaseballCounter))
					{
						Jingler = __NFUN_278__(Class'AWPStuff.BaseballBatJingleMaker', Instigator,, PersonPawn(Other).myHead.Location);
						Jingler.SetupFor(PersonPawn(Other).myHead);
					}
					// End:0x533
					if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()), Pawn(Owner).Controller.bIsPlayer))
					{
						PopTheirHeadOff(PersonPawn(Other), HitLocation, Momentum);						
					}
					else
					{
						PersonPawn(Other).PopOffHead(HitLocation, Momentum);
					}
					// End:0x593
					if(Instigator.Controller.bIsPlayer)
					{
						__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.BaseballHeads);
					}
				}				
			}
			else
			{
				// End:0x622
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Head(Other), none), __NFUN_119__(P2GameInfoSingle(Level.Game), none)), P2GameInfoSingle(Level.Game).xManager.bBaseballCounter))
				{
					Jingler = __NFUN_278__(Class'AWPStuff.BaseballBatJingleMaker', Instigator,, Other.Location);
					Jingler.SetupFor(Other);
				}
			}			
		}
		else
		{
			// End:0x847
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				Momentum = __NFUN_215__(__NFUN_213__(AltMomentumHitMag, X), __NFUN_212__(__NFUN_213__(AltMomentumHitMag, vect(0.0000000, 0.0000000, 1.0000000)), __NFUN_195__()));
				// End:0x6E3
				if(__NFUN_130__(__NFUN_130__(P2GameInfoSingle(Level.Game).VerifySeqTime(), __NFUN_119__(AWPerson(Other), none)), __NFUN_180__(AWPerson(Other).TakesSledgeDamage, float(1))))
				{
					__NFUN_184__(Momentum.Z, float(250000));
					__NFUN_221__(Momentum, float(3));
				}
				// End:0x758
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(PersonPawn(Other), none), __NFUN_177__(float(PersonPawn(Other).Health), DamageAmount)), __NFUN_114__(AWZombie(Other), none)))
				{
					Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, AltBatonDamage);					
				}
				else
				{
					Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, AltDamageTypeInflicted);
				}
				// End:0x847
				if(__NFUN_130__(__NFUN_130__(P2GameInfoSingle(Level.Game).VerifySeqTime(), __NFUN_119__(AWPerson(Other), none)), __NFUN_180__(AWPerson(Other).TakesSledgeDamage, float(1))))
				{
					BlastingOffAgain = __NFUN_278__(Class'AWPStuff.TeamRocketizer', Owner,, Other.Location, __NFUN_316__(Owner.Rotation, rot(16384, 0, 0)));
					BlastingOffAgain.SetupShot();
					BlastingOffAgain.ProcessTouch(Other, Other.Location);
				}
			}
		}
		// End:0x905
		if(__NFUN_119__(FPSPawn(Other), none))
		{
			// End:0x887
			if(bDoAlt)
			{
				Instigator.__NFUN_264__(BatCrack, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());				
			}
			else
			{
				// End:0x8DE
				if(__NFUN_132__(__NFUN_114__(P2MoCapPawn(Other), none), __NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7))))
				{
					Instigator.__NFUN_264__(BatSmash, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());					
				}
				else
				{
					Instigator.__NFUN_264__(BatCrack, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
				}
			}			
		}
		else
		{
			// End:0x96F
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(smoke1, none), __NFUN_119__(Level.Game, none)), FPSGameInfo(Level.Game).bIsSingleplayer))
			{
				smoke1.__NFUN_264__(BatCrack, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());				
			}
			else
			{
				Instigator.__NFUN_264__(BatCrack, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
			}
		}
	}
	return;
}
