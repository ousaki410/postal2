Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuStart.LoadValues'
function LoadValues()
{
	local float val;

	PSG = P2GameInfoSingle(GetPlayerOwner().Level.Game);
	bUpdate = false;
	// End:0x95
	if(__NFUN_119__(DayCombo, none))
	{
		DayCombo.Clear();
		i = 0;
		J0x4C:

		// End:0x7F [Loop If]
		if(__NFUN_150__(i, MaxDays))
		{
			DayCombo.AddItem(Days[i]);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x4C;
		}
		DayCombo.SetValue(Days[0]);
	}
	// End:0x1A3
	if(__NFUN_119__(DifficultyCombo, none))
	{
		DifficultyCombo.Clear();
		i = 0;
		J0xB6:

		// End:0xEF [Loop If]
		if(__NFUN_150__(i, 16))
		{
			DifficultyCombo.AddItem(PSG.DifficultyNames[i]);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xB6;
		}
		val = float(int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo GameDifficultyNumber"))));
		// End:0x15A
		if(PSG.InCustomMode())
		{
			val = 5.0000000;
		}
		DifficultyCombo.SetValue(PSG.DifficultyNames[int(val)]);
		DifficultyCombo.EditBoxWidth = __NFUN_171__(DifficultyCombo.WinWidth, 0.5000000);
	}
	bUpdate = true;
	DiffChanged(true, true);
	ExplainedDifficulty = DifficultyCombo.GetValue();
	return;
}
