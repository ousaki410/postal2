// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.MountedWeaponHitSmoke.FitToNormal

simulated function FitToNormal()
{
	local @NULL HNormal;

	__NFUN_184__(Emitters[0].StartVelocityRange.X.Max, __NFUN_171__(HNormal.X, VelMax));
	__NFUN_184__(Emitters[0].StartVelocityRange.Y.Max, __NFUN_171__(HNormal.Y, VelMax));
	__NFUN_184__(Emitters[0].StartVelocityRange.Z.Max, __NFUN_171__(HNormal.Z, VelMax));
	Emitters[0].VelocityLossRange.X.Max = __NFUN_186__(__NFUN_171__(HNormal.X, velloss));
	Emitters[0].VelocityLossRange.X.Min = Emitters[0].VelocityLossRange.X.Max;
	Emitters[0].VelocityLossRange.Y.Max = __NFUN_186__(__NFUN_171__(HNormal.Y, velloss));
	Emitters[0].VelocityLossRange.Y.Min = Emitters[0].VelocityLossRange.Y.Max;
	Emitters[0].VelocityLossRange.Z.Max = __NFUN_186__(__NFUN_171__(HNormal.Z, velloss));
	Emitters[0].VelocityLossRange.Z.Min = Emitters[0].VelocityLossRange.Z.Max;
	return;
}

// obj decompile PLFX.MountedWeaponHitSmoke.RandomizeStart

simulated function RandomizeStart()
{
	Emitters[0].LifetimeRange.Max = __NFUN_172__(__NFUN_174__(__NFUN_171__(timemax, __NFUN_195__()), timediv), timediv);
	Emitters[0].LifetimeRange.Min = __NFUN_171__(Emitters[0].LifetimeRange.Max, timeminratio);
	return;
}

// obj decompile PLFX.MountedWeaponHitSmoke.SpawnParticle

function SpawnParticle()
{
	local int Index;

	RandomizeStart();
	super.SpawnParticle(Index, Amount);
	return;
}
