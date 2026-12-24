// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.MonsterBitchRockExplosion.Exploding.MakeBall

function MakeBall()
{
	local @NULL fp;

	fp = __NFUN_278__(ballclass,,, BallPoint);
	return;
}

// obj decompile PLFX.MonsterBitchRockExplosion.Exploding.MakeBase

function MakeBase()
{
	local @NULL Loc;

	// End:0x52
	if(__NFUN_130__(__NFUN_177__(UseNormal.Z, 0.8000000), __NFUN_119__(puddclass, none)))
	{
		Loc = __NFUN_215__(__NFUN_213__(float(2), UseNormal), Location);
		fr = __NFUN_278__(Class'FX.DynamicFireStarterRing', Owner,, Loc);
	}
	return;
}

// obj decompile PLFX.MonsterBitchRockExplosion.Exploding.MakePillar

function MakePillar()
{
	local @NULL fp;

	Loc = __NFUN_215__(__NFUN_213__(float(2), UseNormal), Location);
	fp = __NFUN_278__(pillclass,,, Loc);
	fp.CheckCeiling(UseNormal);
	BallPoint = fp.Location;
	__NFUN_184__(BallPoint.Z, fp.BallHeight);
	return;
}

// obj decompile PLFX.MonsterBitchRockExplosion.SetupExp

simulated function SetupExp()
{
	local @NULL HitNormal;

	UseNormal = HitNormal;
	ImpactActor = Other;
	return;
}
