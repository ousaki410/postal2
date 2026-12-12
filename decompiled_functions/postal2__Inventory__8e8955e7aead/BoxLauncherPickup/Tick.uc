Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.BoxLauncherPickup.Tick'
event Tick()
{
	local float dt;

	super.Tick(dt);
	// End:0x4A
	if(__NFUN_132__(__NFUN_114__(P2GameInfoSingle(Level.Game), none), __NFUN_114__(P2GameInfoSingle(Level.Game).TheGameState, none)))
	{
		return;
	}
	// End:0x6F
	if(__NFUN_129__(P2GameInfoSingle(Level.Game).VerifySeqTime()))
	{
		__NFUN_279__();
	}
	return;
}
