Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuOptions.CreateMenuContents'
function CreateMenuContents()
{
	super(ShellMenuCW).CreateMenuContents();
	AddTitle(OptionsText, TitleFont, TitleAlign);
	GameChoice = AddChoice(GameOptionsText, GameOptionsHelp, ItemFont, ItemAlign);
	ClassicChoice = AddChoice(ClassicText, ClassicHelp, ItemFont, ItemAlign);
	ControlsChoice = AddChoice(ControlOptionsText, ControlOptionsHelp, ItemFont, ItemAlign);
	VideoChoice = AddChoice(VideoOptionsText, VideoOptionsHelp, ItemFont, ItemAlign);
	AudioChoice = AddChoice(AudioOptionsText, AudioOptionsHelp, ItemFont, ItemAlign);
	PerformanceChoice = AddChoice(PerformanceText, PerformanceHelp, ItemFont, ItemAlign);
	// End:0x124
	if(__NFUN_132__(__NFUN_129__(IsGameMenu()), GetGameSingle().xManager.bMoveAchevements))
	{
		AchChoice = AddChoice(AchText, AchHelp, ItemFont, ItemAlign);
	}
	// End:0x157
	if(GetLevel().IsSteamBuild())
	{
		PurgeChoice = AddChoice(PurgeText, PurgeHelp, ItemFont, ItemAlign);
	}
	// End:0x18C
	if(__NFUN_129__(GetLevel().IsDemoBuild()))
	{
		CreditsChoice = AddChoice(CreditsText, CreditsHelp, ItemFont, ItemAlign);
	}
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	return;
}
