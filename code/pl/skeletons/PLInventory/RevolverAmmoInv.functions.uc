// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.RevolverAmmoInv.ProcessExecutionTraceHit

function ProcessExecutionTraceHit()
{
	local @NULL W;

	bExecuting = true;
	ProcessTraceHit(W, Other, HitLocation, HitNormal, X, Y, Z);
	return;
}

// obj decompile PLInventory.RevolverAmmoInv.ProcessTraceHit

function ProcessTraceHit()
{
	local @NULL W;

	UseAmmoForShot();
	// End:0x13
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0x4B
	if(Other.bStatic)
	{
		__NFUN_278__(Class'FX.PistolBulletHitPack', W.Owner,, HitLocation, Rotator(HitNormal));		
	}
	else
	{
		bEnhancedMode = __NFUN_130__(P2GameInfoSingle(Level.Game).VerifySeqTime(), Pawn(Owner).Controller.bIsPlayer);
		// End:0x16E
		if(__NFUN_130__(__NFUN_119__(P2MoCapPawn(Other), none), P2MoCapPawn(Other).IsMPHeadshot(HitLocation)))
		{
			UseDamageType = DamageTypeInflicted;
			UseDamageAmount = AltDamageAmount;
			// End:0x16B
			if(__NFUN_132__(__NFUN_130__(bEnhancedMode, __NFUN_129__(RevolverWeapon(W).IsException(Pawn(Other)))), Other.__NFUN_303__('AWZombie')))
			{
				P2MoCapPawn(Other).Died(Instigator.Controller, UseDamageType, HitLocation);
				P2MoCapPawn(Other).ExplodeHead(HitLocation, vect(0.0000000, 0.0000000, 0.0000000));
			}			
		}
		else
		{
			// End:0x185
			if(bEnhancedMode)
			{
				UseDamageType = EnhancedDamageTypeInflicted;				
			}
			else
			{
				UseDamageType = DamageTypeInflicted;
			}
			UseDamageAmount = DamageAmount;
		}
		// End:0x1BE
		if(bExecuting)
		{
			UseDamageAmount = __NFUN_171__(UseDamageAmount, ExecutingDamageMultiplier);
			bExecuting = false;
		}
		Other.TakeDamage(int(UseDamageAmount), Pawn(Owner), HitLocation, __NFUN_213__(MomentumHitMag, X), UseDamageType);
		// End:0x2DE
		if(__NFUN_119__(P2MoCapPawn(Other), none))
		{
			// End:0x24A
			if(__NFUN_150__(int(P2MoCapPawn(Other).MyRace), int(7)))
			{
				Other.__NFUN_264__(FleshHit[__NFUN_167__(4)], 2,,, FleshRad, GetRandPitch());				
			}
			else
			{
				// End:0x294
				if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(7)))
				{
					Other.__NFUN_264__(BotHit[__NFUN_167__(BotHit.Length)], 2,,, FleshRad, GetRandPitch());					
				}
				else
				{
					// End:0x2DB
					if(__NFUN_154__(int(P2MoCapPawn(Other).MyRace), int(8)))
					{
						Other.__NFUN_264__(SkelHit[__NFUN_167__(SkelHit.Length)], 2,,, FleshRad, GetRandPitch());
					}
				}
			}			
		}
		else
		{
			// End:0x34B
			if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Other, Owner)), __NFUN_119__(PeoplePart(Other), none)), __NFUN_119__(CowHeadProjectile(Other), none)))
			{
				Other.__NFUN_264__(FleshHit[__NFUN_167__(4)], 2,,, FleshRad, GetRandPitch());				
			}
			else
			{
				__NFUN_278__(Class'FX.BulletSparkPack', W.Owner,, HitLocation, Rotator(HitNormal));
			}
		}
	}
	return;
}
