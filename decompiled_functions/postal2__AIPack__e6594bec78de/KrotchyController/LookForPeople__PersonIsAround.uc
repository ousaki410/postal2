Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.KrotchyController.LookForPeople.PersonIsAround'
function PersonIsAround()
{
	local float CheckRad;

	// End:0xDE
	foreach __NFUN_312__(Class'Postal2Game.P2Pawn', CheckP, CheckRad, MyPawn.Location)
	{
		pers = PersonController(CheckP.Controller);
		// End:0xDD
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP, MyPawn), __NFUN_119__(CheckP, InterestPawn2)), __NFUN_548__(MyPawn.Location, CheckP.Location)), __NFUN_151__(CheckP.Health, 0)), __NFUN_119__(pers, none)), __NFUN_132__(pers.__NFUN_281__('WalkToTarget'), pers.__NFUN_281__('Thinking'))))
		{
			Focus = CheckP;			
			return true;
		}		
	}	
	return false;
	return;
}
