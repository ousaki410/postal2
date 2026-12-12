Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.QStartPoint.MonitorLine.CheckToBeActive'
function CheckToBeActive()
{
	// End:0x93
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(MyPlayer, none), __NFUN_119__(MyPlayer.Pawn, none)), __NFUN_151__(MyPlayer.Pawn.Health, 0)))
	{
		// End:0x93
		if(__NFUN_178__(__NFUN_225__(__NFUN_216__(MyPlayer.Pawn.Location, Location)), DistToActive))
		{
			// End:0x93
			if(__NFUN_548__(MyPlayer.Pawn.Location, Location))
			{
				SetActive(true);
			}
		}
	}
	return;
}
