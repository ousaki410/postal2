// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.RevolverWeapon.EmptyMarkedTargets

function EmptyMarkedTargets()
{
	J0x00:
	// End:0x1F [Loop If]
	if(__NFUN_151__(MarkedTargets.Length, 0))
	{
		MarkedTargets.Remove(__NFUN_147__(MarkedTargets.Length, 1), 1);
		// [Loop Continue]
		goto J0x00;
	}
	return;
}

// obj decompile PLInventory.RevolverWeapon.ExecutionFinished

function ExecutionFinished()
{
	local @NULL MuzzleLoc;

	EmptyMarkedTargets();
	// End:0x4D
	if(__NFUN_130__(__NFUN_119__(MuzzleSmokeEmitterClass, none), __NFUN_255__(MuzzleBoneName, 'None')))
	{
		MuzzleLoc = GetBoneCoords(MuzzleBoneName).Origin;
		MuzzleSmokeEmitter = __NFUN_278__(MuzzleSmokeEmitterClass,,, MuzzleLoc);
	}
	// End:0x68
	if(__NFUN_119__(MuzzleSmokeEmitter, none))
	{
		AttachToBone(MuzzleSmokeEmitter, MuzzleBoneName);
	}
	// End:0x97
	if(__NFUN_130__(__NFUN_153__(ExecutionCount, MinExecutionCountForTaunt), __NFUN_154__(CatOnGun, 0)))
	{
		bPlayTaunt = true;
		TauntDelayTime = ExecutionAimTime;
	}
	// End:0xAE
	if(bHintMarkingTargets)
	{
		bHintMarkingTargets = false;
		UpdateHudHints();
	}
	// End:0xC8
	if(__NFUN_129__(AmmoType.HasAmmo()))
	{
		Finish();
	}
	return;
}

// obj decompile PLInventory.RevolverWeapon.GetFiringMode

simulated function GetFiringMode()
{
	local string ReturnValue;

	fPerc = __NFUN_172__(float(ExecutionLevel), float(MaxExecutionLevel));
	iPerc = int(__NFUN_171__(fPerc, float(100)));
	// End:0x69
	if(__NFUN_130__(__NFUN_154__(ExecutionDisplayMode, 2), __NFUN_129__(P2GameInfoSingle(Level.Game).VerifySeqTime())))
	{
		return __NFUN_112__(string(iPerc), "%");		
	}
	else
	{
		return "";
	}
	return;
}

// obj decompile PLInventory.RevolverWeapon.GetHeadLocation

function GetHeadLocation()
{
	local @NULL Other;

	return Other.GetBoneCoords('MALE01 head').Origin;
	return;
}

// obj decompile PLInventory.RevolverWeapon.GetHints

function GetHints()
{
	local string str1;

	// End:0x1A
	if(__NFUN_132__(__NFUN_129__(bShowHints), __NFUN_129__(bAllowHints)))
	{
		return false;
	}
	// End:0x46
	if(bHintGainingExecution)
	{
		str1 = HudHint_GainExecution1;
		str2 = HudHint_GainExecution2;
		str3 = HudHint_GainExecution3;
		return true;
	}
	// End:0x72
	if(bHintMarkingTargets)
	{
		str1 = HudHint_MarkTargets1;
		str2 = HudHint_MarkTargets2;
		str3 = HudHint_MarkTargets3;
		return true;
	}
	// End:0x9E
	if(bHintExecutionCost)
	{
		str1 = HudHints_ExecutionCost1;
		str2 = HudHints_ExecutionCost2;
		str3 = HudHints_ExecutionCost3;
		return true;
	}
	return false;
	return;
}

// obj decompile PLInventory.RevolverWeapon.HasPawnAtTopOfStack

function HasPawnAtTopOfStack()
{
	local bool ReturnValue;

	topPtr = __NFUN_147__(MarkedTargets.Length, 1);
	return __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_153__(topPtr, 0), __NFUN_150__(topPtr, MarkedTargets.Length)), __NFUN_119__(MarkedTargets[topPtr], none)), __NFUN_119__(MarkedTargets[topPtr].myHead, none));
	return;
}

// obj decompile PLInventory.RevolverWeapon.Idle.BeginState

