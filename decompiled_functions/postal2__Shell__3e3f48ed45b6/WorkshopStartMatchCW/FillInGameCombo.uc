Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopStartMatchCW.FillInGameCombo'
function FillInGameCombo()
{
	local int ReturnValue;

	i = 0;
	TempClass = Class'Postal2Game.P2GameInfoSingle';
	GetPlayerOwner().GetNextIntDesc("P2GameInfoSingle", 0, NextGame, NextCategory);
	J0x3F:

	// End:0x140 [Loop If]
	if(__NFUN_123__(NextGame, ""))
	{
		bAlreadyHave = false;
		j = 0;
		J0x5A:

		// End:0xA8 [Loop If]
		if(__NFUN_150__(j, 256))
		{
			// End:0x9E
			if(__NFUN_122__(TempGames[j], NextGame))
			{
				bAlreadyHave = true;
				__NFUN_232__(__NFUN_168__("Already have:", NextGame));
			}
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x5A;
		}
		// End:0xC4
		if(__NFUN_129__(bAlreadyHave))
		{
			TempGames[i] = NextGame;
		}
		__NFUN_165__(i);
		// End:0x10C
		if(__NFUN_154__(i, 256))
		{
			__NFUN_232__("More than 256 gameinfos listed in int files");
			// [Explicit Break]
			goto J0x140;
		}
		GetPlayerOwner().GetNextIntDesc("P2GameInfoSingle", i, NextGame, NextCategory);
		// [Loop Continue]
		goto J0x3F;
	}
	J0x140:

	i = 0;
	J0x147:

	// End:0x217 [Loop If]
	if(__NFUN_150__(i, 256))
	{
		// End:0x20D
		if(__NFUN_123__(TempGames[i], ""))
		{
			Games[MaxGames] = TempGames[i];
			// End:0x1BD
			if(__NFUN_130__(__NFUN_129__(bFoundSavedGameClass), __NFUN_124__(Games[MaxGames], BotmatchParent.GameType)))
			{
				bFoundSavedGameClass = true;
				Selection = MaxGames;
			}
			TempClass = Class<GameInfo>(DynamicLoadObject(Games[MaxGames], Class'Core.Class'));
			// End:0x20D
			if(__NFUN_119__(TempClass, none))
			{
				GameCombo.AddItem(TempClass.default.GameName);
				__NFUN_165__(MaxGames);
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x147;
	}
	return Selection;
	return;
}
