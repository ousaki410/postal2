Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossController.WalkToTarget.DodgeThinWall'
function DodgeThinWall()
{
	local @NULL startdir;

	// End:0x32
	if(__NFUN_176__(__NFUN_225__(Pawn.Velocity), float(100)))
	{
		__NFUN_165__(LegMotionCaughtCount);
		// End:0x32
		if(__NFUN_151__(LegMotionCaughtCount, 3))
		{
			NextStateAfterGoal();
		}
	}
	return;
}
