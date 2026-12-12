Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.AWPostalDude.Notify_SpawnGrenadeHead'
function Notify_SpawnGrenadeHead()
{
	super.Notify_SpawnGrenadeHead();
	// End:0x49
	if(__NFUN_130__(__NFUN_119__(usegrenade, none), P2GameInfoSingle(Level.Game).VerifySeqTime()))
	{
		usegrenade.Skins[0] = GrenadeSuicideEnhanced;
	}
	return;
}
