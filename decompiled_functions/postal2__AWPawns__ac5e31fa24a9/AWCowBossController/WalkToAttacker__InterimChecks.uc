Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossController.WalkToAttacker.InterimChecks'
function InterimChecks()
{
	super(LambController).InterimChecks();
	// End:0x49
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Attacker, none), Attacker.bDeleteMe), __NFUN_152__(Attacker.Health, 0)))
	{
		GotoStateSave('Thinking');		
	}
	else
	{
		// End:0x82
		if(MyPawn.__NFUN_548__(Attacker.Location, MyPawn.Location))
		{
			GotoStateSave('AttackTarget');			
		}
		else
		{
			bPreserveMotionValues = true;
			SetEndGoal(Attacker, 300.0000000);
			GotoStateSave('WalkToAttacker');
		}
	}
	return;
}
