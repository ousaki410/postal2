Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPGameInfo.PrepDifficulty'
function PrepDifficulty()
{
	super(P2GameInfoSingle).PrepDifficulty();
	// End:0x70
	if(__NFUN_119__(TheGameState, none))
	{
		// End:0x2B
		if(IsApocalypse())
		{
			TheGameState.bIsApocalypse = true;
		}
		// End:0x70
		if(__NFUN_153__(TheGameState.CurrentDay, 7))
		{
			bIsSecondWeek = true;
			ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "PLGame.TWPGameInfo"), string(true)));
		}
	}
	return;
}
