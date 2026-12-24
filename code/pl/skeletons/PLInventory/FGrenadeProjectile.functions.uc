// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.FGrenadeProjectile.GenExplosion

simulated function GenExplosion()
{
	local @NULL HitLocation;

	// End:0xC5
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
		Exp = __NFUN_278__(Class'PLInventory.FGrenadeExplosion', GetMaker(),, __NFUN_215__(HitLocation, __NFUN_213__(ExploWallOut, HitNormal)));
		Exp.ShakeCamera(Exp.ExplosionDamage);
		Exp.ForceLocation = WallHitPoint;
	}
	__NFUN_279__();
	return;
}

// obj decompile PLInventory.FGrenadeProjectile.PreBeginPlay

simulated function PreBeginPlay()
{
	super(Actor).PreBeginPlay();
	P2AmmoInv(Pawn(Owner).Weapon.AmmoType).UseAmmoForShot();
	return;
}
