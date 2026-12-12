Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPlayer.ExtraTeamSay'
exec function ExtraTeamSay()
{
	local int Index;

	// End:0x84
	if(__NFUN_132__(__NFUN_114__(FPSGameInfo(Level.Game), none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		Index = __NFUN_147__(Index, 1);
		// End:0x84
		if(__NFUN_130__(__NFUN_153__(Index, 0), __NFUN_150__(Index, 8)))
		{
			TeamSay(__NFUN_112__("(-*Team..) ", TSExtra[Index]));
		}
	}
	return;
}
