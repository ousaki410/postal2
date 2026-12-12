Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.RevolverWeapon.TraceFire'
function TraceFire()
{
	local float Accuracy;

	// End:0x12
	if(__NFUN_154__(CatOnGun, 1))
	{
		__NFUN_166__(CatAmmoLeft);
	}
	Owner.__NFUN_512__(1.0000000);
	__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
	StartTrace = GetFireStart(X, Y, Z);
	AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
	EndTrace = __NFUN_215__(__NFUN_215__(StartTrace, __NFUN_212__(__NFUN_213__(__NFUN_174__(YOffset, __NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000))), Y), float(1000))), __NFUN_212__(__NFUN_213__(__NFUN_174__(ZOffset, __NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000))), Z), float(1000)));
	X = Vector(AdjustedAim);
	__NFUN_223__(EndTrace, __NFUN_213__(TraceDist, X));
	Other = __NFUN_277__(LastHitLocation, HitNormal, EndTrace, StartTrace, true);
	// End:0x152
	if(__NFUN_119__(Pawn(Other), none))
	{
		bWasAlive = __NFUN_151__(Pawn(Other).Health, 0);
	}
	// End:0x1A3
	if(__NFUN_130__(bExecuting, __NFUN_119__(RevolverAmmoInv(AmmoType), none)))
	{
		RevolverAmmoInv(AmmoType).ProcessExecutionTraceHit(self, Other, LastHitLocation, HitNormal, X, Y, Z);		
	}
	else
	{
		AmmoType.ProcessTraceHit(self, Other, LastHitLocation, HitNormal, X, Y, Z);
	}
	__NFUN_165__(ShotCount);
	// End:0x248
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_152__(Pawn(Other).Health, 0)), bWasAlive))
	{
		// End:0x242
		if(__NFUN_130__(__NFUN_119__(RightWeapon, none), __NFUN_119__(RevolverWeapon(RightWeapon), none)))
		{
			RevolverWeapon(RightWeapon).NotifyPawnKilled();			
		}
		else
		{
			NotifyPawnKilled();
		}
	}
	// End:0x2EA
	if(__NFUN_130__(__NFUN_130__(bExecuting, __NFUN_119__(P2MoCapPawn(Other), none)), __NFUN_119__(P2AmmoInv(AmmoType), none)))
	{
		// End:0x2EA
		if(__NFUN_129__(IsException(Pawn(Other))))
		{
			P2MoCapPawn(Other).ExplodeHead(LastHitLocation, vect(0.0000000, 0.0000000, 0.0000000));
			P2MoCapPawn(Other).Died(Instigator.Controller, P2AmmoInv(AmmoType).DamageTypeInflicted, LastHitLocation);
		}
	}
	// End:0x395
	if(P2GameInfo(Level.Game).bShowTracers)
	{
		usev = __NFUN_216__(LastHitLocation, StartTrace);
		// End:0x395
		if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
		{
			bullt = __NFUN_278__(Class'Postal2Game.BulletTracer', Owner,, __NFUN_214__(__NFUN_215__(LastHitLocation, StartTrace), float(2)));
			bullt.SetDirection(__NFUN_226__(usev), __NFUN_225__(usev));
		}
	}
	// End:0x3E7
	if(__NFUN_130__(__NFUN_119__(P2Player(Instigator.Controller), none), __NFUN_119__(FPSPawn(Other), none)))
	{
		P2Player(Instigator.Controller).Enemy = FPSPawn(Other);
	}
	// End:0x537
	if(__NFUN_130__(__NFUN_153__(ShotCount, ShotCountMaxForNotify), __NFUN_119__(Instigator.Controller, none)))
	{
		__NFUN_162__(ShotCount, ShotCountMaxForNotify);
		markerpos = Instigator.Location;
		markerpos2 = LastHitLocation;
		secondary = true;
		// End:0x48A
		if(__NFUN_119__(ShotMarkerMade, none))
		{
			ShotMarkerMade.static.NotifyControllersStatic(Level, ShotMarkerMade, FPSPawn(Instigator), FPSPawn(Instigator), ShotMarkerMade.default.CollisionRadius, markerpos);
		}
		// End:0x4EA
		if(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), __NFUN_119__(PawnHitMarkerMade, none)))
		{
			PawnHitMarkerMade.static.NotifyControllersStatic(Level, PawnHitMarkerMade, FPSPawn(Instigator), FPSPawn(Other), PawnHitMarkerMade.default.CollisionRadius, markerpos2);			
		}
		else
		{
			// End:0x537
			if(__NFUN_130__(secondary, __NFUN_119__(BulletHitMarkerMade, none)))
			{
				BulletHitMarkerMade.static.NotifyControllersStatic(Level, BulletHitMarkerMade, FPSPawn(Instigator), none, BulletHitMarkerMade.default.CollisionRadius, markerpos2);
			}
		}
	}
	return;
}
