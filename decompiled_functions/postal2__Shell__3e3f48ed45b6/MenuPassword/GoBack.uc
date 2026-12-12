Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuPassword.GoBack'
function GoBack()
{
	local string CurrentLevel;

	// End:0x28
	if(__NFUN_129__(bDontCancel))
	{
		GetPlayerOwner().ConsoleCommand("MenuCancel");
	}
	CurrentLevel = ShellRootWindow(Root).ParseLevelName(Root.GetLevel().GetLocalURL());
	// End:0x87
	if(__NFUN_124__(__NFUN_234__(CurrentLevel, 4), ".fuk"))
	{
		CurrentLevel = __NFUN_128__(CurrentLevel, __NFUN_147__(__NFUN_125__(CurrentLevel), 4));
	}
	// End:0xCA
	if(__NFUN_130__(__NFUN_119__(GetGameSingle(), none), __NFUN_123__(__NFUN_235__(CurrentLevel), __NFUN_235__(ShellRootWindow(Root).GetStartupMap()))))
	{
		GetGameSingle().QuitGame();		
	}
	else
	{
		// End:0x17E
		if(__NFUN_124__(CurrentLevel, "Entry"))
		{
			GetPlayerOwner().ConsoleCommand("disconnect");
			P2RootWindow(Root).HideMenu();
			GamePath = "GameTypes.GameSinglePlayer";
			GetPlayerOwner().ClientTravel(__NFUN_112__(__NFUN_112__(ShellRootWindow(Root).GetStartupMap(), ".fuk?Mutator=?Workshop=0?Game="), GamePath), 0, false);
		}
	}
	P2RootWindow(Root).EnableMenu();
	super.GoBack();
	return;
}
