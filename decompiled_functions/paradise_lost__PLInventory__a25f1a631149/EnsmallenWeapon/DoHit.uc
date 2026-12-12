Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.EnsmallenWeapon.DoHit'
function DoHit()
{
	local float Accuracy;

	__NFUN_231__(__NFUN_168__(string(self), "dohit"));
	Owner.__NFUN_512__(1.0000000);
	__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
	StraightX = X;
	StartTrace = GetFireStart(X, Y, Z);
	AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
	EndTrace = __NFUN_215__(__NFUN_215__(StartTrace, __NFUN_212__(__NFUN_213__(__NFUN_174__(YOffset, __NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000))), Y), float(1000))), __NFUN_212__(__NFUN_213__(__NFUN_174__(ZOffset, __NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000))), Z), float(1000)));
	X = Vector(AdjustedAim);
	HitPoint = __NFUN_215__(EndTrace, __NFUN_213__(__NFUN_171__(float(2), UseMeleeDist), X));
	FirstHit = __NFUN_277__(LastHitLocation, HitNormal, HitPoint, StartTrace, true);
	// End:0x1F4
	if(__NFUN_119__(FirstHit, none))
	{
		bDeliverDirectDamage = true;
		// End:0x168
		if(FirstHit.bStatic)
		{
			bHitSolid = true;			
		}
		else
		{
			// End:0x1A6
			if(__NFUN_130__(__NFUN_119__(FPSPawn(FirstHit), none), __NFUN_151__(FPSPawn(FirstHit).Health, 0)))
			{
				LivePawnHit = FPSPawn(FirstHit);				
			}
			else
			{
				// End:0x1BE
				if(__NFUN_119__(DoorMover(FirstHit), none))
				{
					bHitDoor = true;
				}
			}
		}
		AmmoType.ProcessTraceHit(self, FirstHit, LastHitLocation, HitNormal, X, Y, Z);
		bHitSomething = true;
	}
	// End:0x207
	if(__NFUN_119__(LivePawnHit, none))
	{
		bHitSolid = false;
	}
	__NFUN_165__(ShotCount);
	// End:0x256
	if(__NFUN_130__(__NFUN_119__(P2Player(Instigator.Controller), none), __NFUN_119__(LivePawnHit, none)))
	{
		P2Player(Instigator.Controller).Enemy = LivePawnHit;
	}
	// End:0x2E8
	if(__NFUN_130__(__NFUN_153__(ShotCount, ShotCountMaxForNotify), __NFUN_119__(Instigator.Controller, none)))
	{
		__NFUN_162__(ShotCount, ShotCountMaxForNotify);
		// End:0x2E8
		if(__NFUN_130__(__NFUN_119__(LivePawnHit, none), __NFUN_119__(PawnHitMarkerMade, none)))
		{
			PawnHitMarkerMade.static.NotifyControllersStatic(Level, PawnHitMarkerMade, FPSPawn(Instigator), FPSPawn(Instigator), PawnHitMarkerMade.default.CollisionRadius, LivePawnHit.Location);
		}
	}
	// End:0x2FE
	if(__NFUN_119__(LivePawnHit, none))
	{
		bMadeContact = true;		
	}
	else
	{
		bMadeContact = false;
	}
	return;
}
