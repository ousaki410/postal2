Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.WalkToAttacker.InterimChecks'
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
		if(ZPawn.__NFUN_548__(Attacker.Location, ZPawn.Location))
		{
			GotoStateSave('AttackTarget');			
		}
		else
		{
			// End:0xBD
			if(__NFUN_176__(__NFUN_195__(), ZPawn.ChargeFreq))
			{
				bPreserveMotionValues = true;
				SetEndGoal(Attacker, 70.0000000);
				GotoStateSave('RunToAttacker');				
			}
			else
			{
				FPSPawn(Pawn).PathCheckTimeActor = FPSPawn(Pawn).default.PathCheckTimeActor;
				FPSPawn(Pawn).PathCheckTimePoint = FPSPawn(Pawn).default.PathCheckTimePoint;
			}
		}
	}
	return;
}
