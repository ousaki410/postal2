Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.NineAmmoInv.ProcessTraceHit'
function ProcessTraceHit()
{
	local @NULL W;

	// End:0x1F
	if(__NFUN_129__(P2Weapon(W).bReloadableWeapon))
	{
		UseAmmoForShot();
	}
	// End:0x2C
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0x5B
	if(Other.bStatic)
	{
		__NFUN_278__(Class'FX.PistolBulletHitPack', Owner,, HitLocation, Rotator(HitNormal));		
	}
	else
	{
		// End:0xC2
		if(W.__NFUN_303__('MP5Weapon'))
		{
			// End:0x89
			if(__NFUN_114__(PickupClass, default.PickupClass))
			{
				PickupClass = AltPickupClass;
			}
			Other.TakeDamage(int(AltDamageAmount), Pawn(Owner), HitLocation, __NFUN_213__(MomentumHitMag, X), AltDamageTypeInflicted);			
		}
		else
		{
			Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, __NFUN_213__(MomentumHitMag, X), DamageTypeInflicted);
		}
		// End:0x1E2
		if(__NFUN_119__(P2MoCapPawn(Other), none))
		{
			// End:0x14E
			if(__NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))
			{
				Other.__NFUN_264__(FleshHit[__NFUN_167__(4)], 2,,, FleshRad, GetRandPitch());				
			}
			else
			{
				// End:0x198
				if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(7)))
				{
					Other.__NFUN_264__(BotHit[__NFUN_167__(BotHit.Length)], 2,,, FleshRad, GetRandPitch());					
				}
				else
				{
					// End:0x1DF
					if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(8)))
					{
						Other.__NFUN_264__(SkelHit[__NFUN_167__(SkelHit.Length)], 2,,, FleshRad, GetRandPitch());
					}
				}
			}			
		}
		else
		{
			// End:0x24F
			if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Other, Owner)), __NFUN_119__(PeoplePart(Other), none)), __NFUN_119__(CowHeadProjectile(Other), none)))
			{
				Other.__NFUN_264__(FleshHit[__NFUN_167__(4)], 2,,, FleshRad, GetRandPitch());				
			}
			else
			{
				__NFUN_278__(Class'FX.PistolBulletHitPack', W.Owner,, HitLocation, Rotator(HitNormal));
			}
		}
	}
	return;
}
