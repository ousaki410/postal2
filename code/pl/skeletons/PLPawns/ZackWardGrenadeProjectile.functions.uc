// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.ZackWardGrenadeProjectile.BounceRecoil

simulated function BounceRecoil()
{
	local @NULL HitNormal;

	// End:0x15
	if(__NFUN_155__(int(Physics), int(6)))
	{
		__NFUN_3970__(6);
	}
	addvec = __NFUN_212__(__NFUN_252__(), 0.0500000);
	// End:0x4D
	if(__NFUN_176__(addvec.Z, float(0)))
	{
		addvec.Z = __NFUN_169__(addvec.Z);
	}
	__NFUN_223__(HitNormal, addvec);
	// End:0x9A
	if(bFirstBounce)
	{
		Velocity = __NFUN_213__(FirstBounceVelDampen, __NFUN_216__(Velocity, __NFUN_212__(__NFUN_213__(float(2), HitNormal), __NFUN_219__(Velocity, HitNormal))));
		bFirstBounce = false;		
	}
	else
	{
		Velocity = __NFUN_213__(VelDampen, __NFUN_216__(Velocity, __NFUN_212__(__NFUN_213__(float(2), HitNormal), __NFUN_219__(Velocity, HitNormal))));
	}
	StartSpinMag = __NFUN_171__(RotDampen, StartSpinMag);
	RandSpin(StartSpinMag);
	return;
}
