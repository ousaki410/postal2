Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowController.damageAttitudeTo'
function damageAttitudeTo()
{
	local @NULL Other;

	// End:0x5D
	if(__NFUN_130__(__NFUN_119__(Other, Pawn), __NFUN_177__(Damage, float(0))))
	{
		// End:0x4D
		if(__NFUN_119__(MyProtestInfo, none))
		{
			MyProtestInfo.DisruptGroup(self, P2Pawn(Other), P2Pawn(Other));
		}
		HandleAttack(Other, Damage);
	}
	return;
}
