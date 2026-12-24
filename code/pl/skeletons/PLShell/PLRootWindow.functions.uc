// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLShell.u

// obj decompile PLShell.PLRootWindow.GetMainMenuClass

function GetMainMenuClass()
{
	local Class ReturnValue;

	// End:0x0E
	if(__NFUN_114__(GetGameSingle(), none))
	{
		return none;
	}
	// End:0x43
	if(__NFUN_281__('MainMenuShowingVirgin'))
	{
		MainMenuClass = Class<BaseMenuBig>(DynamicLoadObject(string(GetGameSingle().StartMenuName), Class'Core.Class'));		
	}
	else
	{
		MainMenuClass = Class<BaseMenuBig>(DynamicLoadObject(string(GetGameSingle().MainMenuName), Class'Core.Class'));
	}
	// End:0x8F
	if(__NFUN_130__(__NFUN_119__(MainMenuClass, none), __NFUN_119__(MainMenuClass, Class'shell.MenuMain')))
	{
		return MainMenuClass;		
	}
	else
	{
		return Class'PLShell.PLMenuMain';
	}
	return;
}

// obj decompile PLShell.PLRootWindow.IsParadiseLost

function IsParadiseLost()
{
	local bool ReturnValue;

	return true;
	return;
}

// obj decompile PLShell.PLRootWindow.PostRender

function PostRender()
{
	local @NULL Canvas;

	LI = Root.GetLevel();
	CurrentLevel = ParseLevelName(LI.GetLocalURL());
	// End:0x5C
	if(__NFUN_124__(__NFUN_234__(CurrentLevel, 4), ".fuk"))
	{
		CurrentLevel = __NFUN_128__(CurrentLevel, __NFUN_147__(__NFUN_125__(CurrentLevel), 4));
	}
	// End:0x233
	if(__NFUN_130__(__NFUN_132__(__NFUN_124__(CurrentLevel, "Entry"), __NFUN_124__(CurrentLevel, "Index")), bLaunchedMultiplayer))
	{
		// End:0xDB
		if(__NFUN_132__(__NFUN_154__(LoadingTexture.USize, 0), __NFUN_154__(LoadingTexture.VSize, 0)))
		{
			i = __NFUN_126__(string(LoadingTexture), ".");
			SetLoadingTexture(__NFUN_128__(string(LoadingTexture), i));
		}
		Canvas.Style = 1;
		Canvas.SetDrawColor(255, 255, 255, 255);
		Canvas.SetPos(0.0000000, 0.0000000);
		Canvas.__NFUN_466__(LoadingTexture, Canvas.ClipX, Canvas.ClipY, 0.0000000, 0.0000000, float(LoadingTexture.USize), float(LoadingTexture.VSize));
		// End:0x1C4
		if(__NFUN_130__(__NFUN_119__(MenuConnecting(MyMenu), none), __NFUN_154__(int(Root.GetLevel().LevelAction), int(3))))
		{
			MyMenu.Close();
			MyMenu = none;
			HideMenu();
		}
		// End:0x228
		if(__NFUN_129__(__NFUN_281__('MenuShowing')))
		{
			// End:0x207
			if(__NFUN_154__(int(Root.GetLevel().LevelAction), int(3)))
			{
				DrawStatusMessage(Canvas, ConnectingMessage);				
			}
			else
			{
				DrawStatusMessage(Canvas, LoadingMessage);
				// End:0x228
				if(__NFUN_129__(bDisabled))
				{
					DisableMenu();
				}
			}
		}
		bShowedLoadTexture = true;		
	}
	else
	{
		// End:0x265
		if(__NFUN_130__(bShowedLoadTexture, __NFUN_123__(__NFUN_235__(CurrentLevel), __NFUN_235__(GetStartupMap()))))
		{
			LoadingTexture = default.LoadingTexture;
			bShowedLoadTexture = false;
		}
	}
	DrawWorkshopStatus(Canvas);
	// End:0x551
	if(__NFUN_281__('MenuShowing'))
	{
		super(UWindowRootWindow).PostRender(Canvas);
		// End:0x2D4
		if(__NFUN_114__(MyFont, none))
		{
			MyFont = FontInfo(ViewportOwner.Actor.__NFUN_278__(Class<Actor>(DynamicLoadObject(FontInfoClass, Class'Core.Class')), ViewportOwner.Actor));
		}
		// End:0x443
		if(__NFUN_114__(MyMenu.Class, GetMainMenuClass()))
		{
			MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(0.0200000, Canvas.ClipX), __NFUN_171__(0.9600000, Canvas.ClipY), __NFUN_112__(__NFUN_112__(__NFUN_112__(InstalledDescription, "-"), EngineVersion), HotfixText), 0, true, 0);
			MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(0.9800000, Canvas.ClipX), __NFUN_171__(0.9400000, Canvas.ClipY), "Copyright 2003-2015 RWS  All Rights Reserved", 0, true, 1);
			MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(0.9800000, Canvas.ClipX), __NFUN_171__(0.9600000, Canvas.ClipY), "Seek Irony - www.SeekIrony.com", 0, true, 1);
		}
		// End:0x4A4
		if(__NFUN_123__(HelpText, ""))
		{
			MyFont.DrawTextEx(Canvas, Canvas.ClipX, __NFUN_171__(0.9800000, Canvas.ClipX), __NFUN_171__(0.9400000, Canvas.ClipY), HelpText, 0, true, 1);
		}
		// End:0x551
		if(bPrecache)
		{
			Canvas.Style = 1;
			Canvas.SetDrawColor(255, 255, 255, 255);
			Canvas.SetPos(0.0000000, 0.0000000);
			Canvas.__NFUN_466__(BlackBox, float(Canvas.SizeX), float(Canvas.SizeY), 0.0000000, 0.0000000, float(BlackBox.USize), float(BlackBox.VSize));
			bDidPrecache = true;
		}
	}
	return;
}

// obj decompile PLShell.PLRootWindow.QuitCurrentGame

function QuitCurrentGame()
{
	// End:0x60
	if(__NFUN_119__(CreditsGameInfo(GetGameSingle()), none))
	{
		EndingGame();
		bDontPauseOrUnPause = true;
		bMainMenuShownViaESC = false;
		GetPlayerOwner().ConsoleCommand("open startup?Game=PLGame.PLGameInfo");		
	}
	else
	{
		super.QuitCurrentGame();
	}
	return;
}
