Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShootAtAttacker.BeginState'
function BeginState()
{
	local @NULL p2weap;

	PrintThisState();
	MyPawn.PlayTurnHeadStraightAnim(0.2000000);
	MyPawn.StopAcc();
	ScreamState = 0;
	MyPawn.bCanPickupInventory = false;
	// End:0x69
	if(__NFUN_119__(Attacker, none))
	{
		Enemy = Attacker;
		SetNextState(__NFUN_284__(), 'WaitTillFacing');		
	}
	else
	{
		FullClearAttacker();
		GotoStateSave('LookAroundForTrouble');
		return;
	}
	// End:0x99
	if(__NFUN_177__(MyPawn.WillUseCover, float(0)))
	{
		CheckForValidSafePoint(true);
	}
	WorkFloat = __NFUN_172__(MyPawn.GetTwitch(), float(3));
	SayTime = 0.0000000;
	// End:0xDC
	if(Attacker.bPlayer)
	{
		bImportantDialog = true;		
	}
	else
	{
		bImportantDialog = false;
	}
	return;
}
