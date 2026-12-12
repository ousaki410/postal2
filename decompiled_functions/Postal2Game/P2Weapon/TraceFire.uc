Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.TraceFire'
function TraceFire()
{
	local float Accuracy;

	Owner.__NFUN_512__(1.0000000);
	__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
	StartTrace = GetFireStart(X, Y, Z);
	AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
	EndTrace = __NFUN_215__(__NFUN_215__(StartTrace, __NFUN_212__(__NFUN_213__(__NFUN_174__(YOffset, __NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000))), Y), float(1000))), __NFUN_212__(__NFUN_213__(__NFUN_174__(ZOffset, __NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000))), Z), float(1000)));
	X = Vector(AdjustedAim);
	__NFUN_223__(EndTrace, __NFUN_213__(TraceDist, X));
	EndTracePerfect = __NFUN_215__(StartTrace, __NFUN_213__(TraceDist, X));
	Other = __NFUN_277__(LastHitLocation, HitNormal, EndTrace, StartTrace, true);
	// End:0x21A
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bAllowAimAssist, __NFUN_132__(__NFUN_114__(Other, none), Other.bStatic)), __NFUN_154__(int(Level.NetMode), int(NM_Standalone))), __NFUN_176__(Level.Game.AutoAim, float(1))), __NFUN_119__(Owner, none)), __NFUN_119__(Pawn(Owner), none)), __NFUN_119__(Pawn(Owner).Controller, none)), Pawn(Owner).Controller.bIsPlayer))
	{
		AimAssistHit = GetAssistedAimTarget(StartTrace, TraceDist);
		// End:0x21A
		if(__NFUN_119__(AimAssistHit, none))
		{
			Other = AimAssistHit;
		}
	}
	AmmoType.ProcessTraceHit(self, Other, LastHitLocation, HitNormal, X, Y, Z);
	__NFUN_165__(ShotCount);
	// End:0x2FA
	if(P2GameInfo(Level.Game).bShowTracers)
	{
		usev = __NFUN_216__(LastHitLocation, StartTrace);
		// End:0x2FA
		if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
		{
			bullt = __NFUN_278__(Class'Postal2Game.BulletTracer', Owner,, __NFUN_214__(__NFUN_215__(LastHitLocation, StartTrace), float(2)));
			bullt.SetDirection(__NFUN_226__(usev), __NFUN_225__(usev));
		}
	}
	// End:0x34C
	if(__NFUN_130__(__NFUN_119__(P2Player(Instigator.Controller), none), __NFUN_119__(FPSPawn(Other), none)))
	{
		P2Player(Instigator.Controller).Enemy = FPSPawn(Other);
	}
	// End:0x49C
	if(__NFUN_130__(__NFUN_153__(ShotCount, ShotCountMaxForNotify), __NFUN_119__(Instigator.Controller, none)))
	{
		__NFUN_162__(ShotCount, ShotCountMaxForNotify);
		markerpos = Instigator.Location;
		markerpos2 = LastHitLocation;
		secondary = true;
		// End:0x3EF
		if(__NFUN_119__(ShotMarkerMade, none))
		{
			ShotMarkerMade.static.NotifyControllersStatic(Level, ShotMarkerMade, FPSPawn(Instigator), FPSPawn(Instigator), ShotMarkerMade.default.CollisionRadius, markerpos);
		}
		// End:0x44F
		if(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), __NFUN_119__(PawnHitMarkerMade, none)))
		{
			PawnHitMarkerMade.static.NotifyControllersStatic(Level, PawnHitMarkerMade, FPSPawn(Instigator), FPSPawn(Other), PawnHitMarkerMade.default.CollisionRadius, markerpos2);			
		}
		else
		{
			// End:0x49C
			if(__NFUN_130__(secondary, __NFUN_119__(BulletHitMarkerMade, none)))
			{
				BulletHitMarkerMade.static.NotifyControllersStatic(Level, BulletHitMarkerMade, FPSPawn(Instigator), none, BulletHitMarkerMade.default.CollisionRadius, markerpos2);
			}
		}
	}
	return;
}
