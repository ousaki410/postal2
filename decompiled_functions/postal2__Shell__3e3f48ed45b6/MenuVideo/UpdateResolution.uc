Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuVideo.UpdateResolution'
function UpdateResolution()
{
	local string NewRes;

	NewRes = ResCombo.GetValue();
	// End:0x4D
	if(ShellRootWindow(Root).IsBelowMinRes(NewRes))
	{
		ShellRootWindow(Root).SetLowGameRes(NewRes);		
	}
	else
	{
		ShellRootWindow(Root).ClearLowGameRes();
		SafeRes = GetPlayerOwner().ConsoleCommand("GetCurrentRes");
		bCurrentlyIsFullScreen = bool(GetPlayerOwner().ConsoleCommand("GetFullScreen"));
		// End:0xCB
		if(bCurrentlyIsFullScreen)
		{
			SafeRes = __NFUN_112__(SafeRes, "xF");			
		}
		else
		{
			SafeRes = __NFUN_112__(SafeRes, "xW");
		}
		bDesiredFullScreen = bool(GetPlayerOwner().ConsoleCommand("get ini:Engine.Engine.ViewportManager StartupFullscreen"));
		// End:0x144
		if(bDesiredFullScreen)
		{
			FullScreenFlag = "xF";			
		}
		else
		{
			FullScreenFlag = "xW";
		}
		// End:0x18D
		if(__NFUN_129__(PlatformIsWindows()))
		{
			CurrentDisplayNumber = int(GetPlayerOwner().ConsoleCommand("GETCURRENTDISPLAYNUMBER"));			
		}
		else
		{
			CurrentDisplayNumber = 0;
		}
		SafeDisplayNo = CurrentDisplayNumber;
		// End:0x268
		if(__NFUN_132__(__NFUN_132__(__NFUN_123__(NewRes, SafeRes), __NFUN_243__(bCurrentlyIsFullScreen, bDesiredFullScreen)), __NFUN_181__(DisplayNumberSlider.GetValue(), float(CurrentDisplayNumber))))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_112__(__NFUN_112__("SetRes ", NewRes), FullScreenFlag));
			FOV = float(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Engine.PlayerController DefaultFOV")));
			GetPlayerOwner().ConsoleCommand(__NFUN_168__("fov", string(FOV)));
		}
		bUpdate = false;
		UpdateAvailableResolutions();
		bUpdate = true;
		bCurrentlyIsFullScreen = bool(GetPlayerOwner().ConsoleCommand("GetFullScreen"));
		// End:0x2B9
		if(bCurrentlyIsFullScreen)
		{
			SetGammaSlidersEnabled(true);			
		}
		else
		{
			// End:0x2CC
			if(PlatformIsWindows())
			{
				SetGammaSlidersEnabled(false);				
			}
			else
			{
				SetGammaSlidersEnabled(true);
			}
		}
	}
	return;
}
