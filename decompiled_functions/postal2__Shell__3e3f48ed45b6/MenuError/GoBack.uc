Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuError.GoBack'
function GoBack()
{
	local string CurrentLevel;

	// End:0x0B
	if(bDontClose)
	{
		return;
	}
	bDontClose = true;
	P2Player(GetPlayerOwner()).MyLoadScreen.bTravelRenderMode = true;
	P2Player(GetPlayerOwner()).MyLoadScreen.TravelRenderCount = 0;
	GetPlayerOwner().ConsoleCommand("MenuCancel");
	CurrentLevel = ShellRootWindow(Root).ParseLevelName(Root.GetLevel().GetLocalURL());
	// End:0xCE
	if(__NFUN_124__(__NFUN_234__(CurrentLevel, 4), ".fuk"))
	{
		CurrentLevel = __NFUN_128__(CurrentLevel, __NFUN_147__(__NFUN_125__(CurrentLevel), 4));
	}
	// End:0x128
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(GetGameSingle(), none), __NFUN_123__(__NFUN_235__(CurrentLevel), __NFUN_235__(ShellRootWindow(Root).GetStartupMap()))), __NFUN_129__(__NFUN_124__(CurrentLevel, "Startup"))))
	{
		GetGameSingle().QuitGame();		
	}
	else
	{
		// End:0x168
		if(__NFUN_119__(ShellRootWindow(Root), none))
		{
			GetPlayerOwner().ConsoleCommand(__NFUN_168__("open", ShellRootWindow(Root).GetStartupMap()));			
		}
		else
		{
			GetPlayerOwner().ConsoleCommand("open startup");
		}
		HideMenu();
	}
	P2RootWindow(Root).EnableMenu();
	bDontClose = false;
	Close();
	return;
}
