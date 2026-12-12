Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.WriteCoolness'
exec function WriteCoolness()
{
	// End:0x5B
	if(__NFUN_154__(EndCool, 0))
	{
		EndCool = __NFUN_147__(1000, CoolStart);
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle EndCool"), string(EndCool)));
	}
	return;
}
