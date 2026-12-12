Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.PrepIniStartVals'
function PrepIniStartVals()
{
	GameRefVal = int(ConsoleCommand(__NFUN_168__("get ", "Postal2Game.P2GameInfo GameRefVal")));
	// End:0xA0
	if(__NFUN_154__(GameRefVal, 10))
	{
		GameRefVal = __NFUN_145__(__NFUN_167__(5000), 2);
		GameRefVal = __NFUN_144__(2, GameRefVal);
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo GameRefVal"), string(GameRefVal)));
	}
	// End:0xF8
	if(__NFUN_154__(CoolStart, 0))
	{
		CoolStart = __NFUN_167__(1000);
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle CoolStart"), string(CoolStart)));
	}
	return;
}
