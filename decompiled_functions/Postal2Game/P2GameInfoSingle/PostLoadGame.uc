Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.PostLoadGame'
event PostLoadGame()
{
	super(FPSGameInfo).PostLoadGame();
	RestoreDayAndErrands();
	PrepIniStartVals();
	GetPlayer().SetPause(false);
	bNoEDWeapons = TheGameState.bNoEDWeapons;
	xPatchManagerCheck();
	// End:0x64
	if(__NFUN_150__(TheGameState.GameDifficulty, 0))
	{
		GetPlayer().__NFUN_113__('PlayerDiffPatch');
	}
	// End:0x8E
	if(__NFUN_178__(TheGameState.TimeElapsed, float(0)))
	{
		TheGameState.TimeElapsed = 248400.0000000;
	}
	// End:0xC2
	if(__NFUN_178__(__NFUN_225__(TheGameState.TimeStart), float(0)))
	{
		TheGameState.TimeStart = vect(69.0000000, 0.0000000, 0.0000000);
	}
	bNoHolidays = TheGameState.bNoHolidays;
	__NFUN_536__();
	PrepDifficulty();
	UpdateMainMenu();
	bDoAutoSave = false;
	bForcedAutoSave = false;
	return;
}
