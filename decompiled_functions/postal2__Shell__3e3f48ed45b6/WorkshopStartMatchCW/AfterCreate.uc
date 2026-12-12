Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopStartMatchCW.AfterCreate'
function AfterCreate()
{
	local int i;

	super(UBrowserPageWindow).AfterCreate();
	MapWindow = UMenuMapListCW(CreateWindow(Class'Shell.WorkshopMapListCW', BodyLeft, ControlOffset, 100.0000000, MapWindowHeight, BotmatchParent));
	MapWindow.helparea = helparea;
	// End:0x155
	if(__NFUN_129__(bInCustomMode))
	{
		PSG = GetGameSingle();
		DifficultyCombo.List.MaxVisible = 16;
		DifficultyCombo.Clear();
		i = 0;
		J0x90:

		// End:0xC9 [Loop If]
		if(__NFUN_150__(i, 16))
		{
			DifficultyCombo.AddItem(PSG.DifficultyNames[i]);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x90;
		}
		val = float(int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfo GameDifficultyNumber"))));
		// End:0x130
		if(__NFUN_180__(val, float(16)))
		{
			val = 5.0000000;
		}
		DifficultyCombo.SetValue(PSG.DifficultyNames[int(val)]);
	}
	Initialized = true;
	return;
}
