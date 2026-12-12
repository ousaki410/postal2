Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.NukePickup.AnnouncePickup'
function AnnouncePickup()
{
	local @NULL Receiver;

	// End:0x6D
	if(__NFUN_130__(P2Pawn(Receiver).bPlayer, __NFUN_119__(P2GameInfoSingle(Level.Game), none)))
	{
		Level.ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2Player bRads"), "true"));
	}
	super.AnnouncePickup(Receiver);
	return;
}
