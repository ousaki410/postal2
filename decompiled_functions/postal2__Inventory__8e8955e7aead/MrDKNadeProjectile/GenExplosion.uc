Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MrDKNadeProjectile.GenExplosion'
simulated function GenExplosion()
{
	local @NULL HitLocation;

	// End:0xD9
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
		Exp = __NFUN_278__(Class'Inventory.MrDKNadeExplosion', GetMaker(),, __NFUN_215__(HitLocation, __NFUN_213__(ExploWallOut, HitNormal)));
		Exp.CheckForHitType(Other);
		Exp.ShakeCamera(Exp.ExplosionDamage);
		Exp.ForceLocation = WallHitPoint;
	}
	__NFUN_279__();
	return;
}
