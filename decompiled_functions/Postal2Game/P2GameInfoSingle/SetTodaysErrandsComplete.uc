Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.SetTodaysErrandsComplete'
exec function SetTodaysErrandsComplete()
{
	// End:0x17
	if(__NFUN_129__(GetPlayer().DebugEnabled()))
	{
		return;
	}
	__NFUN_231__(__NFUN_112__("CHEAT: SetTodaysErrandsComplete() TheGameState.CurrentDay=", string(TheGameState.CurrentDay)));
	SetThisDaysErrandsComplete(TheGameState.CurrentDay);
	return;
}
