Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.CheckWindowState'
function CheckWindowState()
{
	local bool ConsoleState;

	ConsoleState = bool(ConsoleCommand("GetFullScreen"));
	INIState = bool(ConsoleCommand("get ini:Engine.Engine.ViewportManager StartupFullscreen"));
	// End:0xC2
	if(__NFUN_243__(ConsoleState, INIState))
	{
		ConsoleCommand(__NFUN_112__("set ini:Engine.Engine.ViewportManager StartupFullscreen ", string(ConsoleState)));
	}
	return;
}
