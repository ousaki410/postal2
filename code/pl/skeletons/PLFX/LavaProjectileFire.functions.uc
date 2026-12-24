// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.LavaProjectileFire.SetPawns

function SetPawns()
{
	local @NULL CheckP;

	SetupLifetime(__NFUN_172__(default.LifeSpan, 2.5000000));
	Damage = __NFUN_171__(2.5000000, default.Damage);
	Health = 10.0000000;
	Instigator = Doer;
	return;
}

// obj decompile PLFX.LavaProjectileFire.Tick

event Tick()
{
	local float dt;

	super(FireEmitter).Tick(dt);
	return;
}
