Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.SetupMoveForRunner'
function SetupMoveForRunner()
{
	local @NULL Asker;

	// End:0x228
	if(__NFUN_119__(Asker, Attacker))
	{
		// End:0x23
		if(__NFUN_154__(__NFUN_167__(2), 0))
		{
			goright = 1;			
		}
		else
		{
			goright = -1;
		}
		checkrot = Vector(MyPawn.Rotation);
		DestPoint = MyPawn.Location;
		__NFUN_184__(DestPoint.X, __NFUN_174__(__NFUN_171__(float(__NFUN_144__(goright, 128)), checkrot.Y), __NFUN_171__(__NFUN_171__(__NFUN_195__(), float(128)), checkrot.X)));
		__NFUN_185__(DestPoint.Y, __NFUN_174__(__NFUN_171__(float(__NFUN_144__(goright, 128)), checkrot.X), __NFUN_171__(__NFUN_171__(__NFUN_195__(), float(128)), checkrot.Y)));
		__NFUN_185__(DestPoint.Z, float(50));
		AdjustPointForWalls(DestPoint, MyPawn.Location);
		// End:0x1CF
		if(__NFUN_178__(__NFUN_225__(__NFUN_216__(DestPoint, MyPawn.Location)), __NFUN_171__(float(2), MyPawn.CollisionRadius)))
		{
			goright = __NFUN_143__(goright);
			DestPoint = MyPawn.Location;
			__NFUN_184__(DestPoint.X, __NFUN_174__(__NFUN_171__(float(__NFUN_144__(goright, 128)), checkrot.Y), __NFUN_171__(__NFUN_171__(__NFUN_195__(), float(128)), checkrot.X)));
			__NFUN_185__(DestPoint.Y, __NFUN_174__(__NFUN_171__(float(__NFUN_144__(goright, 128)), checkrot.X), __NFUN_171__(__NFUN_171__(__NFUN_195__(), float(128)), checkrot.Y)));
			AdjustPointForWalls(DestPoint, MyPawn.Location);
		}
		MovePoint = DestPoint;
		MoveTarget = none;
		FocalPoint = DestPoint;
		Focus = none;
		bPreserveMotionValues = true;
		// End:0x21D
		if(__NFUN_132__(__NFUN_281__('WaitOnOtherGuy'), __NFUN_281__('OnePassMove')))
		{
			__NFUN_113__('StepForward');			
		}
		else
		{
			GotoStateSave('StepForward');
		}
	}
	return;
}
