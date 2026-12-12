Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuGame.CreateMenuContents'
function CreateMenuContents()
{
	local string OptionsHelpText;

	super(BaseMenuBig).CreateMenuContents();
	bOptionsActive = true;
	bLoadActive = true;
	bSaveActive = true;
	// End:0x6A
	if(GetGameSingle().IsCinematic())
	{
		OptionsHelpText = DisabledForCinematicHelpText;
		bOptionsActive = false;
		LoadHelpText = DisabledForCinematicHelpText;
		SaveHelpText = DisabledForCinematicHelpText;
		bLoadActive = false;
		bSaveActive = false;
	}
	// End:0x9D
	if(__NFUN_129__(GetGameSingle().IsSaveAllowed(P2Player(GetPlayerOwner()))))
	{
		bSaveActive = false;
		SaveHelpText = DisabledNowText;
	}
	// End:0xD6
	if(GetLevel().IsDemoBuild())
	{
		LoadHelpText = OptionUnavailableInDemoHelpText;
		SaveHelpText = OptionUnavailableInDemoHelpText;
		bLoadActive = false;
		bSaveActive = false;
	}
	AddTitleBitmap(TitleTexture);
	// End:0x139
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(GetGameSingle(), none), GetGameSingle().FinallyOver()), __NFUN_129__(GetLevel().IsDemoBuild())))
	{
		CheatsChoice = AddChoice(CheatsText, CheatsHelp, ItemFont, ItemAlign);
	}
	// End:0x171
	if(FPSPlayer(GetPlayerOwner()).bEnableDebugMenu)
	{
		DebugChoice = AddChoice(DebugText, DebugHelp, ItemFont, ItemAlign);
	}
	SaveChoice = AddChoice(SaveText, SaveHelpText, ItemFont, ItemAlign);
	LoadChoice = AddChoice(LoadGameText, LoadHelpText, ItemFont, ItemAlign);
	OptionsChoice = AddChoice(OptionsText, OptionsHelpText, ItemFont, ItemAlign);
	AchChoice = AddChoice(AchText, AchHelpText, ItemFont, ItemAlign);
	QuitChoice = AddChoice(QuitText, "", ItemFont, ItemAlign);
	DesktopQuitChoice = AddChoice(DesktopQuitText, "", ItemFont, ItemAlign);
	ResumeChoice = AddChoice(ResumeText, "", ItemFont, ItemAlign);
	OptionsChoice.bActive = bOptionsActive;
	SaveChoice.bActive = bSaveActive;
	LoadChoice.bActive = bLoadActive;
	return;
}