function BeginState()
{
	super.BeginState();
	ResetMoanVals();
	return;
}

// obj decompile PLInventory.RevolverWeapon.Idle.Tick

function Tick()
{
	local float DeltaTime;

	global.Tick(DeltaTime);
	return;
}

// obj decompile PLInventory.RevolverWeapon.IsException

function IsException()
{
	local @NULL Other;

	i = 0;
	J0x07:

	// End:0x3D [Loop If]
	if(__NFUN_150__(i, ExceptionClassNames.Length))
	{
		// End:0x33
		if(Other.__NFUN_303__(ExceptionClassNames[i]))
		{
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return false;
	return;
}

// obj decompile PLInventory.RevolverWeapon.IsInFieldOfVision

function IsInFieldOfVision()
{
	local @NULL Other;

	// End:0x28
	if(__NFUN_132__(__NFUN_114__(Instigator, none), __NFUN_114__(PlayerController(Instigator.Controller), none)))
	{
		return false;
	}
	TargetDir = __NFUN_226__(__NFUN_216__(GetHeadLocation(Other), Instigator.Location));
	MinAngle = __NFUN_172__(PlayerController(Instigator.Controller).FovAngle, 180.0000000);
	return __NFUN_179__(__NFUN_219__(TargetDir, Vector(Rotation)), MinAngle);
	return;
}

// obj decompile PLInventory.RevolverWeapon.IsPawnAValidTarget

function IsPawnAValidTarget()
{
	local @NULL Other;

	return __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_151__(Other.Health, 0), __NFUN_119__(Other.myHead, none)), __NFUN_129__(IsPawnMarked(Other))), __NFUN_153__(ExecutionLevel, ExecutionCost)), __NFUN_119__(AmmoType, none)), __NFUN_152__(__NFUN_146__(MarkedTargets.Length, 1), AmmoType.AmmoAmount));
	return;
}

// obj decompile PLInventory.RevolverWeapon.IsPawnMarked

function IsPawnMarked()
{
	local @NULL Other;

	i = 0;
	J0x07:

	// End:0x38 [Loop If]
	if(__NFUN_150__(i, MarkedTargets.Length))
	{
		// End:0x2E
		if(__NFUN_114__(Other, MarkedTargets[i]))
		{
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return false;
	return;
}

// obj decompile PLInventory.RevolverWeapon.LocalAltFire

simulated function LocalAltFire()
{
	// End:0x1E
	if(__NFUN_119__(MuzzleSmokeEmitter, none))
	{
		MuzzleSmokeEmitter.__NFUN_279__();
		MuzzleSmokeEmitter = none;
	}
	super(P2Weapon).LocalAltFire();
	return;
}

// obj decompile PLInventory.RevolverWeapon.LocalFire

simulated function LocalFire()
{
	// End:0x1E
	if(__NFUN_119__(MuzzleSmokeEmitter, none))
	{
		MuzzleSmokeEmitter.__NFUN_279__();
		MuzzleSmokeEmitter = none;
	}
	super(P2Weapon).LocalFire();
	return;
}

// obj decompile PLInventory.RevolverWeapon.NotifyPawnKilled

function NotifyPawnKilled()
{
	// End:0x24
	if(__NFUN_129__(bExecuting))
	{
		ExecutionLevel = __NFUN_249__(__NFUN_146__(ExecutionLevel, ExecutionKillGain), MaxExecutionLevel);
	}
	// End:0x77
	if(__NFUN_119__(PLBaseGameState(P2GameInfoSingle(Level.Game).TheGameState), none))
	{
		__NFUN_165__(PLBaseGameState(P2GameInfoSingle(Level.Game).TheGameState).ExecutionKills);
	}
	// End:0x9F
	if(__NFUN_130__(bHintGainingExecution, __NFUN_154__(ExecutionLevel, MaxExecutionLevel)))
	{
		bHintGainingExecution = false;
		UpdateHudHints();
	}
	return;
}

// obj decompile PLInventory.RevolverWeapon.Notify_PlayHolsterSound

function Notify_PlayHolsterSound()
{
	PlayOwnedSound(HolsterSound, 3, 1.0000000);
	return;
}

// obj decompile PLInventory.RevolverWeapon.Notify_PlayTauntSound

function Notify_PlayTauntSound()
{
	PlayOwnedSound(TauntSound, 3, 1.0000000);
	return;
}

// obj decompile PLInventory.RevolverWeapon.PlayAltFiring

simulated function PlayAltFiring()
{
	local float UsePitch;

	SetupMuzzleFlashEmitter();
	// End:0xAE
	if(__NFUN_154__(CatOnGun, 1))
	{
		AltFireSound = CatFireSound;
		UsePitch = __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(0.0300000, float(__NFUN_147__(StartShotsWithCat, CatAmmoLeft))));
		// End:0x5A
		if(__NFUN_119__(Cat, none))
		{
			Cat.__NFUN_259__(CatFireAnim);
		}
		// End:0xAB
		if(__NFUN_132__(__NFUN_154__(CatAmmoLeft, 0), __NFUN_129__(AmmoType.HasAmmo())))
		{
			// End:0x9E
			if(__NFUN_154__(int(RepeatCatGun), 0))
			{
				SwapCatOff();
				ShootOffCat();
				CatOnGun = 0;				
			}
			else
			{
				CatAmmoLeft = 1;
				ShootOffCat();
			}
		}		
	}
	else
	{
		AltFireSound = default.AltFireSound;
		UsePitch = __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand));
	}
	IncrementFlashCount();
	// End:0x135
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		PlayOwnedSound(AltFireSound, 3, 1.0000000,,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)), false);		
	}
	else
	{
		Instigator.__NFUN_264__(AltFireSound, 0, 1.0000000, true,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));
	}
	__NFUN_259__('Shoot2', WeaponSpeedShoot2);
	bPlayTaunt = false;
	return;
}

