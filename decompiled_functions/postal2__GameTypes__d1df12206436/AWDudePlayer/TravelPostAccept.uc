Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWDudePlayer.TravelPostAccept'
event TravelPostAccept()
{
	super(DudePlayer).TravelPostAccept();
	// End:0x4B
	if(__NFUN_130__(__NFUN_151__(AWDude(Pawn).GaryHeads, 0), __NFUN_129__(P2GameInfoSingle(Level.Game).bLoadedSavedGame)))
	{
		bWaitForGaryHeads = true;
	}
	// End:0x85
	if(P2GameInfoSingle(Level.Game).TheGameState.bDualWield)
	{
		RestoreCheat("DualWield");
	}
	return;
}
