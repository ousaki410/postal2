Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.RevolverWeapon.Tick'
function Tick()
{
	local float DeltaTime;

	super(Actor).Tick(DeltaTime);
	// End:0x70
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(AmmoType, none), __NFUN_154__(AmmoType.AmmoAmount, 0)), __NFUN_132__(__NFUN_130__(__NFUN_119__(LeftWeapon, none), LeftWeapon.bDualWielding), __NFUN_130__(__NFUN_119__(RightWeapon, none), RightWeapon.bDualWielding))))
	{
		return;
	}
	// End:0xAD
	if(bPlayTaunt)
	{
		TauntDelayTime = __NFUN_245__(__NFUN_175__(TauntDelayTime, DeltaTime), 0.0000000);
		// End:0xAD
		if(__NFUN_180__(TauntDelayTime, float(0)))
		{
			PlayTaunt();
			bPlayTaunt = false;
		}
	}
	// End:0x1EC
	if(__NFUN_130__(bExecuting, __NFUN_151__(MarkedTargetsPtr, -1)))
	{
		CurAimTime = __NFUN_244__(__NFUN_174__(CurAimTime, DeltaTime), ExecutionAimTime);
		EndAimLoc = GetHeadLocation(MarkedTargets[MarkedTargetsPtr]);
		AimPct = __NFUN_172__(CurAimTime, ExecutionAimTime);
		AimLoc = __NFUN_215__(__NFUN_212__(__NFUN_216__(EndAimLoc, StartAimLoc), AimPct), StartAimLoc);
		AimRot = Rotator(__NFUN_216__(AimLoc, __NFUN_215__(Instigator.Location, Instigator.EyePosition())));
		Instigator.SetViewRotation(AimRot);
		// End:0x1E9
		if(__NFUN_180__(CurAimTime, ExecutionAimTime))
		{
			TraceFire(0.0000000, 0.0000000, 0.0000000);
			LocalAltFire();
			__NFUN_166__(MarkedTargetsPtr);
			// End:0x1DB
			if(__NFUN_151__(MarkedTargetsPtr, -1))
			{
				StartAimLoc = EndAimLoc;
				EndAimLoc = GetHeadLocation(MarkedTargets[MarkedTargetsPtr]);
				CurAimTime = 0.0000000;				
			}
			else
			{
				bExecuting = false;
				ExecutionFinished();
			}
		}		
	}
	else
	{
		// End:0x2A3
		if(__NFUN_130__(__NFUN_281__('Idle'), Instigator.PressingAltFire()))
		{
			StartTrace = __NFUN_215__(Instigator.Location, Instigator.EyePosition());
			EndTrace = __NFUN_215__(StartTrace, __NFUN_212__(Vector(Rotation), float(8192)));
			Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
			// End:0x2A0
			if(__NFUN_130__(__NFUN_119__(P2MoCapPawn(Other), none), IsPawnAValidTarget(P2MoCapPawn(Other))))
			{
				PushTarget(P2MoCapPawn(Other));
			}			
		}
		else
		{
			// End:0x32B
			if(__NFUN_151__(MarkedTargets.Length, 0))
			{
				MarkedTargetsPtr = __NFUN_147__(MarkedTargets.Length, 1);
				StartAimLoc = __NFUN_215__(__NFUN_215__(Instigator.Location, Instigator.EyePosition()), __NFUN_212__(Vector(Rotation), float(256)));
				EndAimLoc = GetHeadLocation(MarkedTargets[MarkedTargetsPtr]);
				CurAimTime = 0.0000000;
				ExecutionCount = MarkedTargets.Length;
				bExecuting = true;
			}
		}
	}
	return;
}
