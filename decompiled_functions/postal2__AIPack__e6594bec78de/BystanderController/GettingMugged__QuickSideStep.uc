Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.GettingMugged.QuickSideStep'
function QuickSideStep()
{
	local @NULL HitActor;

	startdir = Vector(MyPawn.Rotation);
	startdir = __NFUN_226__(startdir);
	// End:0x5E
	if(__NFUN_178__(__NFUN_195__(), 0.5000000))
	{
		usevect.X = __NFUN_169__(startdir.Y);
		usevect.Y = startdir.X;		
	}
	else
	{
		usevect.X = startdir.Y;
		usevect.Y = __NFUN_169__(startdir.X);
	}
	usevect.Z = startdir.Z;
	checkpoint = __NFUN_215__(MyPawn.Location, __NFUN_213__(float(100), usevect));
	HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, MyPawn.Location, true);
	// End:0x112
	if(__NFUN_119__(HitActor, none))
	{
		MovePointFromWall(HitLocation, HitNormal, MyPawn);
		checkpoint = HitLocation;
	}
	// End:0x21B
	if(__NFUN_130__(__NFUN_119__(HitActor, none), __NFUN_178__(__NFUN_225__(__NFUN_216__(HitLocation, MyPawn.Location)), float(50))))
	{
		usevect.X = __NFUN_169__(usevect.X);
		usevect.Y = __NFUN_169__(usevect.Y);
		checkpoint = __NFUN_215__(MyPawn.Location, __NFUN_213__(float(100), usevect));
		HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, MyPawn.Location, true);
		// End:0x1E0
		if(__NFUN_119__(HitActor, none))
		{
			MovePointFromWall(HitLocation, HitNormal, MyPawn);
			checkpoint = HitLocation;
		}
		// End:0x21B
		if(__NFUN_130__(__NFUN_119__(HitActor, none), __NFUN_178__(__NFUN_225__(__NFUN_216__(HitLocation, MyPawn.Location)), float(50))))
		{
			__NFUN_113__('GettingMugged', 'WaitingAgain');
			return;
		}
	}
	bDontSetFocus = true;
	bStraightPath = true;
	SetEndPoint(checkpoint, 50.0000000);
	MoveTarget = none;
	MovePoint = checkpoint;
	bMovePointValid = true;
	UseEndRadius = 50.0000000;
	return;
}
