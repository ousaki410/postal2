Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.SetupDifficultyOnce'
function SetupDifficultyOnce()
{
	TheGameState.GameDifficulty = int(GameDifficulty);
	TheGameState.bLieberMode = bLieberMode;
	TheGameState.bHestonMode = bHestonMode;
	TheGameState.bTheyHateMeMode = bTheyHateMeMode;
	TheGameState.bInsaneoMode = bInsaneoMode;
	TheGameState.bExpertMode = bExpertMode;
	TheGameState.bCustomMode = bCustomMode;
	TheGameState.bLudicrousMode = bLudicrousMode;
	TheGameState.bMasochistMode = bMasochistMode;
	TheGameState.bVeteranMode = bVeteranMode;
	TheGameState.bMeeleMode = bMeeleMode;
	TheGameState.bHardLieberMode = bHardLieberMode;
	TheGameState.bNukeMode = bNukeMode;
	return;
}
