Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWMilitaryController.ActOnPawnLooks'
function ActOnPawnLooks()
{
	local @NULL LookAtMe;

	// End:0xEC
	if(__NFUN_119__(AWZombie(LookAtMe), none))
	{
		// End:0xA4
		if(MyPawn.bHasViolentWeapon)
		{
			MyPawn.DropBoltons(MyPawn.Velocity);
			SetAttacker(LookAtMe);
			MakeMoreAlert();
			SaveAttackerData(LookAtMe);
			PrintDialogue("Animals must die!");
			Say(MyPawn.myDialog.lStartAttackingAnimal);
			GotoStateSave('ShootAtAttacker', 'WaitTillFacing');			
		}
		else
		{
			GenSafeRangeMin();
			InterestPawn = LookAtMe;
			SetAttacker(InterestPawn);
			DangerPos = Attacker.Location;
			GotoStateSave('FleeFromAttacker');
		}
		StateChange = 1;
		return;		
	}
	else
	{
		// End:0x1BF
		if(__NFUN_130__(__NFUN_130__(MyPawn.bPlayerIsEnemy, LookAtMe.bPlayer), DudeDressedAsDude(LookAtMe)))
		{
			// End:0x185
			if(MyPawn.bHasViolentWeapon)
			{
				MyPawn.DropBoltons(MyPawn.Velocity);
				SetAttacker(LookAtMe);
				MakeMoreAlert();
				SaveAttackerData(LookAtMe);
				GotoStateSave('RecognizeAttacker');
				StateChange = 1;
				return;				
			}
			else
			{
				DangerPos = LookAtMe.Location;
				GenSafeRangeMin();
				InterestPawn = LookAtMe;
				GotoStateSave('ShyToSafeDistance');
				StateChange = 1;
				return;
			}
		}
	}
	super.ActOnPawnLooks(LookAtMe, StateChange);
	return;
}
