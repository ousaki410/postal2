// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.PropExplosion.PostBeginPlay

event PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	__NFUN_264__(ExplosionSound,,,,, GetRandPitch());
	return;
}
