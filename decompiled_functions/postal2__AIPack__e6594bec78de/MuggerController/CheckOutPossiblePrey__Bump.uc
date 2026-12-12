Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MuggerController.CheckOutPossiblePrey.Bump'
event Bump()
{
	local @NULL Other;

	// End:0x33
	if(__NFUN_130__(__NFUN_151__(InterestPawn.Health, 0), __NFUN_114__(InterestPawn, Other)))
	{
		PrepToMug();
		StateChange = 1;
	}
	// End:0x50
	if(__NFUN_155__(int(StateChange), 1))
	{
		DangerPawnBump(Other, StateChange);
	}
	return;
}
