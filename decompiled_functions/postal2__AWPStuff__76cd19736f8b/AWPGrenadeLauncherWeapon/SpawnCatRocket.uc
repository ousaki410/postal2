Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.AWPGrenadeLauncherWeapon.SpawnCatRocket'
function SpawnCatRocket()
{
	local @NULL Instigator;

	catr = __NFUN_278__(CatRocketClass, Instigator,, StartLoc, StartRot);
	// End:0x10E
	if(__NFUN_119__(catr, none))
	{
		catr.Instigator = Instigator;
		catr.AddRelativeVelocity(Instigator.Velocity);
		__NFUN_165__(ShotCount);
		P2AmmoInv(AmmoType).UseAmmoForShot(1.0000000);
		// End:0x10E
		if(__NFUN_130__(__NFUN_130__(__NFUN_153__(ShotCount, ShotCountMaxForNotify), __NFUN_119__(Instigator.Controller, none)), __NFUN_119__(ShotMarkerMade, none)))
		{
			__NFUN_162__(ShotCount, ShotCountMaxForNotify);
			markerpos = Instigator.Location;
			// End:0x10E
			if(__NFUN_119__(ShotMarkerMade, none))
			{
				ShotMarkerMade.static.NotifyControllersStatic(Level, ShotMarkerMade, FPSPawn(Instigator), none, ShotMarkerMade.default.CollisionRadius, markerpos);
			}
		}
	}
	return;
}
