Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.NukeWeapon.Idle.Tick'
function Tick()
{
	local float DeltaTime;

	// End:0x18
	if(__NFUN_132__(bDualWielding, __NFUN_119__(RightWeapon, none)))
	{
		return;
	}
	// End:0x144
	if(NotDedOnServer())
	{
		// End:0x141
		if(bSearchForTarget)
		{
			// End:0x141
			if(__NFUN_132__(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)), __NFUN_154__(int(Level.NetMode), int(NM_ListenServer))))
			{
				__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
				StartTrace = __NFUN_215__(Instigator.Location, Instigator.EyePosition());
				EndTrace = __NFUN_215__(StartTrace, __NFUN_213__(TraceDist, X));
				TestTarget = __NFUN_277__(ProjectedHitLoc, HitNormal, EndTrace, StartTrace, true);
				// End:0x115
				if(ValidTarget(FPSPawn(TestTarget)))
				{
					CurrentTargetPickTime = Level.TimeSeconds;
					CurrentTarget = TestTarget;
					SetReticleOnTarget();					
				}
				else
				{
					// End:0x141
					if(__NFUN_176__(__NFUN_174__(CurrentTargetPickTime, 0.5000000), Level.TimeSeconds))
					{
						CurrentTarget = none;
						SetReticleOffTarget();
					}
				}
			}
		}		
	}
	else
	{
		// End:0x270
		if(bSearchForTarget)
		{
			__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
			StartTrace = __NFUN_215__(Instigator.Location, Instigator.EyePosition());
			EndTrace = __NFUN_215__(StartTrace, __NFUN_213__(TraceDist, X));
			TestTarget = __NFUN_277__(ProjectedHitLoc, HitNormal, EndTrace, StartTrace, true);
			// End:0x213
			if(__NFUN_119__(CurrentTarget, TestTarget))
			{
				// End:0x210
				if(ValidTarget(FPSPawn(TestTarget)))
				{
					CurrentTargetPickTime = Level.TimeSeconds;
					CurrentTarget = TestTarget;
					SetReticleOnTarget();
				}				
			}
			else
			{
				// End:0x237
				if(__NFUN_119__(FPSPawn(CurrentTarget), none))
				{
					CurrentTargetPickTime = Level.TimeSeconds;
				}
			}
			// End:0x270
			if(__NFUN_130__(__NFUN_119__(CurrentTarget, none), __NFUN_176__(__NFUN_174__(CurrentTargetPickTime, 0.5000000), Level.TimeSeconds)))
			{
				CurrentTarget = none;
				SetReticleOffTarget();
			}
		}
	}
	return;
}
