Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.WarpToDay'
exec function WarpToDay()
{
	local int Day;

	// End:0x17
	if(__NFUN_129__(GetPlayer().DebugEnabled()))
	{
		return;
	}
	__NFUN_231__(__NFUN_112__("CHEAT: WarpToDay() day=", string(Day)));
	TheGameState.NextDay = __NFUN_147__(Day, 1);
	TheGameState.NextDay = __NFUN_249__(TheGameState.NextDay, __NFUN_147__(Days.Length, 1));
	TheGameState.NextDay = __NFUN_250__(TheGameState.NextDay, 0);
	TheGameState.bChangeDayPostTravel = true;
	TheGameState.bChangeDayForDebug = true;
	SendPlayerTo(GetPlayer(), ParseLevelName(Level.GetLocalURL()));
	return;
}
