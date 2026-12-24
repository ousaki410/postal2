// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLGame.u

// obj decompile PLGame.TWPHud.DoCoreyHeadInjury

function DoCoreyHeadInjury()
	{
		local int i;

		i = 0;
		J0x07:

		// End:0x38 [Loop If]
		if(__NFUN_150__(i, coreyinjuries.Length))
		{
			coreyinjuries[i] = default.coreyinjuries[i];
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x07;
		}
		CoreyActive = 1;
		StopSwirlOnAlpha(startinjuries, true);
		StartActive = 0;
		return;
	}

// obj decompile PLGame.TWPHud.DoWalkHeadInjury

function DoWalkHeadInjury()
	{
		// End:0x44
		if(__NFUN_130__(__NFUN_119__(TWPGameInfo(Level.Game), none), TWPGameInfo(Level.Game).IsSecondWeek()))
		{
			DoCoreyHeadInjury();			
		}
		else
		{
			super(P2HUD).DoWalkHeadInjury();
		}
		return;
	}

// obj decompile PLGame.TWPHud.DrawFastForwardFX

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

// obj decompile PLGame.TWPHud.DrawFlashbangOverlay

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

// obj decompile PLGame.TWPHud.DrawPlayerStatus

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

// obj decompile PLGame.TWPHud.HitByFlashBang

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

// obj decompile PLGame.TWPHud.PostRender

simulated event PostRender()
	{
		local @NULL Canvas;

		// End:0x19
		if(TWPDudePlayer(Owner).bUsingMountedWeapon)
		{
			return;
		}
		// End:0x36
		if(__NFUN_155__(int(CoreyActive), 0))
		{
			DrawSwirl(Canvas, coreyinjuries);
		}
		super.PostRender(Canvas);
		return;
	}

// obj decompile PLGame.TWPHud.StopCoreyHeadInjury

function StopCoreyHeadInjury()
	{
		local int i;

		StopActive = 0;
		StopSwirlOnAlpha(coreyinjuries, true);
		return;
	}

// obj decompile PLGame.TWPHud.StopHeadInjury

function StopHeadInjury()
	{
		// End:0x44
		if(__NFUN_130__(__NFUN_119__(TWPGameInfo(Level.Game), none), TWPGameInfo(Level.Game).IsSecondWeek()))
		{
			StopCoreyHeadInjury();			
		}
		else
		{
			super(P2HUD).StopHeadInjury();
		}
		return;
	}

// obj decompile PLGame.TWPHud.StopSwirls

function StopSwirls()
	{
		StartActive = 0;
		WalkActive = 0;
		StopActive = 0;
		GaryActive = 0;
		CoreyActive = 0;
		return;
	}

// obj decompile PLGame.TWPHud.Tick

function Tick()
	{
		local float DeltaTime;

		// End:0x0D
		if(__NFUN_114__(OurPlayer, none))
		{
			return;
		}
		// End:0x2F
		if(__NFUN_155__(int(CoreyActive), 0))
		{
			MoveSwirl(coreyinjuries, CoreyActive, DeltaTime);
		}
		super(P2HUD).Tick(DeltaTime);
		return;
	}
