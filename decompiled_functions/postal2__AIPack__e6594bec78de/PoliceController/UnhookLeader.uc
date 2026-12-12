Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.UnhookLeader'
function UnhookLeader()
{
	local @NULL CheckP;

	RadCheck = 2048.0000000;
	MyPawn.bTeamLeader = false;
	MyPawn.MyLeader = none;
	// End:0xBE
	foreach __NFUN_312__(Class'Postal2Game.P2Pawn', CheckP, RadCheck, MyPawn.Location)
	{
		// End:0xBD
		if(__NFUN_119__(CheckP, MyPawn))
		{
			pcont = PoliceController(CheckP.Controller);
			// End:0xBD
			if(__NFUN_130__(__NFUN_119__(pcont, none), __NFUN_114__(CheckP.MyLeader, MyPawn)))
			{
				CheckP.bTeamLeader = false;
				CheckP.MyLeader = none;
			}
		}		
	}	
	return;
}
