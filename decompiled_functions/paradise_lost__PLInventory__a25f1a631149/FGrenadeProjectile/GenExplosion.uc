Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.FGrenadeProjectile.GenExplosion'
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
