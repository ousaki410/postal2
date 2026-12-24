// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.SuperChampFireballExplosion.MyCheckHurtRadius

simulated function MyCheckHurtRadius()
{
	local float DamageAmount;

	// End:0x51
	if(__NFUN_130__(__NFUN_119__(Instigator.Controller, none), __NFUN_119__(LambController(Instigator.Controller), none)))
	{
		Hero = LambController(Instigator.Controller).Hero;
	}
	HurtRadiusEX(DamageAmount, DamageRadius, DamageType, MomMag, HitLocation,,, true, true, Hero,, true);
	return;
}
