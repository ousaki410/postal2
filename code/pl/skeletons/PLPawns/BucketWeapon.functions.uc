// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.BucketWeapon.CanMilkCow

function CanMilkCow()
{
	local @NULL CheckCow;

	// End:0x12F
	if(__NFUN_176__(__NFUN_225__(__NFUN_216__(Instigator.Location, CheckCow.Location)), 224.0000000))
	{
		Dir = __NFUN_216__(Instigator.Location, CheckCow.Location);
		Dir.Z = 0.0000000;
		Dir = __NFUN_226__(Dir);
		DotProduct = __NFUN_219__(Vector(CheckCow.Rotation), Dir);
		// End:0x12F
		if(__NFUN_178__(DotProduct, -0.5000000))
		{
			// End:0x125
			if(__NFUN_178__(CheckCow.CowMilk, float(0)))
			{
				HintStatus = 2;
				UpdateHudHints();
				// End:0x122
				if(__NFUN_129__(bCowEmpty))
				{
					P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lDude_CowMilking_Empty);
					bCowEmpty = true;
				}				
			}
			else
			{
				bCowEmpty = true;
				return true;
			}
		}
	}
	return false;
	return;
}

// obj decompile PLPawns.BucketWeapon.DrawPercBar

simulated function DrawPercBar()
{
	local @NULL Canvas;

	Canvas.Style = 5;
	Canvas.SetPos(__NFUN_175__(ScreenX, __NFUN_172__(width, float(2))), ScreenY);
	Canvas.SetDrawColor(0, 0, 0, byte(__NFUN_171__(float(Fore.A), 0.7500000)));
	// End:0x9A
	if(__NFUN_151__(int(Canvas.DrawColor.A), 0))
	{
		Canvas.DrawRect(Texture'Engine.WhiteSquareTexture', width, Height);
	}
	InnerWidth = __NFUN_175__(width, __NFUN_171__(float(2), Border));
	InnerHeight = __NFUN_175__(Height, __NFUN_171__(float(2), Border));
	Canvas.SetPos(__NFUN_175__(ScreenX, __NFUN_172__(InnerWidth, float(2))), __NFUN_174__(ScreenY, Border));
	Canvas.DrawColor = Fore;
	// End:0x14B
	if(__NFUN_151__(int(Canvas.DrawColor.A), 0))
	{
		Canvas.DrawRect(Texture'Engine.WhiteSquareTexture', __NFUN_171__(InnerWidth, perc), InnerHeight);
	}
	return;
}

// obj decompile PLPawns.BucketWeapon.Fire

simulated function Fire()
{
	local float Value;

	// End:0x29
	if(__NFUN_132__(__NFUN_114__(AmmoType, none), __NFUN_129__(AmmoType.HasAmmo())))
	{
		ForceFinish();
		return;
	}
	// End:0x54
	if(__NFUN_177__(__NFUN_225__(Instigator.Velocity), float(0)))
	{
		HintStatus = 3;
		UpdateHudHints();
		return;		
	}
	else
	{
		HintStatus = 0;
		UpdateHudHints();
	}
	ServerFire();
	// End:0x84
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		PrepStreaming();
		__NFUN_113__('StartStream');
	}
	return;
}

// obj decompile PLPawns.BucketWeapon.GetHints

function GetHints()
{
	local string str1;

	switch(HintStatus)
	{
		// End:0x29
		case 0:
			return super(P2Weapon).GetHints(str1, str2, str3, InfiniteHintTime);
			// End:0x98
			break;
		// End:0x53
		case 1:
			str1 = HudHint_GetCloser1;
			str2 = HudHint_GetCloser2;
			str3 = HudHint_GetCloser3;
			return true;
			// End:0x98
			break;
		// End:0x73
		case 2:
			str1 = HudHint_NoMilk1;
			str2 = HudHint_NoMilk2;
			return true;
			// End:0x98
			break;
		// End:0x93
		case 3:
			str1 = HudHint_StopWalking1;
			str2 = HudHint_StopWalking2;
			return true;
			// End:0x98
			break;
		// End:0xFFFF
		default:
			return false;
			break;
	}
	return;
}

// obj decompile PLPawns.BucketWeapon.Idle.BeginState

function BeginState()
{
	// End:0x25
	if(__NFUN_129__(Instigator.PressingFire()))
	{
		// End:0x25
		if(__NFUN_119__(Owner, none))
		{
			ForceEndFire();
		}
	}
	return;
}

// obj decompile PLPawns.BucketWeapon.MilkACow

