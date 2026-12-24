// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.RevolverMuzzleSmoke.Rise.BeginState

function BeginState()
{
	SizeChange = __NFUN_172__(__NFUN_169__(__NFUN_171__(float(2), Emitters[0].StartSizeRange.X.Max)), __NFUN_174__(LifeSpan, float(1)));
	return;
}

// obj decompile PLInventory.RevolverMuzzleSmoke.Rise.Tick

function Tick()
{
	local float DeltaTime;

	__NFUN_184__(Emitters[0].StartSizeRange.X.Max, __NFUN_171__(SizeChange, DeltaTime));
	__NFUN_184__(Emitters[0].StartSizeRange.X.Min, __NFUN_171__(SizeChange, DeltaTime));
	return;
}
