Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellRootWindow.ShowMenu'
function ShowMenu()
{
	local string CurrentLevel;

	bWasVirgin = bVirgin;
	// End:0x20
	if(__NFUN_129__(bPrecache))
	{
		bVirgin = false;
	}
	CurrentLevel = ParseLevelName(Root.GetLevel().GetLocalURL());
	// End:0x71
	if(__NFUN_124__(__NFUN_234__(CurrentLevel, 4), ".fuk"))
	{
		CurrentLevel = __NFUN_128__(CurrentLevel, __NFUN_147__(__NFUN_125__(CurrentLevel), 4));
	}
	// End:0xA5
	if(__NFUN_132__(__NFUN_124__(CurrentLevel, GetStartupMap()), __NFUN_124__(__NFUN_128__(CurrentLevel, 7), "Startup")))
	{
		bGameMenu = false;		
	}
	else
	{
		bGameMenu = true;
	}
	// End:0xC0
	if(bGameMenu)
	{
		__NFUN_113__('GameMenuShowing');		
	}
	else
	{
		// End:0xD3
		if(bWasVirgin)
		{
			__NFUN_113__('MainMenuShowingVirgin');			
		}
		else
		{
			__NFUN_113__('MainMenuShowing');
		}
	}
	LastConfirmTime = 0.0000000;
	LastBackTime = 0.0000000;
	dp = DudePlayer(GetPlayerOwner());
	// End:0x11B
	if(__NFUN_119__(dp, none))
	{
		dp.HideWeaponSelector();
	}
	// End:0x145
	if(bWasVirgin)
	{
		InstalledCountry = GetCountryCode();
		GetGameSingle().CountryCodeCheck(InstalledCountry);
	}
	return;
}
