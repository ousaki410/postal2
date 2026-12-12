Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLGameInfo.RestoreDayAndErrands'
function RestoreDayAndErrands()
{
	super(P2GameInfoSingle).RestoreDayAndErrands();
	// End:0x1C
	if(__NFUN_132__(InNightmareMode(), TheyHateMeMode()))
	{
		return;
	}
	// End:0x59
	if(PLGameState(TheGameState).bKennelHack)
	{
		Days[0].Errands[1].Goals[0] = KennelGoalAfterWiseWang;		
	}
	else
	{
		Days[0].Errands[1].Goals[0] = KennelGoalDefault;
	}
	__NFUN_231__(__NFUN_168__(__NFUN_112__(__NFUN_168__("GameState kennel hack", string(PLGameState(TheGameState).bKennelHack)), ", errand goal is now"), string(Days[0].Errands[1].Goals[0])));
	// End:0x124
	if(PLGameState(TheGameState).bWiseWangHack)
	{
		Days[0].Errands[3].Goals[0] = WiseWangGoalAfterKennel;		
	}
	else
	{
		Days[0].Errands[3].Goals[0] = WiseWangGoalDefault;
	}
	__NFUN_231__(__NFUN_168__(__NFUN_112__(__NFUN_168__("GameState WiseWang hack", string(PLGameState(TheGameState).bWiseWangHack)), ", errand goal is now"), string(Days[0].Errands[3].Goals[0])));
	return;
}
