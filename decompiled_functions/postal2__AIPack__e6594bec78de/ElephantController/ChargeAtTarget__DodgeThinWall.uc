Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.ElephantController.ChargeAtTarget.DodgeThinWall'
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
