Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.TalkingWithSomeoneMaster.EndState'
function EndState()
{
	MyPawn.TermSecondaryChannels();
	MyPawn.ChangePhysicsAnimUpdate(true);
	MyPawn.ChangeAnimation();
	// End:0x71
	if(__NFUN_119__(InterestPawn, none))
	{
		P2MoCapPawn(InterestPawn).TermSecondaryChannels();
		P2MoCapPawn(InterestPawn).ChangePhysicsAnimUpdate(true);
		InterestPawn.ChangeAnimation();
	}
	MyPawn.SetMood(0, 1.0000000);
	bImportantDialog = false;
	return;
}
