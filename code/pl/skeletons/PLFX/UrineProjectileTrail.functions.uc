// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.UrineProjectileTrail.UpdateLongStream

function UpdateLongStream()
{
	local @NULL Vel;

	// End:0x115
	if(__NFUN_151__(Emitters.Length, 2))
	{
		Emitters[2].StartVelocityRange.X.Max = __NFUN_174__(Vel.X, float(5));
		Emitters[2].StartVelocityRange.X.Min = __NFUN_175__(Vel.X, float(5));
		Emitters[2].StartVelocityRange.Y.Max = __NFUN_174__(Vel.Y, float(5));
		Emitters[2].StartVelocityRange.Y.Min = __NFUN_175__(Vel.Y, float(5));
		Emitters[2].StartVelocityRange.Z.Max = __NFUN_174__(Vel.Z, float(5));
		Emitters[2].StartVelocityRange.Z.Min = __NFUN_175__(Vel.Z, float(5));
	}
	return;
}
