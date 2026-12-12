Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.FistsAmmoInv.ProcessTraceHit'
function ProcessTraceHit()
{
	local @NULL W;

	// End:0x34
	if(Instigator.Controller.bIsPlayer)
	{
		UseDamageType = DamageTypeInflictedNPC;
		NonLethalDamageMod = NonLethalDamageBoost;		
	}
	else
	{
		UseDamageType = DamageTypeInflicted;
		NonLethalDamageMod = 1.0000000;
	}
	// End:0x57
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0x10C
	if(__NFUN_130__(__NFUN_114__(Pawn(Other), none), __NFUN_114__(PeoplePart(Other), none)))
	{
		newRot = Rotator(__NFUN_211__(HitNormal));
		newRot.Roll = int(__NFUN_171__(float(65536), __NFUN_195__()));
		smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee',,, HitLocation, Rotator(HitNormal));
		// End:0xE4
		if(__NFUN_176__(__NFUN_195__(), 0.3000000))
		{
			dirt1 = __NFUN_278__(Class'FX.DirtClodsMachineGun',,, HitLocation, Rotator(HitNormal));
		}
		// End:0x10C
		if(__NFUN_176__(__NFUN_195__(), 0.1500000))
		{
			spark1 = __NFUN_278__(Class'FX.SparkHitMachineGun',,, HitLocation, Rotator(HitNormal));
		}
	}
	// End:0x85E
	if(__NFUN_130__(__NFUN_119__(Other, self), __NFUN_119__(Other, Owner)))
	{
		// End:0x15F
		if(__NFUN_114__(Pawn(Other), none))
		{
			Instigator.__NFUN_264__(PunchWall, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());			
		}
		else
		{
			// End:0x247
			if(__NFUN_119__(P2MoCapPawn(Other), none))
			{
				// End:0x1BD
				if(__NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))
				{
					Instigator.__NFUN_264__(PunchSounds[__NFUN_167__(PunchSounds.Length)], 0, 1.0000000,, TransientSoundRadius, GetRandPitch());					
				}
				else
				{
					// End:0x202
					if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(7)))
					{
						Instigator.__NFUN_264__(PunchWall, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());						
					}
					else
					{
						// End:0x244
						if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(8)))
						{
							Instigator.__NFUN_264__(PunchWall, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
						}
					}
				}				
			}
			else
			{
				Instigator.__NFUN_264__(PunchSounds[__NFUN_167__(PunchSounds.Length)], 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
			}
		}
		PercentUpBody = __NFUN_172__(__NFUN_175__(HitLocation.Z, Other.Location.Z), Other.CollisionHeight);
		// End:0x35E
		if(P2Weapon(W).bAltFiring)
		{
			// End:0x35B
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				mom = __NFUN_213__(MomentumHitMag, __NFUN_252__());
				__NFUN_223__(mom, __NFUN_213__(MomentumHitMag, Y));
				usedamage = __NFUN_171__(float(DamageDownward), NonLethalDamageMod);
				__NFUN_182__(mom.Z, -0.2000000);
				Other.TakeDamage(int(usedamage), Pawn(Owner), HitLocation, mom, UseDamageType);
			}			
		}
		else
		{
			// End:0x50C
			if(__NFUN_129__(FistsWeapon(W).bRightFist))
			{
				// End:0x509
				if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
				{
					mom = __NFUN_213__(MomentumHitMag, __NFUN_252__());
					__NFUN_223__(mom, __NFUN_213__(MomentumHitMag, Y));
					switch(FistsWeapon(W).AnimPlayed)
					{
						// End:0x3EE
						case 0:
							usedamage = __NFUN_171__(float(DamageJab), NonLethalDamageMod);
							// End:0x4DA
							break;
						// End:0x4D7
						case 1:
							usedamage = __NFUN_171__(float(DamageUppercut), NonLethalDamageMod);
							__NFUN_182__(mom.Z, 0.2000000);
							// End:0x4D4
							if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bAllowHeadPunch, P2GameInfoSingle(Level.Game).VerifySeqTime()), Pawn(Owner).Controller.bIsPlayer), __NFUN_178__(__NFUN_195__(), 0.7500000)), __NFUN_177__(PercentUpBody, P2Pawn(Other).HEAD_RATIO_OF_FULL_HEIGHT)))
							{
								bHeadPunch = true;
								usedamage = float(DamageHeadPunch);
								UseDamageType = DamageTypeInflicted;
								__NFUN_184__(mom.Z, float(50000));
								__NFUN_182__(mom.Z, float(2));
							}
							// End:0x4DA
							break;
						// End:0xFFFF
						default:
							break;
					}
					Other.TakeDamage(int(usedamage), Pawn(Owner), HitLocation, mom, UseDamageType);
				}				
			}
			else
			{
				// End:0x69E
				if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
				{
					mom = __NFUN_213__(MomentumHitMag, __NFUN_252__());
					__NFUN_224__(mom, __NFUN_213__(MomentumHitMag, Y));
					switch(FistsWeapon(W).AnimPlayed)
					{
						// End:0x583
						case 0:
							usedamage = __NFUN_171__(float(DamageJab), NonLethalDamageMod);
							// End:0x66F
							break;
						// End:0x66C
						case 1:
							usedamage = __NFUN_171__(float(DamageUppercut), NonLethalDamageMod);
							__NFUN_182__(mom.Z, 0.2000000);
							// End:0x669
							if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bAllowHeadPunch, P2GameInfoSingle(Level.Game).VerifySeqTime()), Pawn(Owner).Controller.bIsPlayer), __NFUN_178__(__NFUN_195__(), 0.7500000)), __NFUN_177__(PercentUpBody, P2Pawn(Other).HEAD_RATIO_OF_FULL_HEIGHT)))
							{
								bHeadPunch = true;
								usedamage = float(DamageHeadPunch);
								UseDamageType = DamageTypeInflicted;
								__NFUN_184__(mom.Z, float(50000));
								__NFUN_182__(mom.Z, float(2));
							}
							// End:0x66F
							break;
						// End:0xFFFF
						default:
							break;
					}
					Other.TakeDamage(int(usedamage), Pawn(Owner), HitLocation, mom, UseDamageType);
				}
			}
		}
		// End:0x7EE
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bHeadPunch, __NFUN_119__(P2MoCapPawn(Other), none)), P2Pawn(Other).bHasHead), P2Pawn(Other).bHeadCanComeOff), __NFUN_152__(Pawn(Other).Health, 0)), __NFUN_119__(P2MoCapPawn(Other).myHead, none)))
		{
			P2MoCapPawn(Other).myHead.__NFUN_264__(HeadPunchSound, 0, 1.0000000,, TransientSoundRadius, __NFUN_171__(0.5000000, GetRandPitch()));
			P2MoCapPawn(Other).PopOffHead(HitLocation, __NFUN_212__(mom, float(3)));
			P2MoCapPawn(Other).bSlomoDeath = true;
			// End:0x7EE
			if(Other.__NFUN_303__('AWZombie'))
			{
				P2MoCapPawn(Other).myHead.TakeDamage(int(usedamage), Pawn(Owner), HitLocation, mom, Class'Inventory.ShotGunBulletAmmoInv'.default.DamageTypeInflicted);
			}
		}
		// End:0x85E
		if(__NFUN_130__(__NFUN_130__(__NFUN_114__(W.Class, Class'Inventory.FistsWeapon'), __NFUN_119__(Pawn(Other), none)), __NFUN_132__(__NFUN_114__(P2MoCapPawn(Other), none), __NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))))
		{
			P2BloodWeapon(W).DrewBlood();
		}
	}
	return;
}
