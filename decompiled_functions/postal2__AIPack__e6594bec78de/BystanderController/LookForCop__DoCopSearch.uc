Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.LookForCop.DoCopSearch'
function DoCopSearch()
{
	local float ColRad;

	// End:0xA2
	foreach __NFUN_321__(Class'Postal2Game.P2Pawn', CheckP, ColRad, MyPawn.Location)
	{
		// End:0xA1
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP, MyPawn), __NFUN_151__(CheckP.Health, 0)), __NFUN_132__(__NFUN_130__(__NFUN_119__(PoliceController(CheckP.Controller), none), __NFUN_129__(CheckP.bPlayerIsFriend)), __NFUN_130__(DudeDressedAsCop(CheckP), __NFUN_119__(CheckP, Attacker)))))
		{			
			return CheckP;
		}		
	}	
	return none;
	return;
}
