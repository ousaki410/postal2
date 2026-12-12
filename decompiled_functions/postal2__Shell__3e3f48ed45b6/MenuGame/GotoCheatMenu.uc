Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuGame.GotoCheatMenu'
function GotoCheatMenu()
{
	local bool bWarnedCheater;

	GoToMenu(Class'Shell.MenuCheats');
	bWarnedCheater = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Postal2Game.P2GameInfoSingle bWarnedCheater")));
	// End:0xC6
	if(__NFUN_129__(bWarnedCheater))
	{
		MessageBox(CheatWarningTitle, CheatWarningText, 2, 3, 3);
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("SET", "Postal2Game.P2GameInfoSingle bWarnedCheater"), "TRUE"));
	}
	return;
}
