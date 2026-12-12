Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.VinceController.WatchForDude.DudeIsAround'
function DudeIsAround()
{
	local float CheckRad;

	// End:0x9A
	foreach __NFUN_312__(Class'Postal2Game.P2Pawn', CheckP, CheckRad, MyPawn.Location)
	{
		// End:0x99
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP, MyPawn), __NFUN_548__(MyPawn.Location, CheckP.Location)), __NFUN_151__(CheckP.Health, 0)), CheckP.bPlayer))
		{
			Focus = CheckP;
			InterestPawn = CheckP;			
			return true;
		}		
	}	
	return false;
	return;
}
