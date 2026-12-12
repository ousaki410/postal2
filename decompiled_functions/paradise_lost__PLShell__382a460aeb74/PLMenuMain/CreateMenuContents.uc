Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuMain.CreateMenuContents'
function CreateMenuContents()
{
	super(BaseMenuBig).CreateMenuContents();
	TitleTexture = PLTitleTex;
	AddTitleBitmap(TitleTexture);
	NewChoice = AddChoice(NewGameText, "", ItemFont, ItemAlign);
	// End:0x71
	if(__NFUN_130__(__NFUN_119__(GetGameSingle(), none), GetGameSingle().VerifySeqTime(true)))
	{
		ShellRootWindow(Root).bverified = true;
	}
	LoadChoice = AddChoice(LoadGameText, OptionUnavailableInDemoHelpText, ItemFont, ItemAlign);
	// End:0xC9
	if(FPSPlayer(GetPlayerOwner()).bEnableDebugMenu)
	{
		DebugChoice = AddChoice(DebugText, DebugHelp, ItemFont, ItemAlign);
	}
	// End:0x112
	if(GetGameSingle().IsHoliday('SeasonalAprilFools'))
	{
		DLCChoice = AddChoice(DLCText, "", ItemFont, ItemAlign);
		DLCChoice.SetTextColor(DLCTextColor);
	}
	OptionsChoice = AddChoice(OptionsText, "", ItemFont, ItemAlign);
	ExitChoice = AddChoice(ExitGameText, "", ItemFont, ItemAlign);
	LoadChoice.bActive = __NFUN_129__(GetLevel().IsDemoBuild());
	ShellRootWindow(Root).bFixSave = false;
	AddSocialIcons();
	return;
}
