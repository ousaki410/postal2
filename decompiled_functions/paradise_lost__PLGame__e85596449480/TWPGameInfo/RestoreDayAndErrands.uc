Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPGameInfo.RestoreDayAndErrands'
function RestoreDayAndErrands()
{
	super(P2GameInfoSingle).RestoreDayAndErrands();
	// End:0x1C
	if(__NFUN_132__(InNightmareMode(), TheyHateMeMode()))
	{
		return;
	}
	// End:0x5A
	if(PLGameState(TheGameState).bKennelHack)
	{
		Days[7].Errands[1].Goals[0] = KennelGoalAfterWiseWang;		
	}
	else
	{
		Days[7].Errands[1].Goals[0] = KennelGoalDefault;
	}
	__NFUN_231__(__NFUN_168__(__NFUN_112__(__NFUN_168__("GameState kennel hack", string(PLGameState(TheGameState).bKennelHack)), ", errand goal is now"), string(Days[7].Errands[1].Goals[0])));
	// End:0x128
	if(PLGameState(TheGameState).bWiseWangHack)
	{
		Days[7].Errands[3].Goals[0] = WiseWangGoalAfterKennel;		
	}
	else
	{
		Days[7].Errands[3].Goals[0] = WiseWangGoalDefault;
	}
	__NFUN_231__(__NFUN_168__(__NFUN_112__(__NFUN_168__("GameState WiseWang hack", string(PLGameState(TheGameState).bWiseWangHack)), ", errand goal is now"), string(Days[7].Errands[3].Goals[0])));
	return;
}
