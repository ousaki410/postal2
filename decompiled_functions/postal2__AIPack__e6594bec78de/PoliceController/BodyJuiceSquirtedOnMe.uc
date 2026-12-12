Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.BodyJuiceSquirtedOnMe'
function BodyJuiceSquirtedOnMe()
{
	local @NULL Other;

	// End:0x160
	if(__NFUN_130__(__NFUN_155__(int(MyPawn.PawnInitialState), int(MyPawn.12)), __NFUN_129__(MyPawn.bMissingLimbs)))
	{
		checkg = P2GameInfoSingle(Level.Game);
		// End:0xC9
		if(__NFUN_132__(__NFUN_129__(checkg.TheGameState.bPlayerInCell), checkg.TheGameState.bArrestPlayerInJail))
		{
			InterestPawn = Other;
			GetAngryFromDamage(10.0000000);
			MakeMoreAlert();
			// End:0xBB
			if(bPuke)
			{
				CheckToPuke(, true);				
			}
			else
			{
				GotoStateSave('InvestigateWetness');
			}			
		}
		else
		{
			// End:0xDC
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			SetNextState('Thinking');
			MyPawn.SetMood(4, 1.0000000);
			SayTime = Say(MyPawn.myDialog.lAfterGettingPissedOn, bImportantDialog);
			// End:0x14F
			if(__NFUN_151__(MyPawn.PatrolNodes.Length, 0))
			{
				SetEndGoal(GetNextPatrolEndPoint(), 70.0000000);				
			}
			else
			{
				PickRandomDest();
			}
			GotoStateSave('RunToTarget');
		}
	}
	return;
}
