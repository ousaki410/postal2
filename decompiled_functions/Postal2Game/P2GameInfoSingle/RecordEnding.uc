Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.RecordEnding'
function RecordEnding()
{
	local bool bDoFOver;

	// End:0x13
	if(__NFUN_129__(WeekendGame()))
	{
		bDoFOver = true;
	}
	// End:0x2F
	if(__NFUN_130__(WeekendGame(), WeekendOnlyGame()))
	{
		bDoGOver = true;
	}
	// End:0x55
	if(__NFUN_130__(WeekendGame(), __NFUN_129__(WeekendOnlyGame())))
	{
		bDoFOver = true;
		bDoGOver = true;
	}
	__NFUN_165__(TimesBeatenGame);
	// End:0xF9
	if(bDoFOver)
	{
		FOver = __NFUN_147__(5323, GameRefVal);
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle Fover"), string(FOver)));
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle TimesBeatenGame"), string(TimesBeatenGame)));
	}
	// End:0x196
	if(bDoGOver)
	{
		GOver = __NFUN_147__(4817, GameRefVal);
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle Gover"), string(GOver)));
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfoSingle TimesBeatenGame"), string(TimesBeatenGame)));
	}
	return;
}
