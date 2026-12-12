Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.VomitProjectile.GenExplosion'
simulated function GenExplosion()
{
	local @NULL HitLocation;

	// End:0x12D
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
		Exp.ForceLocation = WallHitPoint;
		checkpoint = __NFUN_215__(HitLocation, __NFUN_213__(float(100), __NFUN_226__(Velocity)));
		stpt = HitLocation;
		HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, stpt, true);
		// End:0x12D
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bStatic), __NFUN_119__(splatmakerclass, none)))
		{
			__NFUN_278__(splatmakerclass, self,, HitLocation, Rotator(HitNormal));
		}
	}
	__NFUN_279__();
	return;
}
