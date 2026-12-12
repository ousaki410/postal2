Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.ManageBystandersAroundFire.ManagePeopleAround'
function ManagePeopleAround()
{
	local @NULL CheckP;

	// End:0x9D
	foreach __NFUN_312__(Class'Postal2Game.P2Pawn', CheckP, 2048.0000000, MyPawn.Location)
	{
		// End:0x9C
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(InterestPawn2, CheckP), __NFUN_151__(CheckP.Health, 0)), CheckP.__NFUN_303__('Bystander')), __NFUN_548__(MyPawn.Location, CheckP.Location)))
		{
			// End:0x9C
			if(__NFUN_177__(__NFUN_195__(), 0.6000000))
			{
				keepp = CheckP;
				// End:0x9D
				break;
			}
		}		
	}	
	// End:0x206
	if(__NFUN_119__(keepp, none))
	{
		InterestPawn2 = keepp;
		Focus = InterestPawn2;
		PrintDialogue("Stand back! .. Nothing to see here!");
		SayTime = Say(MyPawn.myDialog.lCop_NothingToSee);
		personc = PersonController(keepp.Controller);
		// End:0x145
		if(__NFUN_119__(personc, none))
		{
			personc.DecideToListen(MyPawn);
		}
		checkpoint = __NFUN_216__(keepp.Location, MyPawn.Location);
		usedist = __NFUN_225__(checkpoint);
		// End:0x192
		if(__NFUN_177__(usedist, float(256)))
		{
			usedist = 256.0000000;
		}
		checkpoint = __NFUN_215__(MyPawn.Location, __NFUN_213__(usedist, __NFUN_226__(checkpoint)));
		RaisePointFromGround(checkpoint, MyPawn);
		SetNextState('ManageBystandersAroundFire', 'WaitAfterTalking');
		SetEndPoint(checkpoint, __NFUN_174__(70.0000000, MyPawn.CollisionRadius));
		GotoStateSave('WalkToTarget');
		return;		
	}
	else
	{
		Focus = InterestActor;
	}
	return;
}
