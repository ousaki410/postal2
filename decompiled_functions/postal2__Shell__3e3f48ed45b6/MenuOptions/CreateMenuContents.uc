Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuOptions.CreateMenuContents'
function CreateMenuContents()
{
	super.CreateMenuContents();
	AddTitle(OptionsText, TitleFont, TitleAlign);
	GameChoice = AddChoice(GameOptionsText, GameOptionsHelp, ItemFont, ItemAlign);
	ClassicChoice = AddChoice(ClassicText, ClassicHelp, ItemFont, ItemAlign);
	ControlsChoice = AddChoice(ControlOptionsText, ControlOptionsHelp, ItemFont, ItemAlign);
	VideoChoice = AddChoice(VideoOptionsText, VideoOptionsHelp, ItemFont, ItemAlign);
	AudioChoice = AddChoice(AudioOptionsText, AudioOptionsHelp, ItemFont, ItemAlign);
	PerformanceChoice = AddChoice(PerformanceText, PerformanceHelp, ItemFont, ItemAlign);
	// End:0x144
	if(__NFUN_132__(GetPlayerOwner().GetEntryLevel().GetAchievementManager().GetAchievement('HestonworldEnding'), FPSPlayer(GetPlayerOwner()).bEnableDebugMenu))
	{
		UnlockedChoice = AddChoice(UnlockedText, UnlockedHelp, ItemFont, ItemAlign);		
	}
	else
	{
		LockedChoice = AddChoice(LockedText, LockedHelp, ItemFont, ItemAlign);
	}
	// End:0x1AD
	if(__NFUN_132__(__NFUN_129__(IsGameMenu()), GetGameSingle().xManager.bMoveAchevements))
	{
		AchChoice = AddChoice(AchText, AchHelp, ItemFont, ItemAlign);
	}
	// End:0x1E0
	if(GetLevel().IsSteamBuild())
	{
		PurgeChoice = AddChoice(PurgeText, PurgeHelp, ItemFont, ItemAlign);
	}
	// End:0x215
	if(__NFUN_129__(GetLevel().IsDemoBuild()))
	{
		CreditsChoice = AddChoice(CreditsText, CreditsHelp, ItemFont, ItemAlign);
	}
	BackChoice = AddChoice(BackText, "", ItemFont, ItemAlign, true);
	return;
}
