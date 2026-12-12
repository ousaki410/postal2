Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.BeingShocked.BeginState'
function BeginState()
{
	PrintThisState();
	MyPawn.StopPuking();
	MyPawn.ShouldCrouch(false);
	CurrentFloat = float(MyPawn.Health);
	// End:0x5A
	if(__NFUN_119__(Focus, none))
	{
		FocalPoint = Focus.Location;
	}
	Focus = none;
	MyPawn.StopAcc();
	MyPawn.SetMood(1, 1.0000000);
	MyPawn.PlayShockedAnim();
	StateCount = 0;
	return;
}
