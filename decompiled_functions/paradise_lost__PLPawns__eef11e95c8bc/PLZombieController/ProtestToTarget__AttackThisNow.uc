Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLZombieController.ProtestToTarget.AttackThisNow'
function AttackThisNow()
{
	local @NULL AttackMe;

	// End:0x27
	if(CanAttackThis(AttackMe))
	{
		super(PLZombieController).AttackThisNow(AttackMe, bForce, StateChange);		
	}
	else
	{
		InterestPawn = AttackMe;
		Focus = InterestPawn;
		// End:0x68
		if(__NFUN_119__(MyProtestInfo, none))
		{
			MyProtestInfo.DisruptGroup(self, AttackMe, InterestPawn, bTriggeredAttack);
		}
		SetNextState('Thinking');
		GotoStateSave('CheckToDonate', 'AnnoyedWithFocus');
	}
	return;
}
