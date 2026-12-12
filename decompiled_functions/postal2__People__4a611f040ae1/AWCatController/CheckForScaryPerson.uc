Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.CheckForScaryPerson'
function CheckForScaryPerson()
{
	local float RadCheck;

	// End:0x154
	if(__NFUN_129__(MyPawn.bIgnoresSenses))
	{
		closest = RadCheck;
		// End:0x148
		foreach __NFUN_312__(Class'FPSGame.FPSPawn', CheckP, RadCheck, MyPawn.Location)
		{
			// End:0x147
			if(__NFUN_548__(MyPawn.Location, CheckP.Location))
			{
				// End:0x9F
				if(__NFUN_119__(DogController(CheckP.Controller), none))
				{
					DogController(CheckP.Controller).InvestigatePrey(MyPawn);
				}
				// End:0x147
				if(__NFUN_114__(CatController(CheckP.Controller), none))
				{
					Dist = __NFUN_225__(CheckP.Velocity);
					// End:0x12D
					if(__NFUN_177__(Dist, __NFUN_174__(__NFUN_172__(CheckP.GroundSpeed, float(2)), float(1))))
					{
						InterestPawn = CheckP;
						DangerPos = CheckP.Location;
						MyPawn.PlayScaredSound();
						GotoStateSave('RunAway');						
						return none;
					}
					// End:0x147
					if(__NFUN_178__(Dist, closest))
					{
						pickme = CheckP;
					}
				}
			}			
		}		
		return P2Pawn(pickme);
	}
	return none;
	return;
}
