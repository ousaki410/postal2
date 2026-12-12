Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedMinigun.TraceFire'
function TraceFire()
{
	local int Mode;

	// End:0x22
	if(bNPCMountedWeaponUser)
	{
		Accuracy = FiringModes[Mode].NPCAccuracy;		
	}
	else
	{
		Accuracy = FiringModes[Mode].Accuracy;
	}
	__NFUN_229__(AimRotation, X, Y, Z);
	StartTrace = __NFUN_215__(Location, Class'Postal2Extras.P2EMath'.static.GetOffset(AimRotation, FiringModes[Mode].FireOffset));
	EndTrace = __NFUN_215__(__NFUN_215__(StartTrace, __NFUN_212__(__NFUN_213__(__NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000)), Y), float(1000))), __NFUN_212__(__NFUN_213__(__NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000)), Z), float(1000)));
	X = Vector(AimRotation);
	__NFUN_223__(EndTrace, __NFUN_213__(FiringModes[Mode].TraceDist, X));
	Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
	ProcessTraceHit(Mode, Other, HitLocation, HitNormal, X);
	// End:0x1CF
	if(__NFUN_130__(P2GameInfo(Level.Game).bShowTracers, __NFUN_119__(TracerEmitter, none)))
	{
		// End:0x1A0
		if(__NFUN_119__(Other, none))
		{
			usev = __NFUN_216__(HitLocation, StartTrace);
			TracerEmitter.SetDirection(__NFUN_226__(usev), __NFUN_225__(usev));			
		}
		else
		{
			usev = __NFUN_216__(EndTrace, StartTrace);
			TracerEmitter.SetDirection(__NFUN_226__(usev), __NFUN_225__(usev));
		}
	}
	// End:0x221
	if(__NFUN_130__(__NFUN_119__(P2Player(MountedWeaponUser.Controller), none), __NFUN_119__(FPSPawn(Other), none)))
	{
		P2Player(MountedWeaponUser.Controller).Enemy = FPSPawn(Other);
	}
	// End:0x354
	if(__NFUN_119__(MountedWeaponUser.Controller, none))
	{
		markerpos = MountedWeaponUser.Location;
		markerpos2 = HitLocation;
		secondary = true;
		// End:0x2A7
		if(__NFUN_119__(ShotMarkerMade, none))
		{
			ShotMarkerMade.static.NotifyControllersStatic(Level, ShotMarkerMade, FPSPawn(MountedWeaponUser), FPSPawn(MountedWeaponUser), ShotMarkerMade.default.CollisionRadius, markerpos);
		}
		// End:0x307
		if(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), __NFUN_119__(PawnHitMarkerMade, none)))
		{
			PawnHitMarkerMade.static.NotifyControllersStatic(Level, PawnHitMarkerMade, FPSPawn(MountedWeaponUser), FPSPawn(Other), PawnHitMarkerMade.default.CollisionRadius, markerpos2);			
		}
		else
		{
			// End:0x354
			if(__NFUN_130__(secondary, __NFUN_119__(BulletHitMarkerMade, none)))
			{
				BulletHitMarkerMade.static.NotifyControllersStatic(Level, BulletHitMarkerMade, FPSPawn(MountedWeaponUser), none, BulletHitMarkerMade.default.CollisionRadius, markerpos2);
			}
		}
	}
	return;
}
