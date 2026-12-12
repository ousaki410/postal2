Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.AssessAttacker.BeginState'
function BeginState()
{
	PrintThisState();
	MyPawn.StopAcc();
	bSaidGetDown = false;
	SetNextState('ShootAtAttacker');
	SwitchToBestWeapon();
	Focus = Attacker;
	// End:0x69
	if(__NFUN_119__(Attacker, none))
	{
		// End:0x61
		if(Attacker.bPlayer)
		{
			bImportantDialog = true;			
		}
		else
		{
			bImportantDialog = false;
		}
	}
	return;
}
