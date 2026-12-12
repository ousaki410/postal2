Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.RunToPounce.NextStateAfterGoal'
function NextStateAfterGoal()
{
	local @NULL DestPoint;

	bPreserveMotionValues = true;
	// End:0x21
	if(__NFUN_114__(Attacker, none))
	{
		GotoStateSave('Thinking');		
	}
	else
	{
		// End:0xA8
		if(__NFUN_151__(Attacker.Health, 0))
		{
			DestPoint = __NFUN_215__(__NFUN_213__(float(400), __NFUN_226__(__NFUN_216__(Attacker.Location, MyPawn.Location))), MyPawn.Location);
			RaisePointFromGround(DestPoint, MyPawn);
			SetEndPoint(DestPoint, 50.0000000);
			GotoNextState();
			SetNextState('AttackTarget');			
		}
		else
		{
			SetEndGoal(Attacker, 50.0000000);
			__NFUN_113__('RunToAttacker');
			SetNextState('AttackTarget');
		}
	}
	return;
}
