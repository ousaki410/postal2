Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.RaptorController.Jumping.NextStateAfterGoal'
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
		// End:0xA9
		if(__NFUN_151__(Attacker.Health, 0))
		{
			DestPoint = __NFUN_215__(__NFUN_213__(float(400), __NFUN_226__(__NFUN_216__(Attacker.Location, MyPawn.Location))), MyPawn.Location);
			RaisePointFromGround(DestPoint, MyPawn);
			SetEndPoint(DestPoint, 50.0000000);
			__NFUN_113__('RunToAttacker');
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
