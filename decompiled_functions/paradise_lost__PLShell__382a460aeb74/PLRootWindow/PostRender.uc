Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLRootWindow.PostRender'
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
