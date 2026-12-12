Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ShotGunBulletAmmoInv.ProcessAltTraceHit'
function ProcessAltTraceHit()
{
	local @NULL W;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0x45
	if(Other.bStatic)
	{
		__NFUN_278__(Class'FX.ShotgunBulletHitPack', W.Owner,, HitLocation, Rotator(HitNormal));		
	}
	else
	{
		// End:0x8E
		if(__NFUN_119__(PeoplePart(Other), none))
		{
			Other.TakeDamage(int(AltDamageAmount), Pawn(Owner), HitLocation, __NFUN_213__(MomentumHitMag, X), DamageTypeInflicted);			
		}
		else
		{
			// End:0x262
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				PercentUpBody = __NFUN_172__(__NFUN_175__(HitLocation.Z, Other.Location.Z), Other.CollisionHeight);
				// End:0x11F
				if(__NFUN_130__(__NFUN_119__(P2MoCapPawn(Other), none), __NFUN_179__(PercentUpBody, P2MoCapPawn(Other).HEAD_RATIO_OF_FULL_HEIGHT)))
				{
					bHeadShot = true;
				}
				// End:0x157
				if(__NFUN_132__(W.__NFUN_303__('BetaShotgunWeapon'), Other.__NFUN_303__('AWDude')))
				{
					DamageAmountUsed = DamageAmount;					
				}
				else
				{
					DamageAmountUsed = AltDamageAmount;
				}
				// End:0x221
				if(__NFUN_176__(__NFUN_225__(__NFUN_216__(Instigator.Location, Other.Location)), float(440)))
				{
					DamageTypeUsed = AltDamageTypeInflicted;
					// End:0x21E
					if(__NFUN_130__(__NFUN_129__(bHeadShot), __NFUN_119__(P2MoCapPawn(Other), none)))
					{
						// End:0x1DE
						if(__NFUN_178__(P2MoCapPawn(Other).TakesShotgunHeadShot, 0.5000000))
						{
							DamageAmountUsed = DamageAmount;
						}
						// End:0x21E
						if(__NFUN_132__(__NFUN_178__(float(P2MoCapPawn(Other).Health), DamageAmountUsed), Other.__NFUN_303__('AWZombie')))
						{
							DamageTypeUsed = AltBodyDamage;
						}
					}					
				}
				else
				{
					DamageTypeUsed = DamageTypeInflicted;
				}
				Other.TakeDamage(int(DamageAmountUsed), Pawn(Owner), HitLocation, __NFUN_213__(MomentumHitMag, X), DamageTypeUsed);
			}
		}
		// End:0x2D9
		if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Other, Owner)), __NFUN_119__(PeoplePart(Other), none)), __NFUN_119__(CowHeadProjectile(Other), none)))
		{
			// End:0x2D6
			if(__NFUN_154__(__NFUN_167__(2), 0))
			{
				Other.__NFUN_264__(FleshHit[__NFUN_167__(4)], 2,,, FleshRad, GetRandPitch());
			}			
		}
		else
		{
			__NFUN_278__(Class'FX.BulletSparkPack', W.Owner,, HitLocation, Rotator(HitNormal));
		}
	}
	return;
}
