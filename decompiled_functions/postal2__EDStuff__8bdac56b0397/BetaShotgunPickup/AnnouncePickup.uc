Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.BetaShotgunPickup.AnnouncePickup'
function AnnouncePickup()
{
	local @NULL Receiver;

	// End:0x71
	if(__NFUN_130__(P2Pawn(Receiver).bPlayer, __NFUN_119__(P2GameInfoSingle(Level.Game), none)))
	{
		Level.ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2Player bOldskool"), "true"));
	}
	super.AnnouncePickup(Receiver);
	return;
}
