Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuVideo.LoadValues'
function LoadValues()
{
	local float val;

	aDefaultPaths[__NFUN_165__(iDef)] = "ini:Engine.Engine.ViewportManager Brightness";
	aDefaultPaths[__NFUN_165__(iDef)] = "ini:Engine.Engine.ViewportManager Contrast";
	aDefaultPaths[__NFUN_165__(iDef)] = "ini:Engine.Engine.ViewportManager Gamma";
	aDefaultPaths[__NFUN_165__(iDef)] = "ini:Engine.Engine.RenderDevice Use16bit";
	aDefaultPaths[__NFUN_165__(iDef)] = "Postal2Game.P2GameInfo bWidescreenStretch";
	aDefaultPaths[__NFUN_165__(iDef)] = "ini:Engine.Engine.RenderDevice UseVSync";
	aDefaultPaths[__NFUN_165__(iDef)] = "D3DDrv.D3DRenderDevice UseTripleBuffering";
	StoreDefaultValues();
	bUpdate = false;
	bAsk = false;
	WindowModeCombo.Clear();
	WindowModeCombo.AddItem(WindowModeSettings[0]);
	// End:0x1E9
	if(__NFUN_129__(PlatformIsSteamDeck()))
	{
		WindowModeCombo.AddItem(WindowModeSettings[1]);
	}
	WindowModeCombo.AddItem(WindowModeSettings[2]);
	flag = bool(GetPlayerOwner().ConsoleCommand("GetFullScreen"));
	// End:0x254
	if(flag)
	{
		WindowModeCombo.SetValue(WindowModeSettings[int(1)]);
		SetGammaSlidersEnabled(true);		
	}
	else
	{
		// End:0x2C9
		if(bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "ini:Engine.Engine.ViewportManager FullscreenWindowed"))))
		{
			WindowModeCombo.SetValue(WindowModeSettings[int(2)]);
			SetGammaSlidersEnabled(false);			
		}
		else
		{
			WindowModeCombo.SetValue(WindowModeSettings[int(0)]);
			SetGammaSlidersEnabled(false);
		}
	}
	// End:0x397
	if(__NFUN_119__(DisplayNumberSlider, none))
	{
		intval = __NFUN_250__(0, __NFUN_147__(int(GetPlayerOwner().ConsoleCommand("GetDisplayCount")), 1));
		DisplayNumberSlider.SetRange(0.0000000, float(intval), 1);
		// End:0x372
		if(__NFUN_154__(intval, 0))
		{
			DisplayNumberSlider.bActive = false;
			DisplayNumberSlider.SetHelpText(DisplayNumberSliderHelpInactive);			
		}
		else
		{
			DisplayNumberSlider.bActive = true;
			DisplayNumberSlider.SetHelpText(DisplayNumberSliderHelp);
		}
	}
	TripleBufferCheckbox.SetValue(bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "D3DDrv.D3DRenderDevice UseTripleBuffering"))));
	OpenGLCheckbox.SetValue(bool(GetPlayerOwner().ConsoleCommand("GETRENDERDEVICEOGL")));
	WidescreenStretchCheckbox.SetValue(bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo bWidescreenStretch"))));
	ResCombo.Clear();
	UpdateAvailableResolutions();
	Str = ShellRootWindow(Root).GetLowGameRes();
	// End:0x4D2
	if(__NFUN_122__(Str, ""))
	{
		Str = GetPlayerOwner().ConsoleCommand("GetCurrentRes");
	}
	ResCombo.SetValue(Str);
	val = float(int(__NFUN_171__(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "ini:Engine.Engine.ViewportManager Brightness"))), float(10))));
	BrightnessSlider.SetValue(val);
	val = float(int(__NFUN_171__(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "ini:Engine.Engine.ViewportManager Contrast"))), float(10))));
	ContrastSlider.SetValue(val);
	val = float(int(__NFUN_171__(float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "ini:Engine.Engine.ViewportManager Gamma"))), float(10))));
	GammaSlider.SetValue(val);
	bUpdate = true;
	bAsk = true;
	return;
}
