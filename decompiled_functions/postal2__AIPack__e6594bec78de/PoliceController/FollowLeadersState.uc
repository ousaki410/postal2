Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.FollowLeadersState'
function FollowLeadersState()
{
	local name UseThisState;

	RadCheck = 2048.0000000;
	// End:0x1C0
	foreach __NFUN_312__(Class'Postal2Game.P2Pawn', CheckP, RadCheck, MyPawn.Location)
	{
		// End:0x1BF
		if(__NFUN_119__(CheckP, MyPawn))
		{
			pcont = PoliceController(CheckP.Controller);
			// End:0x1BF
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(pcont, none), __NFUN_119__(pcont, self)), pcont.CanHelpOthers()), __NFUN_114__(pcont.Attacker, Attacker)), __NFUN_132__(__NFUN_129__(bRequiresLineOfSight), pcont.__NFUN_514__(Attacker))))
			{
				// End:0x1BF
				if(__NFUN_129__(pcont.__NFUN_281__(UseThisState)))
				{
					// End:0x11D
					if(__NFUN_255__(UseNextState, 'None'))
					{
						// End:0x109
						if(pcont.__NFUN_281__('LegMotionToTarget'))
						{
							pcont.bPreserveMotionValues = true;
						}
						pcont.SetNextState(UseNextState);
					}
					// End:0x135
					if(bUpdateAttackerLoc)
					{
						pcont.SaveAttackerData();
					}
					// End:0x15E
					if(bClearAttacking)
					{
						pcont.Enemy = none;
						pcont.firecount = 0;
					}
					// End:0x1AB
					if(__NFUN_177__(userad, float(0)))
					{
						// End:0x192
						if(__NFUN_119__(UseGoal, none))
						{
							pcont.SetEndGoal(UseGoal, userad);							
						}
						else
						{
							pcont.SetEndPoint(usepoint, userad);
						}
					}
					pcont.GotoStateSave(UseThisState);
				}
			}
		}		
	}	
	return;
}
