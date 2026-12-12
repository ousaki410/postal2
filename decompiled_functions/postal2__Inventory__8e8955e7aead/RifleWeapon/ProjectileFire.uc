Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RifleWeapon.ProjectileFire'
function ProjectileFire()
{
	local @NULL markerpos;

	// End:0x12
	if(__NFUN_154__(CatOnGun, 1))
	{
		__NFUN_166__(CatAmmoLeft);
	}
	Owner.__NFUN_512__(1.0000000);
	__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
	StartTrace = GetFireStart(X, Y, Z);
	AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
	EndTrace = __NFUN_215__(__NFUN_215__(StartTrace, __NFUN_212__(__NFUN_213__(__NFUN_171__(TraceAccuracy, __NFUN_175__(__NFUN_195__(), 0.5000000)), Y), float(1000))), __NFUN_212__(__NFUN_213__(__NFUN_171__(TraceAccuracy, __NFUN_175__(__NFUN_195__(), 0.5000000)), Z), float(1000)));
	X = Vector(AdjustedAim);
	__NFUN_223__(EndTrace, __NFUN_213__(TraceDist, X));
	// End:0x12E
	if(__NFUN_154__(CatOnGun, 1))
	{
		RifleAmmoInv(AmmoType).SpawnSilentRifleProjectile(StartTrace, __NFUN_226__(__NFUN_216__(EndTrace, StartTrace)));		
	}
	else
	{
		RifleAmmoInv(AmmoType).SpawnRifleProjectile(StartTrace, __NFUN_226__(__NFUN_216__(EndTrace, StartTrace)));
	}
	// End:0x1E9
	if(__NFUN_130__(__NFUN_130__(__NFUN_153__(ShotCount, ShotCountMaxForNotify), __NFUN_119__(Instigator.Controller, none)), __NFUN_119__(ShotMarkerMade, none)))
	{
		__NFUN_162__(ShotCount, ShotCountMaxForNotify);
		markerpos = Instigator.Location;
		// End:0x1E9
		if(__NFUN_119__(ShotMarkerMade, none))
		{
			ShotMarkerMade.static.NotifyControllersStatic(Level, ShotMarkerMade, FPSPawn(Instigator), none, ShotMarkerMade.default.CollisionRadius, markerpos);
		}
	}
	return;
}
