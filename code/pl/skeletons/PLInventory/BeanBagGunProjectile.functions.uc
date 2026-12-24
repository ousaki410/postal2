// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.BeanBagGunProjectile.Destroyed

simulated function Destroyed()
{
	super.Destroyed();
	return;
}

// obj decompile PLInventory.BeanBagGunProjectile.GenExplosion

simulated function GenExplosion()
{
	local @NULL HitLocation;

	// End:0x6B
	if(__NFUN_130__(__NFUN_119__(Other, none), Other.bStatic))
	{
		OrigLoc = HitLocation;
		WallHitPoint = HitLocation;
		// End:0x68
		if(__NFUN_114__(__NFUN_277__(HitLocation, HitNormal, WallHitPoint, HitLocation), none))
		{
			HitLocation = OrigLoc;
			WallHitPoint = OrigLoc;
		}		
	}
	else
	{
		WallHitPoint = HitLocation;
	}
	__NFUN_231__(__NFUN_168__(__NFUN_168__(string(self), "play"), string(ScissorsWallStick)));
	__NFUN_278__(HitEffect,,, __NFUN_215__(HitLocation, __NFUN_213__(ExploWallOut, HitNormal))).__NFUN_264__(ScissorsWallStick,,,, TransientSoundRadius, GetRandPitch());
	__NFUN_279__();
	return;
}

// obj decompile PLInventory.BeanBagGunProjectile.PostBeginPlay

simulated function PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	// End:0x69
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()), Instigator.Controller.bIsPlayer))
	{
		__NFUN_182__(speed, float(2));
	}
	// End:0x9D
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		Velocity = GetThrownVelocity(Instigator, Rotation, 0.4000000);
	}
	UpdateRotation();
	__NFUN_280__(0.2000000, true);
	return;
}

// obj decompile PLInventory.BeanBagGunProjectile.ProcessTouch

simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x1E7
	if(__NFUN_129__(RelatedToMe(Pawn(Other))))
	{
		// End:0x38
		if(__NFUN_119__(Window(Other), none))
		{
			Other.Bump(self);			
		}
		else
		{
			// End:0x11A
			if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), bBounce))
			{
				// End:0xA2
				if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
				{
					Other.TakeDamage(int(Damage), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);					
				}
				else
				{
					Other.TakeDamage(int(DamageMP), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
				}
				__NFUN_231__(__NFUN_168__(__NFUN_168__(string(self), "play"), string(ScissorsBodyStick)));
				__NFUN_278__(HitEffect,,, HitLocation).__NFUN_264__(ScissorsBodyStick,,,, TransientSoundRadius, GetRandPitch());
				__NFUN_279__();				
			}
			else
			{
				// End:0x1A5
				if(bBounce)
				{
					// End:0x172
					if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
					{
						Other.TakeDamage(int(Damage), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);						
					}
					else
					{
						Other.TakeDamage(int(DamageMP), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
					}
				}
				__NFUN_231__(__NFUN_168__(__NFUN_168__(string(self), "play"), string(ScissorsWallStick)));
				__NFUN_278__(HitEffect,,, HitLocation).__NFUN_264__(ScissorsWallStick,,,, TransientSoundRadius, GetRandPitch());
				__NFUN_279__();
			}
		}
	}
	return;
}

// obj decompile PLInventory.BeanBagGunProjectile.Timer

function Timer()
{
	UpdateRotation();
	return;
}

// obj decompile PLInventory.BeanBagGunProjectile.UpdateRotation

simulated function UpdateRotation()
{
	local @NULL Vel;

	__NFUN_299__(Rotator(__NFUN_211__(Velocity)));
	return;
}
