Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowController.StartledBySomething'
function StartledBySomething()
{
	local @NULL Meanie;

	// End:0x2F
	if(__NFUN_119__(MyProtestInfo, none))
	{
		MyProtestInfo.DisruptGroup(self, P2Pawn(Meanie), P2Pawn(Meanie));
	}
	// End:0x4E
	if(__NFUN_119__(Meanie, none))
	{
		DangerPos = Meanie.Location;
	}
	HandleAttack(Meanie, 1.0000000);
	return;
}
