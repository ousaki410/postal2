Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.ServerMove'
function ServerMove()
{
	local float TimeStamp;

	// End:0x11
	if(__NFUN_179__(CurrentTimeStamp, TimeStamp))
	{
		return;
	}
	// End:0x245
	if(__NFUN_155__(int(OldTimeDelta), 0))
	{
		OldTimeStamp = __NFUN_175__(__NFUN_175__(TimeStamp, __NFUN_172__(float(OldTimeDelta), float(500))), 0.0010000);
		// End:0x245
		if(__NFUN_176__(CurrentTimeStamp, __NFUN_175__(OldTimeStamp, 0.0010000)))
		{
			Accel.X = float(__NFUN_196__(OldAccel, 23));
			// End:0xA3
			if(__NFUN_177__(Accel.X, float(127)))
			{
				Accel.X = __NFUN_171__(-1.0000000, __NFUN_175__(Accel.X, float(128)));
			}
			Accel.Y = float(__NFUN_156__(int(float(__NFUN_196__(OldAccel, 15))), 255));
			// End:0xF6
			if(__NFUN_177__(Accel.Y, float(127)))
			{
				Accel.Y = __NFUN_171__(-1.0000000, __NFUN_175__(Accel.Y, float(128)));
			}
			Accel.Z = float(__NFUN_156__(int(float(__NFUN_196__(OldAccel, 7))), 255));
			// End:0x149
			if(__NFUN_177__(Accel.Z, float(127)))
			{
				Accel.Z = __NFUN_171__(-1.0000000, __NFUN_175__(Accel.Z, float(128)));
			}
			__NFUN_221__(Accel, float(20));
			OldbRun = __NFUN_155__(__NFUN_156__(OldAccel, 64), 0);
			OldbDuck = __NFUN_155__(__NFUN_156__(OldAccel, 32), 0);
			NewbPressedJump = __NFUN_155__(__NFUN_156__(OldAccel, 16), 0);
			// End:0x1A3
			if(NewbPressedJump)
			{
				bJumpStatus = NewbJumpStatus;
			}
			switch(__NFUN_156__(OldAccel, 7))
			{
				// End:0x1BD
				case 0:
					OldDoubleClickMove = 0;
					// End:0x1FF
					break;
				// End:0x1CC
				case 1:
					OldDoubleClickMove = 1;
					// End:0x1FF
					break;
				// End:0x1DC
				case 2:
					OldDoubleClickMove = 2;
					// End:0x1FF
					break;
				// End:0x1EC
				case 3:
					OldDoubleClickMove = 3;
					// End:0x1FF
					break;
				// End:0x1FC
				case 4:
					OldDoubleClickMove = 4;
					// End:0x1FF
					break;
				// End:0xFFFF
				default:
					break;
			}
			MoveAutonomous(__NFUN_175__(OldTimeStamp, CurrentTimeStamp), OldbRun, OldbDuck, NewbPressedJump, OldDoubleClickMove, Accel, rot(0, 0, 0));
			CurrentTimeStamp = OldTimeStamp;
		}
	}
	ViewPitch = __NFUN_145__(View, 32768);
	ViewYaw = __NFUN_144__(2, __NFUN_147__(View, __NFUN_144__(32768, ViewPitch)));
	__NFUN_159__(ViewPitch, float(2));
	Accel = __NFUN_214__(InAccel, float(10));
	NewbPressedJump = __NFUN_243__(bJumpStatus, NewbJumpStatus);
	bJumpStatus = NewbJumpStatus;
	DeltaTime = __NFUN_175__(TimeStamp, CurrentTimeStamp);
	// End:0x349
	if(__NFUN_177__(ServerTimeStamp, float(0)))
	{
		__NFUN_184__(TimeMargin, __NFUN_175__(DeltaTime, __NFUN_171__(1.0100000, __NFUN_175__(Level.TimeSeconds, ServerTimeStamp))));
		// End:0x349
		if(__NFUN_177__(TimeMargin, MaxTimeMargin))
		{
			__NFUN_185__(TimeMargin, DeltaTime);
			// End:0x333
			if(__NFUN_176__(TimeMargin, 0.5000000))
			{
				MaxTimeMargin = default.MaxTimeMargin;				
			}
			else
			{
				MaxTimeMargin = 0.5000000;
			}
			DeltaTime = 0.0000000;
		}
	}
	CurrentTimeStamp = TimeStamp;
	ServerTimeStamp = Level.TimeSeconds;
	ViewRot.Pitch = ViewPitch;
	ViewRot.Yaw = ViewYaw;
	ViewRot.Roll = 0;
	__NFUN_299__(ViewRot);
	// End:0x4DD
	if(__NFUN_119__(Pawn, none))
	{
		Rot.Roll = __NFUN_144__(256, int(ClientRoll));
		Rot.Yaw = ViewYaw;
		// End:0x40F
		if(__NFUN_132__(__NFUN_154__(int(Pawn.Physics), int(3)), __NFUN_154__(int(Pawn.Physics), int(4))))
		{
			maxPitch = 2;			
		}
		else
		{
			maxPitch = 1;
		}
		// End:0x4A9
		if(__NFUN_130__(__NFUN_151__(ViewPitch, __NFUN_144__(maxPitch, RotationRate.Pitch)), __NFUN_150__(ViewPitch, __NFUN_147__(65536, __NFUN_144__(maxPitch, RotationRate.Pitch)))))
		{
			// End:0x483
			if(__NFUN_150__(ViewPitch, 32768))
			{
				Rot.Pitch = __NFUN_144__(maxPitch, RotationRate.Pitch);				
			}
			else
			{
				Rot.Pitch = __NFUN_147__(65536, __NFUN_144__(maxPitch, RotationRate.Pitch));
			}			
		}
		else
		{
			Rot.Pitch = ViewPitch;
		}
		DeltaRot = __NFUN_317__(Rotation, Rot);
		Pawn.__NFUN_299__(Rot);
	}
	// End:0x52C
	if(__NFUN_130__(__NFUN_114__(Level.Pauser, none), __NFUN_177__(DeltaTime, float(0))))
	{
		MoveAutonomous(DeltaTime, NewbRun, NewbDuck, NewbPressedJump, DoubleClickMove, Accel, DeltaRot);
	}
	// End:0x559
	if(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, LastUpdateTime), 0.3000000))
	{
		clientErr = 10000.0000000;		
	}
	else
	{
		// End:0x5D7
		if(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, LastUpdateTime), __NFUN_172__(180.0000000, float(Player.CurrentNetSpeed))))
		{
			// End:0x5AA
			if(__NFUN_114__(Pawn, none))
			{
				LocDiff = __NFUN_216__(Location, ClientLoc);				
			}
			else
			{
				LocDiff = __NFUN_216__(Pawn.Location, ClientLoc);
			}
			clientErr = __NFUN_219__(LocDiff, LocDiff);
		}
	}
	// End:0x878
	if(__NFUN_177__(clientErr, float(3)))
	{
		// End:0x614
		if(__NFUN_114__(Pawn, none))
		{
			ClientPhysics = Physics;
			ClientLoc = Location;
			ClientVel = Velocity;			
		}
		else
		{
			ClientPhysics = Pawn.Physics;
			ClientVel = Pawn.Velocity;
			ClientBase = Pawn.Base;
			// End:0x699
			if(__NFUN_119__(Mover(Pawn.Base), none))
			{
				ClientLoc = __NFUN_216__(Pawn.Location, Pawn.Base.Location);				
			}
			else
			{
				ClientLoc = Pawn.Location;
			}
			ClientFloor = Pawn.Floor;
		}
		LastUpdateTime = Level.TimeSeconds;
		// End:0x806
		if(__NFUN_132__(__NFUN_114__(Pawn, none), __NFUN_155__(int(Pawn.Physics), int(9))))
		{
			// End:0x7AF
			if(__NFUN_217__(ClientVel, vect(0.0000000, 0.0000000, 0.0000000)))
			{
				// End:0x776
				if(__NFUN_130__(__NFUN_130__(__NFUN_281__('PlayerWalking'), __NFUN_119__(Pawn, none)), __NFUN_154__(int(Pawn.Physics), int(1))))
				{
					VeryShortClientAdjustPosition(TimeStamp, ClientLoc.X, ClientLoc.Y, ClientLoc.Z, ClientBase);					
				}
				else
				{
					ShortClientAdjustPosition(TimeStamp, __NFUN_284__(), ClientPhysics, ClientLoc.X, ClientLoc.Y, ClientLoc.Z, ClientBase);
				}				
			}
			else
			{
				ClientAdjustPosition(TimeStamp, __NFUN_284__(), ClientPhysics, ClientLoc.X, ClientLoc.Y, ClientLoc.Z, ClientVel.X, ClientVel.Y, ClientVel.Z, ClientBase);
			}			
		}
		else
		{
			LongClientAdjustPosition(TimeStamp, __NFUN_284__(), ClientPhysics, ClientLoc.X, ClientLoc.Y, ClientLoc.Z, ClientVel.X, ClientVel.Y, ClientVel.Z, ClientBase, ClientFloor.X, ClientFloor.Y, ClientFloor.Z);
		}
	}
	return;
}
