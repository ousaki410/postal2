Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWGameSP.RecordEnding'
function RecordEnding()
{
	GOver = __NFUN_147__(4817, GameRefVal);
	__NFUN_165__(TimesBeatenAW);
	ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle Gover"), string(GOver)));
	ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle TimesBeatenAW"), string(TimesBeatenAW)));
	return;
}
