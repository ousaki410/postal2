Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuStartMatchClientWindow.FillInGameCombo'
function FillInGameCombo()
{
	local int ReturnValue;

	i = 0;
	TempClass = Class'MultiBase.MPGameInfo';
	GetPlayerOwner().GetNextIntDesc("MpGameInfo", 0, NextGame, NextCategory);
	J0x39:

	// End:0xCC [Loop If]
	if(__NFUN_123__(NextGame, ""))
	{
		TempGames[i] = NextGame;
		__NFUN_165__(i);
		// End:0x9E
		if(__NFUN_154__(i, 256))
		{
			__NFUN_231__("More than 256 gameinfos listed in int files");
			// [Explicit Break]
			goto J0xCC;
		}
		GetPlayerOwner().GetNextIntDesc("MpGameInfo", i, NextGame, NextCategory);
		// [Loop Continue]
		goto J0x39;
	}
	J0xCC:

	i = 0;
	J0xD3:

	// End:0x198 [Loop If]
	if(__NFUN_150__(i, 256))
	{
		// End:0x18E
		if(__NFUN_123__(TempGames[i], ""))
		{
			Games[MaxGames] = TempGames[i];
			// End:0x149
			if(__NFUN_130__(__NFUN_129__(bFoundSavedGameClass), __NFUN_124__(Games[MaxGames], BotmatchParent.GameType)))
			{
				bFoundSavedGameClass = true;
				Selection = MaxGames;
			}
			TempClass = Class<GameInfo>(DynamicLoadObject(Games[MaxGames], Class'Core.Class'));
			GameCombo.AddItem(TempClass.default.GameName);
			__NFUN_165__(MaxGames);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xD3;
	}
	return Selection;
	return;
}
