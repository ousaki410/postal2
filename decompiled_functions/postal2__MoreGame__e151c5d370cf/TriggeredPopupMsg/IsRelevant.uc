Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.TriggeredPopupMsg.IsRelevant'
function IsRelevant()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_129__(bInitiallyActive))
	{
		return false;
	}
	// End:0x67
	if(__NFUN_119__(P2Pawn(Other), none))
	{
		p2p = P2Player(P2Pawn(Other).Controller);
		// End:0x67
		if(__NFUN_119__(p2p, none))
		{
			return __NFUN_129__(P2GameInfoSingle(Level.Game).ErrandIgnoreThisTag(self));
		}
	}
	return false;
	return;
}
