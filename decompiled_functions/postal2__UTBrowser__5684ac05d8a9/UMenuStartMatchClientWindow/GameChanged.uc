Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuStartMatchClientWindow.GameChanged'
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
	MapWindow.LoadMapList();
	return;
}
