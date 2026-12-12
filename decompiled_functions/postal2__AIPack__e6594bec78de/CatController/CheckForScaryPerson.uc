Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CatController.CheckForScaryPerson'
function CheckForScaryPerson()
{
	local float RadCheck;

	closest = RadCheck;
	// End:0x165
	foreach __NFUN_312__(Class'FPSGame.FPSPawn', CheckP, RadCheck, MyPawn.Location)
	{
		// End:0x164
		if(__NFUN_548__(MyPawn.Location, CheckP.Location))
		{
			// End:0x8B
			if(__NFUN_119__(DogController(CheckP.Controller), none))
			{
				DogController(CheckP.Controller).InvestigatePrey(MyPawn);
			}
			// End:0x164
			if(__NFUN_114__(CatController(CheckP.Controller), none))
			{
				Dist = __NFUN_225__(CheckP.Velocity);
				// End:0x14A
				if(__NFUN_130__(__NFUN_177__(Dist, __NFUN_174__(__NFUN_172__(CheckP.default.GroundSpeed, float(2)), float(1))), __NFUN_132__(__NFUN_114__(P2MoCapPawn(CheckP), none), __NFUN_177__(Dist, __NFUN_174__(__NFUN_172__(P2MoCapPawn(CheckP).default.GroundSpeedMax, float(2)), float(1))))))
				{
					DangerPos = CheckP.Location;
					MyPawn.PlayScaredSound();
					GotoStateSave('RunAway');					
					return none;
				}
				// End:0x164
				if(__NFUN_178__(Dist, closest))
				{
					pickme = CheckP;
				}
			}
		}		
	}	
	return P2Pawn(pickme);
	return;
}
