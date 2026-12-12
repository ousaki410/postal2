Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.ShearsAmmoInv.ProcessTraceHit'
function ProcessTraceHit()
{
	local @NULL W;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0x53
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		DamageAmount = DamageAmountMP;		
	}
	else
	{
		DamageAmount = default.DamageAmount;
	}
	// End:0xD3
	if(__NFUN_119__(PersonPawn(Other), none))
	{
		// End:0xD3
		if(__NFUN_130__(__NFUN_119__(W, none), __NFUN_119__(W.Owner, none)))
		{
			PersonPawn(Other).CheckBlockMelee(W.Owner.Location, BlockedHit);
			// End:0xD3
			if(__NFUN_154__(int(BlockedHit), 1))
			{
				Other = none;
			}
		}
	}
	// End:0x186
	if(Other.bStatic)
	{
		newRot = Rotator(__NFUN_211__(Vector(Rotation)));
		newRot.Roll = int(__NFUN_171__(float(65536), __NFUN_195__()));
		smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, HitLocation, Rotator(HitNormal));
		// End:0x15A
		if(__NFUN_176__(__NFUN_195__(), 0.3000000))
		{
			dirt1 = __NFUN_278__(Class'FX.DirtClodsMachineGun', Owner,, HitLocation, Rotator(HitNormal));
		}
		// End:0x186
		if(__NFUN_176__(__NFUN_195__(), 0.1500000))
		{
			spark1 = __NFUN_278__(Class'FX.SparkHitMachineGun', Owner,, HitLocation, Rotator(HitNormal));
		}
	}
	// End:0x6B6
	if(__NFUN_130__(__NFUN_119__(Other, self), __NFUN_119__(Other, Owner)))
	{
		// End:0x2E6
		if(__NFUN_129__(P2Weapon(W).bAltFiring))
		{
			// End:0x2E3
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				Momentum = __NFUN_214__(__NFUN_215__(Y, Z), float(2));
				// End:0x22D
				if(__NFUN_176__(Momentum.Z, __NFUN_171__(float(2), 0.3000000)))
				{
					Momentum.Z = __NFUN_174__(__NFUN_171__(0.3000000, __NFUN_195__()), 0.3000000);
				}
				Momentum = __NFUN_213__(MomentumHitMag, Momentum);
				// End:0x2B4
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(PersonPawn(Other), none), __NFUN_177__(float(PersonPawn(Other).Health), DamageAmount)), __NFUN_114__(AWZombie(Other), none)))
				{
					Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, LowerDamageTypeInflicted);					
				}
				else
				{
					Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, DamageTypeInflicted);
				}
			}			
		}
		else
		{
			// End:0x3F1
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				Momentum = __NFUN_215__(__NFUN_213__(MomentumHitMag, X), __NFUN_212__(__NFUN_213__(MomentumHitMag, vect(0.0000000, 0.0000000, 1.0000000)), __NFUN_195__()));
				// End:0x3C2
				if(__NFUN_132__(__NFUN_130__(__NFUN_130__(__NFUN_119__(PersonPawn(Other), none), __NFUN_177__(float(PersonPawn(Other).Health), DamageAmount)), __NFUN_114__(AWZombie(Other), none)), Other.__NFUN_303__('DoorMover')))
				{
					Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, LowerDamageTypeInflicted);					
				}
				else
				{
					Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, AltDamageTypeInflicted);
				}
			}
		}
		// End:0x628
		if(__NFUN_119__(FPSPawn(Other), none))
		{
			// End:0x4F7
			if(P2Weapon(W).bAltFiring)
			{
				// End:0x4F4
				if(__NFUN_119__(P2MoCapPawn(Other), none))
				{
					// End:0x46D
					if(__NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))
					{
						Instigator.__NFUN_264__(ShovelStab, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());						
					}
					else
					{
						// End:0x4B2
						if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(7)))
						{
							Instigator.__NFUN_264__(ShovelHitBot, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());							
						}
						else
						{
							// End:0x4F4
							if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(8)))
							{
								Instigator.__NFUN_264__(ShovelHitSkel, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
							}
						}
					}
				}				
			}
			else
			{
				// End:0x5D6
				if(__NFUN_119__(P2MoCapPawn(Other), none))
				{
					// End:0x54C
					if(__NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))
					{
						Instigator.__NFUN_264__(ShovelHitBody, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());						
					}
					else
					{
						// End:0x591
						if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(7)))
						{
							Instigator.__NFUN_264__(ShovelHitBot, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());							
						}
						else
						{
							// End:0x5D3
							if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(8)))
							{
								Instigator.__NFUN_264__(ShovelHitSkel, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
							}
						}
					}					
				}
				else
				{
					// End:0x625
					if(__NFUN_132__(__NFUN_119__(AnimalPawn(Other), none), __NFUN_152__(FPSPawn(Other).Health, 0)))
					{
						Instigator.__NFUN_264__(ShovelHitBody, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
					}
				}
			}			
		}
		else
		{
			// End:0x692
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(smoke1, none), __NFUN_119__(Level.Game, none)), FPSGameInfo(Level.Game).bIsSingleplayer))
			{
				smoke1.__NFUN_264__(ShovelHitWall, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());				
			}
			else
			{
				Instigator.__NFUN_264__(ShovelHitWall, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
			}
		}
	}
	return;
}
