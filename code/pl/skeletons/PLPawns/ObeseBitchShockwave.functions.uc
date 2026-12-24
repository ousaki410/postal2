// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.ObeseBitchShockwave.InitializeShockwave

function InitializeShockwave()
{
	local @NULL Dir;

	Velocity = __NFUN_213__(ShockwaveSpeed, __NFUN_226__(Dir));
	// End:0x28
	if(__NFUN_119__(ShockwaveExplosionClass, none))
	{
		__NFUN_280__(ShockwaveExplosionInterval, true);
	}
	return;
}

// obj decompile PLPawns.ObeseBitchShockwave.Timer

function Timer()
{
	local @NULL HitLocation;

	StartTrace = Location;
	EndTrace = __NFUN_215__(StartTrace, vect(0.0000000, 0.0000000, -1000.0000000));
	Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
	// End:0x79
	if(__NFUN_119__(Other, none))
	{
		ExplosionLocation = HitLocation;
		__NFUN_184__(ExplosionLocation.Z, ShockwaveExplosionZOffset);
		__NFUN_278__(ShockwaveExplosionClass,,, ExplosionLocation);
	}
	return;
}
