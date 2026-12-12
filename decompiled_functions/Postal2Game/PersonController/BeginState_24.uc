Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.Destroying.BeginState'
function BeginState()
{
	super.BeginState();
	// End:0x32
	if(__NFUN_119__(MyPawn, none))
	{
		MyPawn.bTeamLeader = false;
		MyPawn.MyLeader = none;
	}
	FullClearAttacker();
	// End:0x5E
	if(__NFUN_119__(CheckDoor, none))
	{
		CheckDoor.RemoveMe(MyPawn);
		CheckDoor = none;
	}
	return;
}
