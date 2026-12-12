Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.LegMotionToTarget.SetupSideStep'
function SetupSideStep()
{
	local float goright;

	checkrot = Vector(MyPawn.Rotation);
	DestPoint = MyPawn.Location;
	__NFUN_184__(DestPoint.X, __NFUN_171__(__NFUN_171__(goright, float(128)), checkrot.Y));
	__NFUN_185__(DestPoint.Y, __NFUN_171__(__NFUN_171__(goright, float(128)), checkrot.X));
	__NFUN_185__(DestPoint.Z, float(50));
	AdjustPointForWalls(DestPoint, MyPawn.Location);
	// End:0x149
	if(__NFUN_178__(__NFUN_225__(__NFUN_216__(DestPoint, MyPawn.Location)), __NFUN_171__(float(2), MyPawn.CollisionRadius)))
	{
		goright = __NFUN_169__(goright);
		DestPoint = MyPawn.Location;
		__NFUN_184__(DestPoint.X, __NFUN_171__(__NFUN_171__(goright, float(128)), checkrot.Y));
		__NFUN_185__(DestPoint.Y, __NFUN_171__(__NFUN_171__(goright, float(128)), checkrot.X));
		AdjustPointForWalls(DestPoint, MyPawn.Location);
	}
	MovePoint = DestPoint;
	MoveTarget = none;
	FocalPoint = DestPoint;
	Focus = none;
	bPreserveMotionValues = true;
	GotoStateSave('OnePassMove');
	return;
}
