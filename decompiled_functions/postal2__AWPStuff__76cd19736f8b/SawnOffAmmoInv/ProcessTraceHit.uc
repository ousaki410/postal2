Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.SawnOffAmmoInv.ProcessTraceHit'
function ProcessTraceHit()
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
		// End:0xDB
		if(__NFUN_119__(PeoplePart(Other), none))
		{
			// End:0xA2
			if(Other.__NFUN_303__('Head'))
			{
				Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, __NFUN_213__(MomentumHitMag, X), HeadDamage);				
			}
			else
			{
				Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, __NFUN_213__(MomentumHitMag, X), BodyDamage);
			}			
		}
		else
		{
			// End:0x3EE
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				PercentUpBody = __NFUN_172__(__NFUN_175__(HitLocation.Z, Other.Location.Z), Other.CollisionHeight);
				// End:0x262
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2MoCapPawn(Other), none), P2Pawn(Other).bHasHead), P2Pawn(Other).bHeadCanComeOff), __NFUN_119__(P2MoCapPawn(Other).myHead, none)), __NFUN_177__(PercentUpBody, P2Pawn(Other).HEAD_RATIO_OF_FULL_HEIGHT)), __NFUN_176__(__NFUN_225__(__NFUN_216__(Instigator.Location, Other.Location)), float(P2MoCapPawn(Other).220))))
				{
					// End:0x209
					if(Other.__NFUN_303__('AWZombie'))
					{
						bZombieDamage = true;						
					}
					else
					{
						P2MoCapPawn(Other).ExplodeHead(HitLocation, __NFUN_213__(MomentumHitMag, X));
						// End:0x262
						if(__NFUN_151__(Pawn(Other).Health, 0))
						{
							DamageAmount = float(Pawn(Other).Health);
						}
					}
				}
				// End:0x298
				if(__NFUN_130__(__NFUN_129__(Other.__NFUN_303__('AWPerson')), __NFUN_129__(Other.__NFUN_303__('AWZombie'))))
				{
					bHeadDamage = true;
				}
				// End:0x2E3
				if(bZombieDamage)
				{
					Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, __NFUN_213__(MomentumHitMag, X), Class'Inventory.ShotGunBulletAmmoInv'.default.DamageTypeInflicted);					
				}
				else
				{
					// End:0x325
					if(bHeadDamage)
					{
						Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, __NFUN_213__(MomentumHitMag, X), HeadDamage);						
					}
					else
					{
						// End:0x3B8
						if(__NFUN_130__(__NFUN_130__(Other.__NFUN_303__('AWPerson'), __NFUN_129__(Other.__NFUN_303__('AWZombie'))), __NFUN_176__(__NFUN_225__(__NFUN_216__(Instigator.Location, Other.Location)), float(600))))
						{
							Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, __NFUN_213__(MomentumHitMag, X), BodyDamage);							
						}
						else
						{
							Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, __NFUN_213__(MomentumHitMag, X), DamageTypeInflicted);
						}
					}
				}
			}
		}
		// End:0x465
		if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Other, Owner)), __NFUN_119__(PeoplePart(Other), none)), __NFUN_119__(CowHeadProjectile(Other), none)))
		{
			// End:0x462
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
