Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.SetupBackStep'
function SetupBackStep()
{
	local float BaseDist;

	// End:0xD5
	if(__NFUN_114__(Attacker, none))
	{
		checkrot = Vector(MyPawn.Rotation);
		DestPoint = MyPawn.Location;
		__NFUN_185__(DestPoint.X, __NFUN_171__(__NFUN_174__(BaseDist, __NFUN_171__(__NFUN_195__(), RandDist)), checkrot.X));
		__NFUN_185__(DestPoint.Y, __NFUN_171__(__NFUN_174__(BaseDist, __NFUN_171__(__NFUN_195__(), RandDist)), checkrot.Y));
		AdjustPointForWalls(DestPoint, MyPawn.Location);
		MovePoint = DestPoint;
		MoveTarget = none;
		FocalPoint = DestPoint;
		Focus = none;
		bPreserveMotionValues = true;
		GotoStateSave('OnePassMove');
	}
	return;
}
