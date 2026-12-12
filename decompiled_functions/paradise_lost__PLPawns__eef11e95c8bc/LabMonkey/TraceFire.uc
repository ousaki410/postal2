Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.LabMonkey.TraceFire'
function TraceFire()
{
	local @NULL Enemy;

	// End:0x35
	if(__NFUN_119__(CatPawn(Enemy), none))
	{
		ProcessTraceHit(Enemy, Enemy.Location, HitNormal, X);
		return;
	}
	StartTrace = __NFUN_215__(PistolBolton.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(GetViewRotation(), PistolFireOffset));
	ShootRotation = Rotator(__NFUN_216__(__NFUN_215__(Enemy.Location, Enemy.EyePosition()), StartTrace));
	__NFUN_229__(ShootRotation, X, Y, Z);
	EndTrace = __NFUN_215__(__NFUN_215__(StartTrace, __NFUN_212__(__NFUN_213__(__NFUN_171__(PistolAccuracy, __NFUN_175__(__NFUN_195__(), 0.5000000)), Y), float(1000))), __NFUN_212__(__NFUN_213__(__NFUN_171__(PistolAccuracy, __NFUN_175__(__NFUN_195__(), 0.5000000)), Z), float(1000)));
	X = Vector(ShootRotation);
	__NFUN_223__(EndTrace, __NFUN_213__(PistolTraceDist, X));
	// End:0x1A8
	foreach __NFUN_309__(Class'Engine.Actor', Other, HitLocation, HitNormal, EndTrace, StartTrace)
	{
		// End:0x1A7
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_114__(LabMonkey(Other), none), __NFUN_114__(Trigger(Other), none)), __NFUN_114__(DoorBufferPoint(Other), none)), __NFUN_119__(Other, LabMonkeyController.PostalDude)))
		{
			ProcessTraceHit(Other, HitLocation, HitNormal, X);
			// End:0x1A8
			break;
		}		
	}	
	// End:0x254
	if(P2GameInfo(Level.Game).bShowTracers)
	{
		usev = __NFUN_216__(HitLocation, StartTrace);
		// End:0x254
		if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
		{
			bullt = __NFUN_278__(Class'Postal2Game.BulletTracer', Owner,, __NFUN_214__(__NFUN_215__(HitLocation, StartTrace), float(2)));
			bullt.SetDirection(__NFUN_226__(usev), __NFUN_225__(usev));
		}
	}
	// End:0x294
	if(__NFUN_130__(__NFUN_119__(P2Player(Controller), none), __NFUN_119__(FPSPawn(Other), none)))
	{
		P2Player(Controller).Enemy = FPSPawn(Other);
	}
	// End:0x391
	if(__NFUN_119__(Controller, none))
	{
		markerpos = Location;
		markerpos2 = HitLocation;
		secondary = true;
		// End:0x2F6
		if(__NFUN_119__(ShotMarkerMade, none))
		{
			ShotMarkerMade.static.NotifyControllersStatic(Level, ShotMarkerMade, self, self, ShotMarkerMade.default.CollisionRadius, markerpos);
		}
		// End:0x34D
		if(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), __NFUN_119__(PawnHitMarkerMade, none)))
		{
			PawnHitMarkerMade.static.NotifyControllersStatic(Level, PawnHitMarkerMade, self, FPSPawn(Other), PawnHitMarkerMade.default.CollisionRadius, markerpos2);			
		}
		else
		{
			// End:0x391
			if(__NFUN_130__(secondary, __NFUN_119__(BulletHitMarkerMade, none)))
			{
				BulletHitMarkerMade.static.NotifyControllersStatic(Level, BulletHitMarkerMade, self, none, BulletHitMarkerMade.default.CollisionRadius, markerpos2);
			}
		}
	}
	return;
}
