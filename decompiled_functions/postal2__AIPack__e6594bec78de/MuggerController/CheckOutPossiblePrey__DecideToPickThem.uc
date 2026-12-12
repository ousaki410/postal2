Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MuggerController.CheckOutPossiblePrey.DecideToPickThem'
function DecideToPickThem()
{
	local bool bPicked;

	// End:0x2F
	if(InterestPawn.bPlayer)
	{
		// End:0x2C
		if(__NFUN_176__(__NFUN_195__(), 0.8000000))
		{
			PickThem();
			bPicked = true;
		}		
	}
	else
	{
		// End:0x49
		if(__NFUN_176__(__NFUN_195__(), 0.3000000))
		{
			PickThem();
			bPicked = true;
		}
	}
	// End:0x5A
	if(__NFUN_129__(bPicked))
	{
		WatchSomeoneElse();
	}
	return;
}
