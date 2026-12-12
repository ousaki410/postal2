Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.MoveAwayFromDoorBase'
function MoveAwayFromDoorBase()
{
	local @NULL TheDoor;

	movedir = __NFUN_226__(__NFUN_216__(MyPawn.Location, TheDoor.Location));
	DestPoint = MyPawn.Location;
	__NFUN_184__(DestPoint.X, __NFUN_171__(__NFUN_174__(float(160), __NFUN_171__(__NFUN_195__(), float(160))), movedir.X));
	__NFUN_184__(DestPoint.Y, __NFUN_171__(__NFUN_174__(float(160), __NFUN_171__(__NFUN_195__(), float(160))), movedir.Y));
	AdjustPointForWalls(DestPoint, MyPawn.Location);
	PrintDialogue("watch it!");
	SayTime = Say(MyPawn.myDialog.lGetBumped);
	MovePoint = DestPoint;
	MoveTarget = none;
	bDontSetFocus = true;
	bPreserveMotionValues = true;
	GotoStateSave('OnePassMove');
	return;
}
