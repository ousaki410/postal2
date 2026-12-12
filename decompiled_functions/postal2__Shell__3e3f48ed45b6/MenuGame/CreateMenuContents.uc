Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuGame.CreateMenuContents'
function CreateMenuContents()
{
	local string OptionsHelpText;

	super.CreateMenuContents();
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
	// End:0x204
	if(GetGameSingle().GetWorkshopGame())
	{
		WorkshopChoice = AddChoice(WorkshopText, WorkshopHelpText, ItemFont, ItemAlign);
	}
	// End:0x242
	if(__NFUN_129__(GetGameSingle().xManager.bMoveAchevements))
	{
		AchChoice = AddChoice(AchText, AchHelpText, ItemFont, ItemAlign);
	}
	QuitChoice = AddChoice(QuitText, "", ItemFont, ItemAlign);
	DesktopQuitChoice = AddChoice(DesktopQuitText, "", ItemFont, ItemAlign);
	ResumeChoice = AddChoice(ResumeText, "", ItemFont, ItemAlign);
	OptionsChoice.bActive = bOptionsActive;
	SaveChoice.bActive = bSaveActive;
	LoadChoice.bActive = bLoadActive;
	return;
}