// obj decompile PLInventory.RevolverWeapon.PlayFiring

simulated function PlayFiring()
{
	super.PlayFiring();
	bPlayTaunt = false;
	return;
}

// obj decompile PLInventory.RevolverWeapon.PlayReloading

function PlayReloading()
{
	__NFUN_259__('Reload', WeaponSpeedReload, 0.0500000);
	return;
}

// obj decompile PLInventory.RevolverWeapon.PlayTaunt

function PlayTaunt()
{
	__NFUN_259__('Taunt', WeaponSpeedTaunt, 0.0500000);
	return;
}

// obj decompile PLInventory.RevolverWeapon.PostBeginPlay

event PostBeginPlay()
{
	// End:0x4D
	if(__NFUN_130__(P2GameInfoSingle(Level.Game).VerifySeqTime(), Pawn(Owner).Controller.bIsPlayer))
	{
		ExecutionLevel = MaxExecutionLevel;
	}
	return;
}

// obj decompile PLInventory.RevolverWeapon.PushTarget

function PushTarget()
{
	local @NULL Other;

	MarkedTargets.Insert(MarkedTargets.Length, 1);
	MarkedTargets[__NFUN_147__(MarkedTargets.Length, 1)] = Other;
	// End:0x50
	if(__NFUN_129__(P2GameInfoSingle(Level.Game).VerifySeqTime()))
	{
		__NFUN_162__(ExecutionLevel, ExecutionCost);
	}
	return;
}

// obj decompile PLInventory.RevolverWeapon.RenderOverlays

