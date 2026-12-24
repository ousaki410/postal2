// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.ObeseBitchStalactiteProjectile.AddRelativeVelocity

function AddRelativeVelocity()
{
	local @NULL OwnerVel;

	return;
}

// obj decompile PLPawns.ObeseBitchStalactiteProjectile.BlowUp

simulated function BlowUp()
{
	local @NULL HitLocation;

	return;
}

// obj decompile PLPawns.ObeseBitchStalactiteProjectile.BounceRecoil

simulated function BounceRecoil()
{
	local @NULL HitNormal;

	return;
}

// obj decompile PLPawns.ObeseBitchStalactiteProjectile.GenExplosion

simulated function GenExplosion()
{
	local @NULL HitLocation;

	// End:0x1A
	if(__NFUN_119__(RockExplosionClass, none))
	{
		__NFUN_278__(RockExplosionClass,,, HitLocation);
	}
	__NFUN_279__();
	return;
}

// obj decompile PLPawns.ObeseBitchStalactiteProjectile.HitWall

simulated function HitWall()
{
	local @NULL HitNormal;

	GenExplosion(Location, HitNormal, Wall);
	return;
}

// obj decompile PLPawns.ObeseBitchStalactiteProjectile.InitializeFallVelocity

function InitializeFallVelocity()
{
	local @NULL InitialRotation;

	Velocity.Z = __NFUN_169__(__NFUN_186__(FallVelocity));
	InitialRotation = Rotation;
	InitialRotation.Yaw = int(__NFUN_171__(__NFUN_195__(), 65535.0000000));
	__NFUN_299__(InitialRotation);
	return;
}

// obj decompile PLPawns.ObeseBitchStalactiteProjectile.ProcessTouch

simulated function ProcessTouch()
{
	local @NULL Other;

	GenExplosion(HitLocation, vect(0.0000000, 0.0000000, 1.0000000), none);
	return;
}
