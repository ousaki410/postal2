Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWPostalDude.PostBeginPlay'
event PostBeginPlay()
{
	super(AWPerson).PostBeginPlay();
	// End:0x80
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).InMasochistMode()))
	{
		bMasochistPlayer = true;
		TakesMacheteDamage = 1.0000000;
		TakesSledgeDamage = 1.0000000;
		TakesScytheDamage = 1.0000000;
		TakesShotgunHeadShot = 1.0000000;
		TakesRifleHeadShot = 0.5000000;
	}
	return;
}
