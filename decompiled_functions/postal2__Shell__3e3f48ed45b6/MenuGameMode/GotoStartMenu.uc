Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuGameMode.GotoStartMenu'
function GotoStartMenu()
{
	local Class StartMenuClass;

	bShowEnhanced = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Shell.ShellMenuCW bShowedEnhancedMode")));
	diffnum = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get ", "Postal2Game.P2GameInfo GameDifficultyNumber")));
	// End:0xEB
	if(__NFUN_154__(diffnum, 16))
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GameDifficultyNumber"), string(5)));
	}
	// End:0x12D
	if(__NFUN_130__(__NFUN_129__(bShowEnhanced), GetGameSingle().SeqTimeVerified()))
	{
		Class'Shell.MenuEnhanced'.default.PickStartMenu = StartMenuClass;
		GoToMenu(Class'Shell.MenuEnhanced');		
	}
	else
	{
		GoToMenu(StartMenuClass);
	}
	return;
}
