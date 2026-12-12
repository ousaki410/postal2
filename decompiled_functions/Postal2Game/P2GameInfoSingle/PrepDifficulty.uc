Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.PrepDifficulty'
function PrepDifficulty()
{
	// End:0x504
	if(__NFUN_119__(TheGameState, none))
	{
		GameDifficulty = float(TheGameState.GameDifficulty);
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo GameDifficulty"), string(GameDifficulty)));
		bLieberMode = TheGameState.bLieberMode;
		bHestonMode = TheGameState.bHestonMode;
		bTheyHateMeMode = TheGameState.bTheyHateMeMode;
		bInsaneoMode = TheGameState.bInsaneoMode;
		bExpertMode = TheGameState.bExpertMode;
		bLudicrousMode = TheGameState.bLudicrousMode;
		bNoEDWeapons = TheGameState.bNoEDWeapons;
		bMasochistMode = TheGameState.bMasochistMode;
		bVeteranMode = TheGameState.bVeteranMode;
		bMeeleMode = TheGameState.bMeeleMode;
		bHardLieberMode = TheGameState.bHardLieberMode;
		bNukeMode = TheGameState.bNukeMode;
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo bLieberMode"), string(TheGameState.bLieberMode)));
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo bHestonMode"), string(TheGameState.bHestonMode)));
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo bTheyHateMeMode"), string(TheGameState.bTheyHateMeMode)));
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo bInsaneoMode"), string(TheGameState.bInsaneoMode)));
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo bLudicrousMode"), string(TheGameState.bLudicrousMode)));
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo bExpertMode"), string(TheGameState.bExpertMode)));
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo bCustomMode"), string(TheGameState.bCustomMode)));
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo bNoEDWeapons"), string(TheGameState.bNoEDWeapons)));
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo bMasochistMode"), string(TheGameState.bMasochistMode)));
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo bVeteranMode"), string(TheGameState.bVeteranMode)));
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo bMeeleMode"), string(TheGameState.bMeeleMode)));
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo bHardLieberMode"), string(TheGameState.bHardLieberMode)));
		ConsoleCommand(__NFUN_168__(__NFUN_168__("set ", "Postal2Game.P2GameInfo bNukeMode"), string(TheGameState.bNukeMode)));
	}
	return;
}
