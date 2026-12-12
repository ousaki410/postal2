Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.CrackInv.Activated.CommentOnIt'
function CommentOnIt()
{
	local @NULL checkpawn;

	checkpawn = P2MoCapPawn(Owner);
	// End:0x85
	if(__NFUN_119__(P2Player(checkpawn.Controller), none))
	{
		P2Player(checkpawn.Controller).CommentOnCrackUse();
		// End:0x85
		if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
		{
			P2GameInfoSingle(Level.Game).TheGameState.SmokedCrackPipe();
		}
	}
	return;
}
