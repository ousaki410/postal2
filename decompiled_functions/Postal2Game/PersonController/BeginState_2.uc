Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.TalkingWithSomeoneMaster.BeginState'
function BeginState()
{
	StateCount = 0;
	MyPawn.StopAcc();
	PrintThisState();
	Focus = InterestPawn;
	// End:0x7F
	if(__NFUN_132__(__NFUN_114__(InterestPawn, none), __NFUN_130__(__NFUN_119__(P2Player(InterestPawn.Controller), none), __NFUN_129__(P2Player(InterestPawn.Controller).AllowTalking()))))
	{
		GotoStateSave('Thinking');		
	}
	else
	{
		// End:0xB2
		if(__NFUN_130__(InterestPawn.bPlayer, __NFUN_151__(InterestPawn.Health, 0)))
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
