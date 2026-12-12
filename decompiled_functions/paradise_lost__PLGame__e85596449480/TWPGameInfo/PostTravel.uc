Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPGameInfo.PostTravel'
event PostTravel()
{
	local @NULL PlayerPawn;

	// End:0x17
	if(TheyHateMeMode())
	{
		Days[7] = DayBase'PLGame.DayBase48';
	}
	// End:0x33
	if(__NFUN_176__(GetDifficultyOffset(), float(0)))
	{
		Days[13] = DayBase'PLGame.DayBase55';
	}
	super(GameSinglePlayer).PostTravel(PlayerPawn);
	CheckDudeHeadskin();
	// End:0x89
	if(__NFUN_119__(TheGameState, none))
	{
		// End:0x89
		if(__NFUN_130__(__NFUN_154__(TheGameState.CurrentDay, 7), TheGameState.bFirstLevelOfDay))
		{
			TheGameState.CurrentHaters.Length = 0;
		}
	}
	return;
}
