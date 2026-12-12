Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.BaliAmmoInv.ProcessTraceHit'
function ProcessTraceHit()
{
	local @NULL W;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0x60
	if(Other.bStatic)
	{
		__NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, HitLocation, Rotator(HitNormal));
		Instigator.__NFUN_264__(BotHit, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());		
	}
	else
	{
		Momentum = __NFUN_214__(__NFUN_215__(Y, Z), float(2));
		// End:0xAD
		if(__NFUN_176__(Momentum.Z, __NFUN_171__(float(2), 0.3000000)))
		{
			Momentum.Z = __NFUN_174__(__NFUN_171__(0.3000000, __NFUN_195__()), 0.3000000);
		}
		Momentum = __NFUN_213__(MomentumHitMag, Momentum);
		// End:0x149
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(AWPerson(Other), none), __NFUN_180__(AWPerson(Other).TakesMacheteDamage, 1.0000000)), __NFUN_151__(AWPerson(Other).Health, 0)), __NFUN_178__(__NFUN_186__(float(__NFUN_147__(Other.Rotation.Yaw, Owner.Rotation.Yaw))), 8192.0000000)))
		{
			StabFromBehind = true;
		}
		// End:0x160
		if(StabFromBehind)
		{
			GetDamageAmount = StabDamageAmount;			
		}
		else
		{
			// End:0x185
			if(P2Weapon(W).bAltFiring)
			{
				GetDamageAmount = AltDamageAmount;				
			}
			else
			{
				GetDamageAmount = DamageAmount;
			}
		}
		Other.TakeDamage(int(GetDamageAmount), Pawn(Owner), HitLocation, Momentum, DamageTypeInflicted);
		// End:0x225
		if(StabFromBehind)
		{
			// End:0x225
			if(__NFUN_130__(__NFUN_152__(AWPerson(Other).Health, 0), Instigator.Controller.bIsPlayer))
			{
				__NFUN_165__(P2GameInfoSingle(Level.Game).TheGameState.BaliStabs);
			}
		}
		// End:0x386
		if(__NFUN_119__(P2MoCapPawn(Other), none))
		{
			// End:0x2A6
			if(__NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))
			{
				// End:0x283
				if(StabFromBehind)
				{
					Instigator.__NFUN_264__(StabHit, 2, 1.5000000,, FleshRad, GetRandPitch());					
				}
				else
				{
					Instigator.__NFUN_264__(FleshHit, 2,,, FleshRad, GetRandPitch());
				}				
			}
			else
			{
				// End:0x2EB
				if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(7)))
				{
					Instigator.__NFUN_264__(BotHit, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());					
				}
				else
				{
					// End:0x32D
					if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(8)))
					{
						Instigator.__NFUN_264__(SkelHit, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());
					}
				}
			}
			// End:0x383
			if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_132__(__NFUN_114__(P2MoCapPawn(Other), none), __NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))))
			{
				P2BloodWeapon(W).DrewBlood();
			}			
		}
		else
		{
			// End:0x3EE
			if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Other, Owner)), __NFUN_119__(PeoplePart(Other), none)), __NFUN_119__(CowHeadProjectile(Other), none)))
			{
				Instigator.__NFUN_264__(FleshHit, 2,,, FleshRad, GetRandPitch());				
			}
			else
			{
				// End:0x462
				if(__NFUN_132__(Other.__NFUN_303__('Mover'), Other.__NFUN_303__('KActor')))
				{
					Instigator.__NFUN_264__(BotHit, 1, 1.0000000,, TransientSoundRadius, GetRandPitch());
					__NFUN_278__(Class'FX.SmokeHitPuffMelee', W.Owner,, HitLocation, Rotator(HitNormal));					
				}
				else
				{
					__NFUN_278__(Class'FX.SmokeHitPuffMelee', W.Owner,, HitLocation, Rotator(HitNormal));
				}
			}
		}
	}
	return;
}
