// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u

// obj decompile (name_conflict)_PLGame.KaraokeMenu.CloseMenu

function CloseMenu()
	{
		Master.RemoveInteraction(self);
		return;
	}

// obj decompile (name_conflict)_PLGame.KaraokeMenu.Initialized

event Initialized()
	{
		super.Initialized();
		// End:0x29
		if(PlayerOwner.Level.IsSteamDeck())
		{
			bSteamDeck = true;
		}
		DesiredItemButton = 0;
		PauseGame();
		return;
	}

// obj decompile (name_conflict)_PLGame.KaraokeMenu.IsHighlightedButton

function IsHighlightedButton()
	{
		local int idx;

		// End:0x19
		if(bSteamDeck)
		{
			return __NFUN_154__(idx, DesiredItemButton);			
		}
		else
		{
			return super.IsHighlightedButton(idx, CanvasScale, pos);
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.KaraokeMenu.LeftClick

function LeftClick()
	{
		// End:0x55
		if(__NFUN_130__(__NFUN_150__(HighlightedButton, SongInfos.Length), SongInfos[HighlightedButton].SongDisabled))
		{
			PlayerOwner.ClientPlaySound(Sound(DynamicLoadObject(DisabledSound[__NFUN_167__(DisabledSound.Length)], Class'Engine.Sound')));
			return;
		}
		// End:0xA0
		if(__NFUN_150__(HighlightedButton, SongInfos.Length))
		{
			PlayerOwner.TriggerEvent(SongInfos[HighlightedButton].EventName, PlayerOwner.Pawn, PlayerOwner.Pawn);
		}
		// End:0xD0
		if(__NFUN_132__(__NFUN_155__(HighlightedButton, -1), __NFUN_154__(HighlightedButton, __NFUN_147__(Buttons.Length, 1))))
		{
			ResumeGame();
			CloseMenu();
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.KaraokeMenu.NextMenuItem

function NextMenuItem()
	{
		local int offset;

		NextButton = -1;
		// End:0x41
		if(__NFUN_154__(HighlightedButton, -1))
		{
			// End:0x37
			if(__NFUN_150__(offset, 0))
			{
				NextButton = __NFUN_147__(Buttons.Length, 1);				
			}
			else
			{
				NextButton = 0;
			}			
		}
		else
		{
			NextButton = __NFUN_146__(HighlightedButton, offset);
			// End:0x70
			if(__NFUN_150__(NextButton, 0))
			{
				NextButton = __NFUN_147__(Buttons.Length, 1);				
			}
			else
			{
				// End:0x87
				if(__NFUN_153__(NextButton, Buttons.Length))
				{
					NextButton = 0;
				}
			}
		}
		// End:0x243
		if(__NFUN_130__(__NFUN_155__(NextButton, -1), __NFUN_129__(bSteamDeck)))
		{
			MouseX = __NFUN_174__(__NFUN_174__(__NFUN_171__(CanvasLeftBound, CanvasClip.X), __NFUN_171__(Buttons[NextButton].pos.X, CanvasDimensions.X)), __NFUN_171__(__NFUN_171__(Buttons[NextButton].Scale.X, 0.5000000), float(ButtonTexture.USize)));
			MouseY = __NFUN_174__(__NFUN_171__(Buttons[NextButton].pos.Y, CanvasDimensions.Y), __NFUN_171__(__NFUN_171__(Buttons[NextButton].Scale.Y, 0.5000000), float(ButtonTexture.VSize)));
			__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__("canvasclip", string(CanvasClip.X)), string(CanvasClip.Y)), "leftbound"), string(CanvasLeftBound)), "mousexy"), string(MouseX)), string(MouseY)));
			IntMouseX = int(MouseX);
			IntMouseY = int(MouseY);
			UWindowRootWindow(Master.BaseMenu).MoveMouse(MouseX, MouseY);
			// End:0x240
			if(PlatformIsWindows())
			{
				ViewportOwner.Actor.ConsoleCommand(__NFUN_168__(__NFUN_168__("SETMOUSE", string(IntMouseX)), string(IntMouseY)));
			}			
		}
		else
		{
			DesiredItemButton = NextButton;
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.KaraokeMenu.PostRender

function PostRender()
	{
		local @NULL Canvas;

		// End:0x1A
		if(__NFUN_132__(__NFUN_114__(SongFont, none), __NFUN_114__(ButtonTexture, none)))
		{
			return;
		}
		// End:0x29
		if(AreAnyRootWindowsRunning())
		{
			CloseMenu();
		}
		Canvas.Style = 1;
		Canvas.Font = SongFont;
		CanvasScale = __NFUN_172__(Canvas.ClipY, 768.0000000);
		TopLeft.X = GetLeftBound(Canvas);
		CanvasLeftBound = TopLeft.X;
		CanvasClip.X = Canvas.ClipX;
		CanvasClip.Y = Canvas.ClipY;
		CanvasDimensions.X = __NFUN_171__(__NFUN_172__(4.0000000, 3.0000000), Canvas.ClipY);
		CanvasDimensions.Y = Canvas.ClipY;
		i = 0;
		J0x108:

		// End:0x39D [Loop If]
		if(__NFUN_150__(i, Buttons.Length))
		{
			// End:0x158
			if(__NFUN_130__(__NFUN_150__(i, SongInfos.Length), SongInfos[i].SongDisabled))
			{
				Canvas.SetDrawColor(128, 128, 128, 255);				
			}
			else
			{
				Canvas.SetDrawColor(255, 255, 255, 255);
			}
			WishButtonPos.X = __NFUN_174__(__NFUN_171__(TopLeft.X, Canvas.ClipX), __NFUN_171__(Buttons[i].pos.X, CanvasDimensions.X));
			WishButtonPos.Y = __NFUN_174__(__NFUN_171__(TopLeft.Y, Canvas.ClipY), __NFUN_171__(Buttons[i].pos.Y, CanvasDimensions.Y));
			Canvas.SetPos(WishButtonPos.X, WishButtonPos.Y);
			DrawTexture(Canvas, ButtonTexture, Buttons[i].Scale, CanvasScale);
			WishButtonTextPos.X = __NFUN_174__(WishButtonPos.X, __NFUN_171__(Buttons[i].TextOffset.X, CanvasDimensions.X));
			WishButtonTextPos.Y = __NFUN_174__(WishButtonPos.Y, __NFUN_171__(Buttons[i].TextOffset.Y, CanvasDimensions.Y));
			// End:0x339
			if(IsHighlightedButton(i, CanvasScale, WishButtonPos))
			{
				bFoundButton = true;
				HighlightedButton = i;
				// End:0x322
				if(__NFUN_130__(__NFUN_150__(i, SongInfos.Length), SongInfos[i].SongDisabled))
				{
					Canvas.SetDrawColor(128, 0, 0, 255);					
				}
				else
				{
					Canvas.SetDrawColor(255, 0, 0, 255);
				}
			}
			Canvas.SetPos(WishButtonTextPos.X, WishButtonTextPos.Y);
			SetCanvasFontScale(Canvas, Buttons[i].TextScale);
			Canvas.__NFUN_465__(Buttons[i].Text);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x108;
		}
		// End:0x3B3
		if(__NFUN_129__(bFoundButton))
		{
			HighlightedButton = -1;
		}
		// End:0x403
		if(__NFUN_119__(CursorTexture, none))
		{
			Canvas.SetPos(ViewportOwner.WindowsMouseX, ViewportOwner.WindowsMouseY);
			DrawTexture(Canvas, CursorTexture, CursorDrawScale, CanvasScale);
		}
		ResetCanvasFontScale(Canvas);
		return;
	}

// obj decompile (name_conflict)_PLGame.KaraokeMenu.execBackButton

function execBackButton()
	{
		ResumeGame();
		CloseMenu();
		return;
	}

// obj decompile (name_conflict)_PLGame.KaraokeMenu.execConfirmButton

function execConfirmButton()
	{
		LeftClick();
		return;
	}

// obj decompile (name_conflict)_PLGame.KaraokeMenu.execMenuButton

function execMenuButton()
	{
		ResumeGame();
		CloseMenu();
		return;
	}

// obj decompile (name_conflict)_PLGame.KaraokeMenu.execMenuDownButton

function execMenuDownButton()
	{
		NextMenuItem(1);
		return;
	}

// obj decompile (name_conflict)_PLGame.KaraokeMenu.execMenuLeftButton

function execMenuLeftButton()
	{
		NextMenuItem(-1);
		return;
	}

// obj decompile (name_conflict)_PLGame.KaraokeMenu.execMenuRightButton

function execMenuRightButton()
	{
		NextMenuItem(1);
		return;
	}

// obj decompile (name_conflict)_PLGame.KaraokeMenu.execMenuUpButton

function execMenuUpButton()
	{
		NextMenuItem(-1);
		return;
	}
