Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherWeapon.ChargeWaitLauncher.Tick'
simulated function Tick()
{
	local float DeltaTime;

	// End:0x2EE
	if(NotDedOnServer())
	{
		// End:0x83
		if(__NFUN_132__(bDualWielding, __NFUN_119__(RightWeapon, none)))
		{
			// End:0x80
			if(__NFUN_132__(__NFUN_130__(__NFUN_130__(bDualWielding, __NFUN_119__(LeftWeapon, none)), __NFUN_129__(Instigator.PressingAltFire())), __NFUN_130__(__NFUN_119__(RightWeapon, none), __NFUN_129__(Instigator.PressingFire()))))
			{
				RecordChargeTime();
				ShootIt();
				ClientShootIt();
			}			
		}
		else
		{
			// End:0xD7
			if(__NFUN_132__(__NFUN_130__(__NFUN_129__(bAltFiring), __NFUN_129__(Instigator.PressingFire())), __NFUN_130__(bAltFiring, __NFUN_129__(Instigator.PressingAltFire()))))
			{
				RecordChargeTime();
				ShootIt();
				ClientShootIt();
			}
		}
		// End:0x2EB
		if(__NFUN_130__(__NFUN_132__(__NFUN_132__(__NFUN_130__(bDualWielding, Instigator.PressingAltFire()), __NFUN_130__(__NFUN_119__(RightWeapon, none), Instigator.PressingFire())), __NFUN_130__(__NFUN_129__(bDualWielding), Instigator.PressingFire())), bSeeking))
		{
			// End:0x258
			if(__NFUN_132__(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)), __NFUN_154__(int(Level.NetMode), int(NM_ListenServer))))
			{
				__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
				StartTrace = __NFUN_215__(Instigator.Location, Instigator.EyePosition());
				EndTrace = __NFUN_215__(StartTrace, __NFUN_213__(TraceDist, X));
				TestTarget = __NFUN_277__(ProjectedHitLoc, HitNormal, EndTrace, StartTrace, true);
				// End:0x22C
				if(ValidTarget(FPSPawn(TestTarget)))
				{
					CurrentTargetPickTime = Level.TimeSeconds;
					CurrentTarget = TestTarget;
					SetReticleOnTarget();					
				}
				else
				{
					// End:0x258
					if(__NFUN_176__(__NFUN_174__(CurrentTargetPickTime, 1.0000000), Level.TimeSeconds))
					{
						CurrentTarget = none;
						SetReticleOffTarget();
					}
				}
			}
			// End:0x275
			if(Instigator.PressingAltFire())
			{
				bPressedAltFire = true;				
			}
			else
			{
				// End:0x2EB
				if(bPressedAltFire)
				{
					bPressedAltFire = false;
					__NFUN_165__(ShootStyleChanger);
					// End:0x2EB
					if(__NFUN_153__(ShootStyleChanger, 2))
					{
						ShootStyleChanger = 0;
						bShootTradSeeker = __NFUN_129__(bShootTradSeeker);
						// End:0x2D3
						if(bShootTradSeeker)
						{
							Instigator.__NFUN_264__(TradSwitchSound, 1, 1.0000000);							
						}
						else
						{
							Instigator.__NFUN_264__(NewSwitchSound, 1, 1.0000000);
						}
					}
				}
			}
		}		
	}
	else
	{
		// End:0x41A
		if(bSeeking)
		{
			__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
			StartTrace = __NFUN_215__(Instigator.Location, Instigator.EyePosition());
			EndTrace = __NFUN_215__(StartTrace, __NFUN_213__(TraceDist, X));
			TestTarget = __NFUN_277__(ProjectedHitLoc, HitNormal, EndTrace, StartTrace, true);
			// End:0x3BD
			if(__NFUN_119__(CurrentTarget, TestTarget))
			{
				// End:0x3BA
				if(ValidTarget(FPSPawn(TestTarget)))
				{
					CurrentTargetPickTime = Level.TimeSeconds;
					CurrentTarget = TestTarget;
					SetReticleOnTarget();
				}				
			}
			else
			{
				// End:0x3E1
				if(__NFUN_119__(FPSPawn(CurrentTarget), none))
				{
					CurrentTargetPickTime = Level.TimeSeconds;
				}
			}
			// End:0x41A
			if(__NFUN_130__(__NFUN_119__(CurrentTarget, none), __NFUN_176__(__NFUN_174__(CurrentTargetPickTime, 1.0000000), Level.TimeSeconds)))
			{
				CurrentTarget = none;
				SetReticleOffTarget();
			}
		}
	}
	return;
}