function MilkACow()
{
	local float DeltaTime;

	// End:0x60
	if(__NFUN_114__(MilkingCow, none))
	{
		// End:0x5C
		foreach __NFUN_312__(Class'PLPawns.PLCowPawn', MilkingCow, 224.0000000, Instigator.Location)
		{
			// End:0x5B
			if(CanMilkCow(MilkingCow))
			{
				bCanMilk = true;
				MilkingCow.BeingMilkedBy(Instigator);
				// End:0x5C
				break;
			}			
		}				
	}
	else
	{
		// End:0x76
		if(CanMilkCow(MilkingCow))
		{
			bCanMilk = true;
		}
	}
	// End:0x9C
	if(__NFUN_130__(__NFUN_114__(MilkingCow, none), __NFUN_155__(HintStatus, 2)))
	{
		HintStatus = 1;
		UpdateHudHints();
	}
	// End:0x118
	if(bCanMilk)
	{
		PlayMilkingSound(DeltaTime);
		// End:0xF4
		if(__NFUN_176__(MilkingCow.CowMilk, DeltaTime))
		{
			__NFUN_184__(MilkMilked, MilkingCow.CowMilk);
			MilkingCow.CowMilk = 0.0000000;			
		}
		else
		{
			__NFUN_184__(MilkMilked, DeltaTime);
			__NFUN_185__(MilkingCow.CowMilk, DeltaTime);
		}		
	}
	else
	{
		// End:0x133
		if(__NFUN_119__(MilkingCow, none))
		{
			MilkingCow.BeingMilkedBy(none);
		}
		MilkingCow = none;
	}
	J0x13A:

	// End:0x209 [Loop If]
	if(__NFUN_179__(MilkMilked, 0.9900000))
	{
		AmmoType.AddAmmo(1);
		__NFUN_185__(MilkMilked, float(1));
		// End:0x1A6
		if(__NFUN_130__(__NFUN_153__(AmmoType.AmmoAmount, AmmoType.MaxAmmo), __NFUN_255__(Event, 'None')))
		{
			TriggerEvent(Event, self, Instigator);
		}
		// End:0x206
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_181__(SecondaryMilkRequired, float(0)), __NFUN_255__(SecondaryEvent, 'None')), __NFUN_129__(bSecondaryEventTriggered)), __NFUN_179__(float(AmmoType.AmmoAmount), SecondaryMilkRequired)))
		{
			bSecondaryEventTriggered = true;
			TriggerEvent(SecondaryEvent, self, Instigator);
		}
		// [Loop Continue]
		goto J0x13A;
	}
	return;
}

// obj decompile PLPawns.BucketWeapon.PlayFiring

simulated function PlayFiring()
{
	IncrementFlashCount();
	// End:0x66
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		PlayOwnedSound(FireSound, 3, 1.0000000,,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)), false);		
	}
	else
	{
		Instigator.__NFUN_264__(FireSound, 0, 1.0000000, true,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));
	}
	__NFUN_259__('Milk_Loop', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
	return;
}

// obj decompile PLPawns.BucketWeapon.PlayMilkingSound

function PlayMilkingSound()
{
	local float DeltaTime;

	// End:0x33
	if(__NFUN_181__(MilkSoundDuration, float(0)))
	{
		__NFUN_184__(MilkSoundTime, DeltaTime);
		// End:0x33
		if(__NFUN_177__(MilkSoundTime, MilkSoundDuration))
		{
			MilkSoundDuration = 0.0000000;
		}
	}
	// End:0x87
	if(__NFUN_180__(MilkSoundDuration, float(0)))
	{
		i = __NFUN_167__(MilkingSounds.Length);
		MilkSoundDuration = GetSoundDuration(MilkingSounds[i]);
		MilkSoundTime = 0.0000000;
		Instigator.__NFUN_264__(MilkingSounds[i]);
	}
	return;
}

// obj decompile PLPawns.BucketWeapon.PlayStreamEnd

simulated function PlayStreamEnd()
{
	__NFUN_259__('Load', WeaponSpeedEnd, 0.0500000);
	HintStatus = 0;
	TurnOffHint();
	return;
}

// obj decompile PLPawns.BucketWeapon.PlayStreamStart

simulated function PlayStreamStart()
{
	__NFUN_259__('Holster', WeaponSpeedPrep, 0.0500000);
	return;
}

// obj decompile PLPawns.BucketWeapon.Streaming.BeginState

function BeginState()
{
	super.BeginState();
	MilkSoundTime = 0.0000000;
	MilkSoundDuration = 0.0000000;
	return;
}

// obj decompile PLPawns.BucketWeapon.Streaming.EndState

function EndState()
{
	// End:0x3A
	if(__NFUN_177__(float(AmmoType.AmmoAmount), __NFUN_171__(0.7500000, float(AmmoType.MaxAmmo))))
	{
		Skins[2] = MilkTex;
	}
	// End:0x55
	if(__NFUN_119__(MilkingCow, none))
	{
		MilkingCow.BeingMilkedBy(none);
	}
	super.EndState();
	ForceEndFire();
	return;
}

// obj decompile PLPawns.BucketWeapon.Streaming.RenderOverlays

simulated function RenderOverlays()
{
	local @NULL Canvas;

	// End:0xF7
	if(__NFUN_130__(__NFUN_119__(MilkingCow, none), __NFUN_177__(MilkingCow.CowMilkMax, float(0))))
	{
		ScreenX = float(__NFUN_145__(Canvas.SizeX, 2));
		ScreenY = float(__NFUN_145__(__NFUN_144__(Canvas.SizeY, 4), 5));
		width = float(__NFUN_145__(Canvas.SizeX, 4));
		Height = float(__NFUN_145__(Canvas.SizeY, 20));
		Border = 2.0000000;
		perc = __NFUN_172__(MilkingCow.CowMilk, MilkingCow.CowMilkMax);
		DrawPercBar(Canvas, ScreenX, ScreenY, width, Height, Border, ProgressBarColor, perc);
		super(P2Weapon).RenderOverlays(Canvas);
	}
	return;
}

// obj decompile PLPawns.BucketWeapon.Streaming.Tick

function Tick()
{
	local float DeltaTime;

	// End:0x1E
	if(__NFUN_129__(Instigator.PressingFire()))
	{
		__NFUN_113__('EndStream');		
	}
	else
	{
		MilkACow(DeltaTime);
	}
	return;
}

// obj decompile PLPawns.BucketWeapon.TraceFire

function TraceFire()
{
	local float Accuracy;

	return;
}
