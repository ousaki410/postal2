Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.StrategicSideStep'
function StrategicSideStep()
{
	local byte StateChange;

	startdir = Vector(MyPawn.Rotation);
	__NFUN_184__(startdir.X, __NFUN_172__(__NFUN_175__(__NFUN_195__(), 0.5000000), float(8)));
	__NFUN_184__(startdir.Y, __NFUN_172__(__NFUN_175__(__NFUN_195__(), 0.5000000), float(8)));
	startdir = __NFUN_226__(startdir);
	// End:0x94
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
	checkpoint = __NFUN_215__(MyPawn.Location, __NFUN_213__(float(__NFUN_146__(__NFUN_167__(200), 100)), usevect));
	HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, MyPawn.Location, true);
	// End:0x14E
	if(__NFUN_119__(HitActor, none))
	{
		MovePointFromWall(HitLocation, HitNormal, MyPawn);
		checkpoint = HitLocation;
	}
	// End:0x259
	if(__NFUN_130__(__NFUN_119__(HitActor, none), __NFUN_178__(__NFUN_225__(__NFUN_216__(HitLocation, MyPawn.Location)), float(70))))
	{
		usevect.X = __NFUN_169__(usevect.X);
		usevect.Y = __NFUN_169__(usevect.Y);
		checkpoint = __NFUN_215__(MyPawn.Location, __NFUN_213__(float(__NFUN_146__(__NFUN_167__(200), 100)), usevect));
		HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, MyPawn.Location, true);
		// End:0x222
		if(__NFUN_119__(HitActor, none))
		{
			MovePointFromWall(HitLocation, HitNormal, MyPawn);
			checkpoint = HitLocation;
		}
		// End:0x259
		if(__NFUN_130__(__NFUN_119__(HitActor, none), __NFUN_178__(__NFUN_225__(__NFUN_216__(HitLocation, MyPawn.Location)), float(70))))
		{
			StateChange = 0;
			return;
		}
	}
	AfterStrategicSideStep(checkpoint);
	StateChange = 1;
	return;
}
