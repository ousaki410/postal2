Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowController.WalkToTarget.Bump'
event Bump()
{
	local @NULL Other;

	StandBump(Other, StateChange);
	// End:0x5C
	if(__NFUN_154__(int(StateChange), 0))
	{
		otherpawn = P2Pawn(Other);
		// End:0x5C
		if(__NFUN_119__(otherpawn, none))
		{
			// End:0x5C
			if(__NFUN_129__(otherpawn.bIsWalking))
			{
				HandleAttack(otherpawn, 1.0000000);
			}
		}
	}
	return;
}
