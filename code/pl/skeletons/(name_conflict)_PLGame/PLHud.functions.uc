// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u

// obj decompile (name_conflict)_PLGame.PLHud.DrawFastForwardFX

function DrawFastForwardFX()
	{
		local @NULL Canvas;

		Canvas.CurX = 0.0000000;
		Canvas.CurY = 0.0000000;
		Canvas.Style = 5;
		Canvas.SetDrawColor(255, 255, 255);
		Canvas.__NFUN_466__(FastForwardEffect, float(Canvas.SizeX), float(Canvas.SizeY), 0.0000000, 0.0000000, float(Canvas.SizeX), float(Canvas.SizeY));
		Canvas.CurX = __NFUN_174__(UltraWideOffsetX, __NFUN_171__(0.0500000, CanvasWidth));
		Canvas.CurY = __NFUN_171__(0.0500000, CanvasHeight);
		Canvas.DrawIcon(FastForwardIcon, 1.0000000);
		return;
	}

// obj decompile (name_conflict)_PLGame.PLHud.DrawFlashbangOverlay

function DrawFlashbangOverlay()
	{
		local @NULL Canvas;

		FlashbangTime = __NFUN_175__(Level.TimeSeconds, FlashbangStartTime);
		// End:0xE1
		if(__NFUN_176__(FlashbangTime, 1.0000000))
		{
			Canvas.SetDrawColor(255, 255, 255, byte(__NFUN_175__(float(256), __NFUN_172__(__NFUN_171__(float(255), FlashbangTime), 1.0000000))));
			Canvas.Style = 5;
			Canvas.SetPos(0.0000000, 0.0000000);
			Canvas.__NFUN_466__(FlashbangFill, float(Canvas.SizeX), float(Canvas.SizeY), 0.0000000, 0.0000000, float(FlashbangFill.USize), float(FlashbangFill.VSize));
		}
		// End:0x193
		if(__NFUN_176__(FlashbangTime, __NFUN_175__(7.5000000, 1.0000000)))
		{
			Canvas.SetDrawColor(255, 255, 255, 0);
			Canvas.Style = 1;
			Canvas.SetPos(0.0000000, 0.0000000);
			Canvas.__NFUN_466__(FlashbangOverlay, float(Canvas.SizeX), float(Canvas.SizeY), 0.0000000, 0.0000000, float(FlashbangOverlay.USize), float(FlashbangOverlay.VSize));
		}
		// End:0x26E
		if(__NFUN_179__(FlashbangTime, __NFUN_175__(7.5000000, 1.0000000)))
		{
			Canvas.SetDrawColor(255, 255, 255, byte(__NFUN_175__(float(256), __NFUN_172__(__NFUN_171__(float(255), __NFUN_175__(FlashbangTime, __NFUN_175__(7.5000000, 1.0000000))), 1.0000000))));
			Canvas.Style = 5;
			Canvas.SetPos(0.0000000, 0.0000000);
			Canvas.__NFUN_466__(FlashbangOverlay, float(Canvas.SizeX), float(Canvas.SizeY), 0.0000000, 0.0000000, float(FlashbangOverlay.USize), float(FlashbangOverlay.VSize));
		}
		// End:0x29C
		if(__NFUN_177__(FlashbangTime, 7.5000000))
		{
			FlashbangStartTime = 0.0000000;
			OurPlayer.RemoveCameraEffect(FlashbangEffect);
		}
		Canvas.Style = 1;
		return;
	}

// obj decompile (name_conflict)_PLGame.PLHud.DrawPlayerStatus

simulated function DrawPlayerStatus()
	{
		local @NULL Canvas;

		bResult = super(P2HUD).DrawPlayerStatus(Canvas, bCriticalInfoOnly);
		// End:0x39
		if(bResult)
		{
			// End:0x39
			if(__NFUN_177__(FlashbangStartTime, float(0)))
			{
				DrawFlashbangOverlay(Canvas);
			}
		}
		return bResult;
		return;
	}

// obj decompile (name_conflict)_PLGame.PLHud.HitByFlashBang

function HitByFlashBang()
	{
		// End:0x21
		if(__NFUN_181__(FlashbangStartTime, float(0)))
		{
			OurPlayer.RemoveCameraEffect(FlashbangEffect);
		}
		FlashbangStartTime = Level.TimeSeconds;
		OurPlayer.AddCameraEffect(FlashbangEffect);
		PlayFlashbangSound(FlashbangRing, 7.5000000);
		return;
	}

// obj decompile (name_conflict)_PLGame.PLHud.PostRender

simulated event PostRender()
	{
		local @NULL Canvas;

		// End:0x19
		if(PLDudePlayer(Owner).bUsingMountedWeapon)
		{
			return;
		}
		// End:0xB8
		if(__NFUN_130__(__NFUN_132__(__NFUN_114__(OurPlayer.CurrentScreen, none), OurPlayer.CurrentScreen.ShouldDrawHUD()), __NFUN_129__(AreAnyRootWindowsRunning())))
		{
			// End:0xB8
			if(__NFUN_129__(PlayerOwner.bBehindView))
			{
				// End:0xB8
				if(__NFUN_130__(__NFUN_119__(PLPostalDude(PawnOwner), none), __NFUN_119__(PLPostalDude(PawnOwner).LeftHandBird, none)))
				{
					PLPostalDude(PawnOwner).LeftHandBird.RenderOverlays(Canvas);
				}
			}
		}
		// End:0xD5
		if(__NFUN_155__(int(StartActive), 0))
		{
			DrawSwirl(Canvas, startinjuries);
		}
		// End:0xF2
		if(__NFUN_155__(int(WalkActive), 0))
		{
			DrawSwirl(Canvas, walkinjuries);
		}
		// End:0x10F
		if(__NFUN_155__(int(StopActive), 0))
		{
			DrawSwirl(Canvas, stopinjuries);
		}
		SM = OurPlayer.GetCurrentSceneManager();
		// End:0x17C
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(SM, none), __NFUN_129__(SM.bLetPlayerSkip)), SM.bLetPlayerFastForward), __NFUN_154__(int(OurPlayer.bWantsToSkip), 1)))
		{
			DrawFastForwardFX(Canvas);
		}
		super.PostRender(Canvas);
		return;
	}

// obj decompile (name_conflict)_PLGame.PLHud.StopHeadInjury

function StopHeadInjury()
	{
		local int i;

		StopActive = 0;
		StopSwirlOnAlpha(walkinjuries, true);
		return;
	}
