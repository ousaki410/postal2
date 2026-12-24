// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.MountedWeaponHitDirtClods.FitToNormal

simulated function FitToNormal()
{
	local @NULL HNormal;

	__NFUN_184__(Emitters[0].StartVelocityRange.X.Max, __NFUN_171__(HNormal.X, float(280)));
	__NFUN_184__(Emitters[0].StartVelocityRange.Y.Max, __NFUN_171__(HNormal.Y, float(280)));
	__NFUN_184__(Emitters[0].StartVelocityRange.Z.Max, __NFUN_171__(HNormal.Z, float(280)));
	__NFUN_184__(Emitters[0].StartVelocityRange.X.Min, __NFUN_171__(HNormal.X, float(280)));
	__NFUN_184__(Emitters[0].StartVelocityRange.Y.Min, __NFUN_171__(HNormal.Y, float(280)));
	__NFUN_184__(Emitters[0].StartVelocityRange.Z.Min, __NFUN_171__(HNormal.Z, float(280)));
	return;
}

// obj decompile PLFX.MountedWeaponHitDirtClods.SpawnParticle

function SpawnParticle()
{
	local int Index;

	super.SpawnParticle(Index, Amount);
	return;
}
