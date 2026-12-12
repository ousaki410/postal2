Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RifleProjectile.GenExplosion'
simulated function GenExplosion()
{
	local @NULL HitLocation;

	// End:0x78
	if(__NFUN_130__(__NFUN_119__(Other, none), Other.bStatic))
	{
		OrigLoc = HitLocation;
		WallHitPoint = __NFUN_216__(HitLocation, __NFUN_213__(float(50), HitNormal));
		// End:0x75
		if(__NFUN_114__(__NFUN_277__(HitLocation, HitNormal, WallHitPoint, HitLocation), none))
		{
			HitLocation = OrigLoc;
			WallHitPoint = OrigLoc;
		}		
	}
	else
	{
		WallHitPoint = HitLocation;
	}
	Exp = __NFUN_278__(Class'FX.RifleExplosion', GetMaker(),, __NFUN_215__(HitLocation, __NFUN_213__(ExploWallOut, HitNormal)));
	Exp.CheckForHitType(Other);
	Exp.ShakeCamera(Exp.ExplosionDamage);
	Exp.ForceLocation = WallHitPoint;
	__NFUN_279__();
	return;
}
