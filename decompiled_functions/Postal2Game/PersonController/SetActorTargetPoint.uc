Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RunToTarget.SetActorTargetPoint'
function SetActorTargetPoint()
{
	local @NULL DestPoint;

	super(LambController).SetActorTargetPoint(DestPoint, bStrictCheck);
	// End:0x5E
	if(__NFUN_130__(__NFUN_119__(Door(MoveTarget), none), __NFUN_119__(Door(MoveTarget).MyDoor, none)))
	{
		Door(MoveTarget).MyDoor.Bump(Pawn);
	}
	return;
}
