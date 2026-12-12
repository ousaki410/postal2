Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DoorMover.PostBeginPlay'
function PostBeginPlay()
{
	local @NULL Loc;

	Rot = Rotation;
	__NFUN_161__(Rot.Yaw, 16384);
	Rot.Yaw = __NFUN_156__(Rot.Yaw, 65535);
	RotDir = __NFUN_226__(Vector(Rot));
	Rot = Rotation;
	BoardNum = 0;
	// End:0x9A
	if(BoardsOnBack)
	{
		BoardDir = 1;
		__NFUN_161__(Rot.Yaw, 32668);
		Rot.Yaw = __NFUN_156__(Rot.Yaw, 65535);		
	}
	else
	{
		BoardDir = -1;
	}
	// End:0xB8
	if(HasTopBoard)
	{
		HasBoard[0] = 1;
	}
	// End:0xCB
	if(HasMiddleBoard)
	{
		HasBoard[1] = 1;
	}
	// End:0xDF
	if(HasBottomBoard)
	{
		HasBoard[2] = 1;
	}
	usewidth = CollisionRadius;
	usethick = 16.0000000;
	usez = __NFUN_172__(CollisionHeight, float(2));
	Loc = Location;
	__NFUN_184__(Loc.X, __NFUN_175__(__NFUN_171__(usewidth, RotDir.X), __NFUN_171__(__NFUN_171__(float(BoardDir), usethick), RotDir.Y)));
	__NFUN_184__(Loc.Y, __NFUN_174__(__NFUN_171__(usewidth, RotDir.Y), __NFUN_171__(__NFUN_171__(float(BoardDir), usethick), RotDir.X)));
	__NFUN_184__(Loc.Z, usez);
	__NFUN_184__(Loc.Z, CollisionHeight);
	i = 0;
	J0x1AC:

	// End:0x245 [Loop If]
	if(__NFUN_150__(i, 3))
	{
		// End:0x22A
		if(__NFUN_130__(__NFUN_154__(int(HasBoard[i]), 1), __NFUN_114__(Boards[i], none)))
		{
			Rot.Roll = __NFUN_147__(__NFUN_146__(Rotation.Roll, __NFUN_167__(4000)), 2000);
			Boards[i] = __NFUN_278__(Class'Postal2Game.DoorBoard',,, Loc, Rot);
			__NFUN_139__(BoardNum);
		}
		__NFUN_185__(Loc.Z, usez);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1AC;
	}
	// End:0x276
	if(__NFUN_151__(int(BoardNum), 0))
	{
		StaysLocked = false;
		// End:0x26E
		if(BoardsOnBack)
		{
			LockedFront = true;			
		}
		else
		{
			LockedBack = true;
		}
	}
	AllowOpenTry = true;
	// End:0x29C
	if(bMakeBuffer)
	{
		Bufferpoint = __NFUN_278__(Class'Postal2Game.DoorBufferPoint', self,, Location);
	}
	RotDir = Vector(Rotation);
	BackPoint = Location;
	FrontPoint = Location;
	BackPointHinge = Location;
	FrontPointHinge = Location;
	__NFUN_184__(BackPoint.X, __NFUN_175__(__NFUN_171__(__NFUN_171__(float(2), RotDir.X), CollisionRadius), __NFUN_171__(RotDir.Y, CollisionRadius)));
	__NFUN_184__(BackPoint.Y, __NFUN_175__(__NFUN_171__(__NFUN_171__(float(2), RotDir.Y), CollisionRadius), __NFUN_171__(RotDir.X, CollisionRadius)));
	__NFUN_184__(FrontPoint.X, __NFUN_175__(__NFUN_171__(__NFUN_171__(float(-2), RotDir.X), CollisionRadius), __NFUN_171__(RotDir.Y, CollisionRadius)));
	__NFUN_184__(FrontPoint.Y, __NFUN_175__(__NFUN_171__(__NFUN_171__(float(-2), RotDir.Y), CollisionRadius), __NFUN_171__(RotDir.X, CollisionRadius)));
	__NFUN_184__(BackPointHinge.X, __NFUN_171__(__NFUN_171__(float(2), RotDir.X), CollisionRadius));
	__NFUN_184__(BackPointHinge.Y, __NFUN_171__(__NFUN_171__(float(2), RotDir.Y), CollisionRadius));
	__NFUN_184__(BackPointHinge.Z, CollisionHeight);
	__NFUN_184__(FrontPointHinge.X, __NFUN_171__(__NFUN_171__(float(-2), RotDir.X), CollisionRadius));
	__NFUN_184__(FrontPointHinge.Y, __NFUN_171__(__NFUN_171__(float(-2), RotDir.Y), CollisionRadius));
	__NFUN_184__(FrontPointHinge.Z, CollisionHeight);
	// End:0x49E
	foreach __NFUN_304__(Class'Engine.Door', newnode)
	{
		// End:0x49D
		if(__NFUN_254__(newnode.DoorTag, Tag))
		{
			DoorPathNode = newnode;
			// End:0x49E
			break;
		}		
	}	
	// End:0x4E3
	if(__NFUN_119__(DoorPathNode, none))
	{
		// End:0x4D2
		if(__NFUN_132__(LockedFront, LockedBack))
		{
			DoorPathNode.bBlocked = true;			
		}
		else
		{
			DoorPathNode.bBlocked = false;
		}
	}
	return;
}
