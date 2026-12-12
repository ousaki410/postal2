Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.DetermineLeader'
function DetermineLeader()
{
	local bool bForceRedo;

	// End:0x1C5
	if(__NFUN_119__(MyPawn.MyLeader, none))
	{
		pcont = PersonController(MyPawn.MyLeader.Controller);
		// End:0x1B5
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_151__(MyPawn.MyLeader.Health, 0), MyPawn.MyLeader.bTeamLeader), __NFUN_129__(MyPawn.MyLeader.bDeleteMe)), __NFUN_119__(pcont, none)), pcont.CanHelpOthers()), __NFUN_132__(__NFUN_119__(pcont.Attacker, none), __NFUN_119__(pcont.InterestPawn, none))))
		{
			// End:0x191
			if(__NFUN_132__(__NFUN_114__(Attacker, none), __NFUN_114__(Attacker, pcont.Attacker)))
			{
				// End:0x18C
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_129__(__NFUN_548__(Attacker.Location, MyPawn.MyLeader.Location))), __NFUN_548__(Attacker.Location, MyPawn.Location)))
				{
					MyPawn.MyLeader.bTeamLeader = false;
					MyPawn.MyLeader = none;					
				}
				else
				{
					return;
				}				
			}
			else
			{
				MyPawn.bTeamLeader = true;
				MyPawn.MyLeader = none;
			}			
		}
		else
		{
			MyPawn.MyLeader = none;
		}
	}
	// End:0x1E6
	if(__NFUN_130__(__NFUN_129__(bForceRedo), MyPawn.bTeamLeader))
	{
		return;
	}
	RadCheck = 2048.0000000;
	closest = RadCheck;
	// End:0x266
	foreach __NFUN_312__(Class'Postal2Game.P2Pawn', CheckP, RadCheck, MyPawn.Location)
	{
		// End:0x265
		if(__NFUN_119__(CheckP, MyPawn))
		{
			// End:0x265
			if(CheckP.bTeamLeader)
			{
				MyPawn.bTeamLeader = false;
				MyPawn.MyLeader = CheckP;
			}
		}		
	}	
	// End:0x28C
	if(__NFUN_114__(MyPawn.MyLeader, none))
	{
		MyPawn.bTeamLeader = true;
	}
	return;
}
