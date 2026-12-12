Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.BeingShocked.EndingGettingShocked'
function EndingGettingShocked()
{
	MyPawn.ChangeAnimation();
	InterestPawn = Attacker;
	// End:0x92
	if(__NFUN_177__(__NFUN_172__(float(MyPawn.Health), MyPawn.HealthMax), MyPawn.TakesShockerDamage))
	{
		CurrentFloat = float(int(__NFUN_171__(__NFUN_172__(__NFUN_175__(CurrentFloat, float(MyPawn.Health)), MyPawn.HealthMax), float(5))));
		GotoStateSave('RestAfterBigHurt');		
	}
	else
	{
		CurrentFloat = __NFUN_174__(__NFUN_175__(CurrentFloat, float(MyPawn.Health)), float(1));
		GotoStateSave('FallAfterShocked');
	}
	return;
}
