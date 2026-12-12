Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.RobberController.Rampaging.BeginState'
function BeginState()
{
	local @NULL KillMe;

	PrintThisState();
	// End:0x6C
	foreach __NFUN_321__(Class'Postal2Game.P2Pawn', KillMe, 2000.0000000, MyPawn.Location)
	{
		// End:0x6B
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(KillMe, MyPawn), __NFUN_129__(SameGang(KillMe))), __NFUN_151__(KillMe.Health, 0)))
		{
			InterestPawn = KillMe;
		}		
	}	
	return;
}
