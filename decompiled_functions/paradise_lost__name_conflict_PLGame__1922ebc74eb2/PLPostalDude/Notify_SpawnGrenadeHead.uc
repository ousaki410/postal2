Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLPostalDude.Notify_SpawnGrenadeHead'
function Notify_SpawnGrenadeHead()
{
	super(AWDude).Notify_SpawnGrenadeHead();
	// End:0x49
	if(__NFUN_130__(__NFUN_119__(usegrenade, none), P2GameInfoSingle(Level.Game).VerifySeqTime()))
	{
		usegrenade.Skins[0] = GrenadeSuicideEnhanced;
	}
	return;
}
