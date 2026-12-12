Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.GoAfterPlayerAgain'
function GoAfterPlayerAgain()
{
	local byte StateChange;

	// End:0x39
	if(CanSeePawn(MyPawn, PlayerAttackedMe, -0.3000000))
	{
		StateChange = 1;
		SetAttacker(PlayerAttackedMe);
		GotoStateSave('AssessAttacker');		
	}
	else
	{
		// End:0xB0
		if(__NFUN_176__(__NFUN_175__(Level.TimeSeconds, 40.0000000), PlayerAttackTime))
		{
			StateChange = 1;
			SetAttacker(PlayerAttackedMe, true);
			LastAttackerPos = OldPlayerPos;
			// End:0x8A
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			SetNextState('LookAroundForTrouble');
			SetEndPoint(LastAttackerPos, 70.0000000);
			GotoStateSave('RunToAttacker');
		}
	}
	return;
}
