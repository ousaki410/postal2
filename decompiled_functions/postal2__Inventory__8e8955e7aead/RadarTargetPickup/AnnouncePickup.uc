Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RadarTargetPickup.AnnouncePickup'
function AnnouncePickup()
{
	local @NULL Receiver;

	// End:0x6E
	if(__NFUN_130__(P2Pawn(Receiver).bPlayer, __NFUN_119__(P2GameInfoSingle(Level.Game), none)))
	{
		Level.ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2Player bMunch"), "true"));
	}
	super(P2PowerupPickup).AnnouncePickup(Receiver);
	return;
}
