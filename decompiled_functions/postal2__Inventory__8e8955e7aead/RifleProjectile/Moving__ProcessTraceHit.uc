Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RifleProjectile.Moving.ProcessTraceHit'
function ProcessTraceHit()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return true;
	}
	// End:0x88
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()), __NFUN_119__(P2Pawn(Instigator), none)), P2Pawn(Instigator).bPlayer))
	{
		GenExplosion(HitLocation, HitNormal, Other);
	}
	TellNPCs(Other, HitLocation);
	// End:0xC9
	if(Other.bStatic)
	{
		__NFUN_278__(Class'FX.RifleBulletHitPack', Owner,, HitLocation, Rotator(HitNormal));
		return false;		
	}
	else
	{
		// End:0x136
		if(P2GameInfoSingle(Level.Game).xManager.bSuperRifle)
		{
			Other.TakeDamage(int(Class'Inventory.RifleAmmoInv'.default.DamageAmount), Pawn(Owner), HitLocation, Velocity, Class'Inventory.RifleAmmoInv'.default.DamageTypeEnhanced);			
		}
		else
		{
			Other.TakeDamage(int(Class'Inventory.RifleAmmoInv'.default.DamageAmount), Pawn(Owner), HitLocation, Velocity, Class'Inventory.RifleAmmoInv'.default.DamageTypeInflicted);
		}
		// End:0x1C3
		if(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), __NFUN_180__(P2Pawn(Other).TakesRifleHeadShot, float(0))))
		{
			__NFUN_278__(Class'FX.BulletSparkPack', Owner,, HitLocation, Rotator(HitNormal));
			return false;			
		}
		else
		{
			// End:0x230
			if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Other, Owner)), __NFUN_119__(PeoplePart(Other), none)), __NFUN_119__(CowHeadProjectile(Other), none)))
			{
				Other.__NFUN_264__(FleshHit[__NFUN_167__(4)], 2,,, FleshRad, GetRandPitch());				
			}
			else
			{
				// End:0x25C
				if(Other.bBlockActors)
				{
					__NFUN_278__(Class'FX.BulletSparkPack', Owner,, HitLocation, Rotator(HitNormal));
				}
			}
		}
		// End:0x287
		if(__NFUN_130__(__NFUN_119__(PeoplePart(Other), none), PeoplePart(Other).bStopsRifle))
		{
			return false;
		}
		UseSize = __NFUN_174__(Other.CollisionRadius, Other.CollisionHeight);
		// End:0x2C5
		if(__NFUN_176__(UseSize, 10.0000000))
		{
			UseSize = 10.0000000;
		}
		__NFUN_223__(HitLocation, __NFUN_212__(direction, UseSize));
	}
	return true;
	return;
}
