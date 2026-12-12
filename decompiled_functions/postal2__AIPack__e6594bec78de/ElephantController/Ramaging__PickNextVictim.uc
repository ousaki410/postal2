Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.ElephantController.Ramaging.PickNextVictim'
function PickNextVictim()
{
	local @NULL CheckP;

	Dist = 4096.0000000;
	keepdist = Dist;
	StateCount = GetPeopleControllerCount();
	// End:0x4D
	if(__NFUN_178__(__NFUN_195__(), 0.4000000))
	{
		PickRamp = __NFUN_172__(__NFUN_195__(), float(StateCount));
		PickVal = PickRamp;		
	}
	else
	{
		bPickNearest = true;
	}
	// End:0x147
	foreach __NFUN_312__(Class'Postal2Game.P2Pawn', CheckP, 4096.0000000, MyPawn.Location)
	{
		// End:0x146
		if(__NFUN_130__(__NFUN_151__(CheckP.Health, 0), __NFUN_548__(MyPawn.Location, CheckP.Location)))
		{
			// End:0xC6
			if(__NFUN_114__(FirstOne, none))
			{
				FirstOne = CheckP;
			}
			// End:0x11D
			if(bPickNearest)
			{
				Dist = __NFUN_225__(__NFUN_216__(CheckP.Location, MyPawn.Location));
				// End:0x11A
				if(__NFUN_176__(Dist, keepdist))
				{
					keepdist = Dist;
					UseP = CheckP;
				}
				// End:0x146
				continue;
			}
			// End:0x13A
			if(__NFUN_178__(__NFUN_195__(), PickVal))
			{
				UseP = CheckP;
				// End:0x147
				break;
				// End:0x146
				continue;
			}
			__NFUN_184__(PickVal, PickRamp);
		}		
	}	
	// End:0x15E
	if(__NFUN_114__(UseP, none))
	{
		UseP = FirstOne;
	}
	// End:0x192
	if(__NFUN_119__(UseP, none))
	{
		InterestPawn = UseP;
		SetEndGoal(InterestPawn, 70.0000000);
		GotoStateSave('ChargeAtTarget');		
	}
	else
	{
		MyPawn.MovementPct = MyPawn.WalkingPct;
		GotoStateSave('Thinking');
	}
	return;
}
