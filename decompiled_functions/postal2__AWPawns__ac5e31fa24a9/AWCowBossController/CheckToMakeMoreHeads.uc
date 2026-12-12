Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossController.CheckToMakeMoreHeads'
function CheckToMakeMoreHeads()
{
	local byte StateChange;

	// End:0xB8
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(AWCowBossPawn(MyPawn), none), bNeedMoreHeads), __NFUN_177__(Level.TimeSeconds, TimeToMakeMoreHeads)), __NFUN_176__(float(AWCowBossPawn(MyPawn).orbitheads.Length), HeadOrbitNum)))
	{
		// End:0x6A
		if(__NFUN_281__('LegMotionToTarget'))
		{
			bPreserveMotionValues = true;
		}
		// End:0x81
		if(bDoIntro)
		{
			SetNextState('IntroStanding');			
		}
		else
		{
			// End:0x9A
			if(__NFUN_119__(Attacker, none))
			{
				SetNextState('AttackTarget');				
			}
			else
			{
				SetNextState('Thinking');
			}
		}
		GotoStateSave('MakeAllHeads');
		StateChange = 1;
	}
	return;
}
