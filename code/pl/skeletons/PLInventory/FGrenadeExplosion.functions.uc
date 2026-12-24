// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.FGrenadeExplosion.CheckFlashbangRadius

simulated function CheckFlashbangRadius()
{
	local float DamageAmount;

	// End:0x24A
	foreach __NFUN_321__(Class'Engine.Actor', Victims, DamageRadius, HitLocation)
	{
		// End:0x249
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(Victims.bHidden), __NFUN_119__(Victims, self)), __NFUN_154__(int(Victims.Role), int(ROLE_Authority))))
		{
			// End:0xB5
			if(__NFUN_130__(__NFUN_119__(Pawn(Victims), none), __NFUN_119__(PlayerController(Pawn(Victims).Controller), none)))
			{
				// End:0xAA
				if(__NFUN_548__(Victims.Location, Location))
				{
					bDoHurt = true;					
				}
				else
				{
					bDoHurt = false;
				}				
			}
			else
			{
				bDoHurt = true;
			}
			// End:0xDF
			if(__NFUN_130__(bIgnoreInstigator, __NFUN_114__(Victims, Instigator)))
			{
				bDoHurt = false;
			}
			// End:0x249
			if(bDoHurt)
			{
				// End:0x116
				if(__NFUN_119__(Pawn(Victims), none))
				{
					OldHealth = float(Pawn(Victims).Health);					
				}
				else
				{
					OldHealth = 0.0000000;
				}
				Dir = __NFUN_216__(Victims.Location, HitLocation);
				Dist = __NFUN_245__(1.0000000, __NFUN_225__(Dir));
				Dir = __NFUN_214__(Dir, Dist);
				damageScale = __NFUN_175__(1.0000000, __NFUN_245__(0.0000000, __NFUN_172__(__NFUN_175__(Dist, Victims.CollisionRadius), DamageRadius)));
				Momentum = __NFUN_213__(__NFUN_171__(damageScale, MomMag), Dir);
				// End:0x1E1
				if(__NFUN_177__(Dir.Z, float(0)))
				{
					__NFUN_184__(Momentum.Z, __NFUN_171__(MomMag, __NFUN_175__(float(1), __NFUN_172__(Dist, DamageRadius))));
				}
				Victims.TakeDamage(int(__NFUN_171__(damageScale, DamageAmount)), Instigator, __NFUN_216__(Victims.Location, __NFUN_213__(__NFUN_171__(0.5000000, __NFUN_174__(Victims.CollisionHeight, Victims.CollisionRadius)), Dir)), Momentum, DamageType);
			}
		}		
	}	
	return;
}
