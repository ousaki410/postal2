Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.PerformBegForLifeProne.AnimEnd'
function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0x71
	if(__NFUN_154__(Channel, 0))
	{
		CurrentDist = __NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location));
		// End:0x5B
		if(__NFUN_176__(CurrentDist, float(180)))
		{
			__NFUN_113__(__NFUN_284__());			
		}
		else
		{
			MyPawn.ChangeAnimation();
			__NFUN_113__(MyOldState);
		}
	}
	return;
}
