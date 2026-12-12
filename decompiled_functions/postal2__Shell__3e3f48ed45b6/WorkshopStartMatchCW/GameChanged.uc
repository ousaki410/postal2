Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopStartMatchCW.GameChanged'
function GameChanged()
{
	local int CurrentGame;

	// End:0x18
	if(__NFUN_132__(__NFUN_129__(Initialized), InGameChanged))
	{
		return;
	}
	CurrentGame = GameCombo.GetSelectedIndex();
	// End:0x4D
	if(__NFUN_122__(BotmatchParent.GameType, Games[CurrentGame]))
	{
		return;
	}
	MapWindow.SaveConfigs();
	Initialized = false;
	InGameChanged = true;
	BotmatchParent.GameType = Games[CurrentGame];
	// End:0xB2
	if(__NFUN_119__(BotmatchParent.GameClass, none))
	{
		BotmatchParent.GameClass.static.StaticSaveConfig();
	}
	BotmatchParent.GameClass = Class<GameInfo>(DynamicLoadObject(BotmatchParent.GameType, Class'Core.Class'));
	// End:0x17A
	if(__NFUN_114__(BotmatchParent.GameClass, none))
	{
		__NFUN_166__(MaxGames);
		// End:0x14A
		if(__NFUN_151__(MaxGames, CurrentGame))
		{
			i = CurrentGame;
			J0x114:

			// End:0x147 [Loop If]
			if(__NFUN_150__(i, MaxGames))
			{
				Games[i] = Games[__NFUN_146__(i, 1)];
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x114;
			}			
		}
		else
		{
			// End:0x15C
			if(__NFUN_151__(CurrentGame, 0))
			{
				__NFUN_166__(CurrentGame);
			}
		}
		GameCombo.SetSelectedIndex(CurrentGame);
		InGameChanged = false;
		return;
	}
	Initialized = true;
	BotmatchParent.GameChanged();
	InGameChanged = false;
	UseClass = Class<P2GameInfoSingle>(BotmatchParent.GameClass);
	Desc = UseClass.default.GameDescription;
	// End:0x1DD
	if(__NFUN_122__(Desc, ""))
	{
		Desc = GameDescriptionMissingText;
	}
	GameSummaryWindow.Clear();
	GameSummaryWindow.AddText(Desc);
	// End:0x239
	if(__NFUN_129__(UseClass.default.bAllowClassicGame))
	{
		ClassicCheck.bDisabled = true;
		ClassicCheck.bChecked = false;		
	}
	else
	{
		ClassicCheck.bDisabled = false;
	}
	// End:0x2BE
	if(__NFUN_132__(__NFUN_132__(__NFUN_122__(UseClass.default.IntroURL, UseClass.default.StartFirstDayURL), __NFUN_122__(UseClass.default.StartFirstDayURL, "")), __NFUN_122__(UseClass.default.IntroURL, "")))
	{
		SkipCheck.bDisabled = true;
		SkipCheck.bChecked = false;		
	}
	else
	{
		SkipCheck.bDisabled = false;
	}
	return;
}
