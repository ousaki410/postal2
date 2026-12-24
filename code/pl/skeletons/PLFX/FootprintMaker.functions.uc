// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.FootprintMaker.MakeMoreEffects

simulated function MakeMoreEffects()
{
	local @NULL newRot;

	// End:0xE7
	if(__NFUN_119__(mysplatclass, none))
	{
		TraceStart = Location;
		TraceEnd = __NFUN_215__(TraceStart, vect(0.0000000, 0.0000000, -99999.0000000));
		// End:0xE7
		if(__NFUN_119__(__NFUN_277__(HitLocation, HitNormal, TraceEnd, TraceStart), none))
		{
			newRot = Rotator(HitNormal);
			newRot.Yaw = int(__NFUN_174__(float(Rotation.Yaw), YawDiff));
			__NFUN_162__(newRot.Pitch, 32768);
			XAxis = Rotation;
			__NFUN_161__(XAxis.Yaw, 16384);
			newloc = Location;
			__NFUN_223__(newloc, __NFUN_212__(__NFUN_226__(Vector(XAxis)), XDiff));
			Spawned = __NFUN_278__(mysplatclass, Owner,, newloc, newRot);
		}
	}
	return;
}
