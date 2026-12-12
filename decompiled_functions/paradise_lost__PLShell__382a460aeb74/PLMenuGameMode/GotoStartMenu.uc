Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuGameMode.GotoStartMenu'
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
		Class'PLShell.PLMenuEnhanced'.default.PickStartMenu = StartMenuClass;
		GoToMenu(Class'PLShell.PLMenuEnhanced');		
	}
	else
	{
		GoToMenu(StartMenuClass);
	}
	return;
}
