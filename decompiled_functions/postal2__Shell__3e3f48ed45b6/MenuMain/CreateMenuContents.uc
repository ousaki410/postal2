Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuMain.CreateMenuContents'
function CreateMenuContents()
{
	super.CreateMenuContents();
	// End:0x4C
	if(PlatformIsSteamDeck())
	{
		__NFUN_231__("Test - PlatformIsSteamDeck() worked and returned TRUE.");		
	}
	else
	{
		__NFUN_231__("Test - PlatformIsSteamDeck() worked and returned FALSE.");
	}
	// End:0xA1
	if(__NFUN_114__(Class, Class'Shell.MenuMain'))
	{
		TitleTexture = default.TitleTexture;
	}
	AddTitleBitmap(TitleTexture);
	NewChoice = AddChoice(NewGameText, NewGameHelp, ItemFont, ItemAlign);
	// End:0x104
	if(__NFUN_130__(__NFUN_119__(GetGameSingle(), none), GetGameSingle().VerifySeqTime(true)))
	{
		ShellRootWindow(Root).bverified = true;
	}
	LoadChoice = AddChoice(LoadGameText, LoadGameHelp, ItemFont, ItemAlign);
	// End:0x15C
	if(FPSPlayer(GetPlayerOwner()).bEnableDebugMenu)
	{
		DebugChoice = AddChoice(DebugText, DebugHelp, ItemFont, ItemAlign);
	}
	// End:0x185
	if(bShowMP)
	{
		MultiChoice = AddChoice(MultiText, MultiHelp, ItemFont, ItemAlign);
	}
	// End:0x1B1
	if(BuyParadiseLost())
	{
		ActualDLCChoice = AddChoice(ActualDLCText, ActualDLCHelp, ItemFont, ItemAlign);		
	}
	else
	{
		// End:0x1DA
		if(PlatformIsWindows())
		{
			LaunchPLChoice = AddChoice(LaunchPLText, LaunchPLHelp, ItemFont, ItemAlign);
		}
	}
	// End:0x21D
	if(__NFUN_130__(GetLevel().SteamOwnsDLC(-1), PlatformIsWindows()))
	{
		LaunchEDChoice = AddChoice(LaunchEDText, LaunchEDHelp, ItemFont, ItemAlign);
	}
	// End:0x27A
	if(GetGameSingle().IsHoliday('SeasonalAprilFools'))
	{
		DLCChoice = AddChoice(DLCText, "", ItemFont, ItemAlign);
		DLCChoice.SetTextColor(DLCTextColor);
		DLCChoice.SetHighlightTextColor(DLCHighlightTextColor);
	}
	OptionsChoice = AddChoice(OptionsText, "", ItemFont, ItemAlign);
	ExitChoice = AddChoice(ExitGameText, "", ItemFont, ItemAlign);
	LoadChoice.bActive = __NFUN_129__(GetLevel().IsDemoBuild());
	ShellRootWindow(Root).bFixSave = false;
	AddSocialIcons();
	return;
}