simulated event RenderOverlays()
{
	local @NULL Canvas;

	super(P2DualWieldWeapon).RenderOverlays(Canvas);
	// End:0x88
	if(__NFUN_129__(bModeChecked))
	{
		// End:0x80
		if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).xManager, none)))
		{
			ExecutionDisplayMode = int(P2GameInfoSingle(Level.Game).xManager.iRevolverMode);
		}
		bModeChecked = true;
	}
	ScreenX = float(__NFUN_145__(Canvas.SizeX, 2));
	// End:0xCE
	if(__NFUN_154__(ExecutionDisplayMode, 1))
	{
		ScreenY = float(__NFUN_145__(__NFUN_144__(Canvas.SizeY, 4), 5));		
	}
	else
	{
		ScreenY = __NFUN_172__(float(__NFUN_144__(Canvas.SizeY, 4)), 4.5000000);
	}
	// End:0x131
	if(__NFUN_154__(ExecutionDisplayMode, 1))
	{
		width = float(__NFUN_145__(Canvas.SizeX, 4));
		Height = float(__NFUN_145__(Canvas.SizeY, 20));		
	}
	else
	{
		width = float(__NFUN_145__(Canvas.SizeX, 8));
		Height = float(__NFUN_145__(Canvas.SizeY, 40));
	}
	Border = 2.0000000;
	perc = __NFUN_172__(float(ExecutionLevel), float(MaxExecutionLevel));
	CanvasScale = __NFUN_172__(Canvas.ClipY, float(768));
	Canvas.Style = 5;
	// End:0x399
	if(__NFUN_130__(__NFUN_155__(ExecutionDisplayMode, 2), __NFUN_129__(P2GameInfoSingle(Level.Game).VerifySeqTime())))
	{
		// End:0x26A
		if(__NFUN_154__(ExecutionDisplayMode, 1))
		{
			// End:0x26A
			if(__NFUN_119__(ExecutionBarIcon, none))
			{
				Canvas.SetDrawColor(255, 255, 255, 255);
				Canvas.SetPos(__NFUN_175__(__NFUN_175__(ScreenX, __NFUN_172__(width, float(2))), __NFUN_171__(float(64), CanvasScale)), __NFUN_175__(ScreenY, __NFUN_171__(float(40), CanvasScale)));
				Canvas.DrawIcon(ExecutionBarIcon, CanvasScale);
			}
		}
		Canvas.SetPos(__NFUN_175__(ScreenX, __NFUN_172__(width, float(2))), ScreenY);
		Canvas.SetDrawColor(0, 0, 0, ExecutionBarColor.A);
		// End:0x2E8
		if(__NFUN_151__(int(Canvas.DrawColor.A), 0))
		{
			Canvas.DrawRect(Texture'Engine.WhiteSquareTexture', width, Height);
		}
		InnerWidth = __NFUN_175__(width, __NFUN_171__(float(2), Border));
		InnerHeight = __NFUN_175__(Height, __NFUN_171__(float(2), Border));
		Canvas.SetPos(__NFUN_175__(ScreenX, __NFUN_172__(InnerWidth, float(2))), __NFUN_174__(ScreenY, Border));
		Canvas.DrawColor = ExecutionBarColor;
		// End:0x399
		if(__NFUN_151__(int(Canvas.DrawColor.A), 0))
		{
			Canvas.DrawRect(Texture'Engine.WhiteSquareTexture', __NFUN_171__(InnerWidth, perc), InnerHeight);
		}
	}
	// End:0x4A7
	if(__NFUN_119__(ExecutionReticle, none))
	{
		i = 0;
		J0x3AB:

		// End:0x4A7 [Loop If]
		if(__NFUN_150__(i, MarkedTargets.Length))
		{
			// End:0x49D
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(MarkedTargets[i], none), __NFUN_119__(MarkedTargets[i].myHead, none)), IsInFieldOfVision(MarkedTargets[i])))
			{
				HeadDrawPos = Canvas.WorldToScreen(MarkedTargets[i].myHead.Location);
				Canvas.SetDrawColor(255, 255, 255, 200);
				Canvas.SetPos(__NFUN_175__(HeadDrawPos.X, __NFUN_171__(float(32), CanvasScale)), __NFUN_175__(HeadDrawPos.Y, __NFUN_171__(float(32), CanvasScale)));
				Canvas.DrawIcon(ExecutionReticle, CanvasScale);
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x3AB;
		}
	}
	return;
}

// obj decompile PLInventory.RevolverWeapon.SetupDualWielding

function SetupDualWielding()
{
	super(P2DualWieldWeapon).SetupDualWielding();
	LeftWeapon.ThirdPersonRelativeLocation = ThirdPersonRelativeLocationLeft;
	LeftWeapon.ThirdPersonRelativeRotation = ThirdPersonRelativeRotationLeft;
	return;
}

// obj decompile PLInventory.RevolverWeapon.Tick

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

// obj decompile PLInventory.RevolverWeapon.TraceFire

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
