Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPlayer.SetEmptyTeamSay'
exec function SetEmptyTeamSay()
{
	local string Msg;

	// End:0x5D
	if(__NFUN_132__(__NFUN_114__(FPSGameInfo(Level.Game), none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		DefEmptyTeamSay = Msg;
		__NFUN_536__();
		ClientMessage(__NFUN_112__(EmptyTeamSayDone, DefEmptyTeamSay));
	}
	return;
}
