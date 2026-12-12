Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.ProjectileFire'
function ProjectileFire()
{
	local @NULL markerpos;

	Owner.__NFUN_512__(1.0000000);
	__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
	Start = GetFireStart(X, Y, Z);
	AdjustedAim = Instigator.AdjustAim(AmmoType, Start, int(aimerror));
	AmmoType.SpawnProjectile(Start, AdjustedAim);
	// End:0x11F
	if(__NFUN_130__(__NFUN_130__(__NFUN_153__(ShotCount, ShotCountMaxForNotify), __NFUN_119__(Instigator.Controller, none)), __NFUN_119__(ShotMarkerMade, none)))
	{
		__NFUN_162__(ShotCount, ShotCountMaxForNotify);
		markerpos = Instigator.Location;
		// End:0x11F
		if(__NFUN_119__(ShotMarkerMade, none))
		{
			ShotMarkerMade.static.NotifyControllersStatic(Level, ShotMarkerMade, FPSPawn(Instigator), none, ShotMarkerMade.default.CollisionRadius, markerpos);
		}
	}
	return;
}
