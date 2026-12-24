// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.VendACureProjectile.Flying.UpdateRotation

function UpdateRotation()
{
	__NFUN_299__(Rotator(Velocity));
	// End:0x3A
	if(__NFUN_119__(UrineProjectileTrail(SpitTrail), none))
	{
		UrineProjectileTrail(SpitTrail).UpdateLongStream(__NFUN_213__(LongStreamRatio, Velocity));
	}
	return;
}

// obj decompile PLPawns.VendACureProjectile.PrepVelocity

function PrepVelocity()
{
	local @NULL usevel;

	super(VomitProjectile).PrepVelocity(usevel);
	Acceleration = PhysicsVolume.Gravity;
	return;
}

// obj decompile PLPawns.VendACureProjectile.ProcessTouch

simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x67
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_114__(VendACurePawn(Other), none)), __NFUN_151__(Pawn(Other).Health, 0)))
	{
		GenExplosion(HitLocation, __NFUN_226__(__NFUN_216__(HitLocation, Other.Location)), Other);		
	}
	else
	{
		// End:0x95
		if(Other.bStatic)
		{
			GenExplosion(Location, vect(0.0000000, 0.0000000, 1.0000000), none);			
		}
		else
		{
			Other.Bump(self);
		}
	}
	return;
}
