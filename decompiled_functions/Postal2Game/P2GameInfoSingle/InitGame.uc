Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.InitGame'
event InitGame()
{
	local string Options;

	Options = SetURLOption(Options, "Name", Class'Engine.GameInfo'.default.DefaultPlayerName);
	Options = SetURLOption(Options, "Class", default.DefaultPlayerClassName);
	super(GameInfo).InitGame(Options, Error);
	MySlotInfoMgr = __NFUN_278__(Class'FPSGame.SlotInfoMgr');
	// End:0x84
	if(__NFUN_123__(ParseOption(Options, "Enhanced"), ""))
	{
		bEGameStart = true;
	}
	xPatchManagerCheck();
	// End:0xB2
	if(__NFUN_122__(ParseOption(Options, "Workshop"), "1"))
	{
		bWorkshopGame = true;		
	}
	else
	{
		bWorkshopGame = false;
	}
	// End:0xEF
	if(__NFUN_123__(ParseOption(Options, "SetDay"), ""))
	{
		ForceDayOnStartup = int(ParseOption(Options, "SetDay"));
	}
	BaseMod = P2GameMod(BaseMutator);
	GameDifficultyNumber = Class'Postal2Game.P2GameInfo'.default.GameDifficultyNumber;
	bLieberMode = Class'Postal2Game.P2GameInfo'.default.bLieberMode;
	bHestonMode = Class'Postal2Game.P2GameInfo'.default.bHestonMode;
	bTheyHateMeMode = Class'Postal2Game.P2GameInfo'.default.bTheyHateMeMode;
	bInsaneoMode = Class'Postal2Game.P2GameInfo'.default.bInsaneoMode;
	bLudicrousMode = Class'Postal2Game.P2GameInfo'.default.bLudicrousMode;
	bExpertMode = Class'Postal2Game.P2GameInfo'.default.bExpertMode;
	bCustomMode = Class'Postal2Game.P2GameInfo'.default.bCustomMode;
	bNoEDWeapons = Class'Postal2Game.P2GameInfoSingle'.default.bNoEDWeapons;
	bMasochistMode = Class'Postal2Game.P2GameInfo'.default.bMasochistMode;
	bVeteranMode = Class'Postal2Game.P2GameInfo'.default.bVeteranMode;
	bMeeleMode = Class'Postal2Game.P2GameInfo'.default.bMeeleMode;
	bHardLieberMode = Class'Postal2Game.P2GameInfo'.default.bHardLieberMode;
	bNukeMode = Class'Postal2Game.P2GameInfo'.default.bNukeMode;
	return;
}
