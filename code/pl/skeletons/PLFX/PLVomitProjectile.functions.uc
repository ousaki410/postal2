// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.PLVomitProjectile.GenExplosion

simulated function GenExplosion()
{
	local @NULL HitLocation;

	// End:0x14C
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		// End:0x61
		if(__NFUN_130__(__NFUN_119__(Other, none), Other.bStatic))
		{
			WallHitPoint = __NFUN_216__(HitLocation, __NFUN_213__(float(50), HitNormal));
			__NFUN_277__(HitLocation, HitNormal, WallHitPoint, HitLocation);			
		}
		else
		{
			WallHitPoint = HitLocation;
		}
		Exp = __NFUN_278__(explclass, GetMaker(),, __NFUN_215__(HitLocation, __NFUN_213__(ExploWallOut, HitNormal)));
		// End:0xC7
		if(__NFUN_119__(Exp, none))
		{
			Exp.ExplosionDamage = usedamage;
			Exp.ForceLocation = WallHitPoint;
		}
		checkpoint = __NFUN_215__(HitLocation, __NFUN_213__(float(100), __NFUN_226__(Velocity)));
		stpt = HitLocation;
		HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, stpt, true);
		// End:0x14C
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bStatic), __NFUN_119__(splatmakerclass, none)))
		{
			__NFUN_278__(splatmakerclass, self,, HitLocation, Rotator(HitNormal));
		}
	}
	__NFUN_279__();
	return;
}

// obj decompile PLFX.PLVomitProjectile.GenFlyingExplosion

simulated function GenFlyingExplosion()
{
	local @NULL HitLocation;

	// End:0x8A
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		Exp = VomitExplosion(__NFUN_278__(explflyclass, GetMaker(),, __NFUN_215__(HitLocation, __NFUN_213__(ExploWallOut, HitNormal))));
		// End:0x8A
		if(__NFUN_119__(Exp, none))
		{
			Exp.ExplosionDamage = usedamage;
			Exp.AddVelocity(__NFUN_214__(Velocity, float(2)));
			Exp.ForceLocation = HitLocation;
		}
	}
	__NFUN_279__();
	return;
}

// obj decompile PLFX.PLVomitProjectile.SetupThrown

function SetupThrown()
{
	local @NULL usevel;

	usedamage = DamageAmount;
	PrepVelocity(usevel);
	return;
}
