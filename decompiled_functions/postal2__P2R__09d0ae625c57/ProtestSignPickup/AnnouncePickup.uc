Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:281 Names Offset:64 Exports Count:98 Exports Offset:32794 Imports Count:166 Imports Offset:31327
GUID:6B0DB2D945E09F9F2BBD13987A2BFE8B
Generations Count:1
Performing command: 'obj decompile P2R.ProtestSignPickup.AnnouncePickup'
function AnnouncePickup()
{
	local @NULL Receiver;

	// End:0x70
	if(__NFUN_130__(P2Pawn(Receiver).bPlayer, __NFUN_119__(P2GameInfoSingle(Level.Game), none)))
	{
		Level.ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2Player bProtest"), "true"));
	}
	super.AnnouncePickup(Receiver);
	return;
}
