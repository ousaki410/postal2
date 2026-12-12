Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.ReplicateMove'
function ReplicateMove()
{
	local float DeltaTime;

	// End:0x2A
	if(__NFUN_119__(PendingMove, none))
	{
		PendingMove.SetMoveFor(self, DeltaTime, NewAccel, DoubleClickMove);
	}
	// End:0x194
	if(__NFUN_119__(SavedMoves, none))
	{
		NewMove = SavedMoves;
		AccelNorm = __NFUN_226__(NewAccel);
		J0x4D:

		// End:0x106 [Loop If]
		if(__NFUN_119__(NewMove.NextMove, none))
		{
			// End:0xEF
			if(__NFUN_132__(__NFUN_132__(NewMove.bPressedJump, __NFUN_130__(__NFUN_155__(int(NewMove.DoubleClickMove), int(0)), __NFUN_150__(int(NewMove.DoubleClickMove), 5))), __NFUN_130__(__NFUN_218__(NewMove.Acceleration, NewAccel), __NFUN_176__(__NFUN_219__(__NFUN_226__(NewMove.Acceleration), AccelNorm), 0.9500000))))
			{
				OldMove = NewMove;
			}
			NewMove = NewMove.NextMove;
			// [Loop Continue]
			goto J0x4D;
		}
		// End:0x194
		if(__NFUN_132__(__NFUN_132__(NewMove.bPressedJump, __NFUN_130__(__NFUN_155__(int(NewMove.DoubleClickMove), int(0)), __NFUN_150__(int(NewMove.DoubleClickMove), 5))), __NFUN_130__(__NFUN_218__(NewMove.Acceleration, NewAccel), __NFUN_176__(__NFUN_219__(__NFUN_226__(NewMove.Acceleration), AccelNorm), 0.9500000))))
		{
			OldMove = NewMove;
		}
	}
	LastMove = NewMove;
	NewMove = GetFreeMove();
	// End:0x1B8
	if(__NFUN_114__(NewMove, none))
	{
		return;
	}
	NewMove.SetMoveFor(self, DeltaTime, NewAccel, DoubleClickMove);
	// End:0x206
	if(__NFUN_119__(Pawn, none))
	{
		AdjustRadius(__NFUN_171__(NewMove.Delta, Pawn.GroundSpeed));
	}
	ProcessMove(NewMove.Delta, NewMove.Acceleration, NewMove.DoubleClickMove, DeltaRot);
	// End:0x263
	if(__NFUN_119__(Pawn, none))
	{
		Pawn.__NFUN_3971__(NewMove.Delta);		
	}
	else
	{
		__NFUN_3971__(DeltaTime);
	}
	// End:0x284
	if(__NFUN_114__(PendingMove, none))
	{
		PendingMove = NewMove;		
	}
	else
	{
		NewMove.NextMove = FreeMoves;
		FreeMoves = NewMove;
		FreeMoves.Clear();
		NewMove = PendingMove;
	}
	NetMoveDelta = __NFUN_245__(__NFUN_172__(64.0000000, float(Player.CurrentNetSpeed)), 0.0110000);
	// End:0x31B
	if(__NFUN_130__(__NFUN_129__(PendingMove.bPressedJump), __NFUN_176__(PendingMove.Delta, __NFUN_175__(NetMoveDelta, ClientUpdateTime))))
	{
		return;		
	}
	else
	{
		// End:0x34E
		if(__NFUN_130__(__NFUN_176__(ClientUpdateTime, float(0)), __NFUN_176__(PendingMove.Delta, __NFUN_175__(NetMoveDelta, ClientUpdateTime))))
		{
			return;			
		}
		else
		{
			ClientUpdateTime = __NFUN_175__(PendingMove.Delta, NetMoveDelta);
			// End:0x382
			if(__NFUN_114__(SavedMoves, none))
			{
				SavedMoves = PendingMove;				
			}
			else
			{
				LastMove.NextMove = PendingMove;
			}
			PendingMove = none;
		}
	}
	// End:0x4BA
	if(__NFUN_119__(OldMove, none))
	{
		OldTimeDelta = __NFUN_244__(255.0000000, __NFUN_171__(__NFUN_175__(Level.TimeSeconds, OldMove.TimeStamp), float(500)));
		BuildAccel = __NFUN_215__(__NFUN_213__(0.0500000, OldMove.Acceleration), vect(0.5000000, 0.5000000, 0.5000000));
		OldAccel = __NFUN_146__(__NFUN_146__(__NFUN_148__(CompressAccel(int(BuildAccel.X)), 23), __NFUN_148__(CompressAccel(int(BuildAccel.Y)), 15)), __NFUN_148__(CompressAccel(int(BuildAccel.Z)), 7));
		// End:0x46D
		if(OldMove.bRun)
		{
			__NFUN_161__(OldAccel, 64);
		}
		// End:0x488
		if(OldMove.bDuck)
		{
			__NFUN_161__(OldAccel, 32);
		}
		// End:0x4A3
		if(OldMove.bPressedJump)
		{
			__NFUN_161__(OldAccel, 16);
		}
		__NFUN_161__(OldAccel, int(OldMove.DoubleClickMove));
	}
	ClientRoll = byte(__NFUN_156__(int(byte(__NFUN_149__(Rotation.Roll, 8))), 255));
	// End:0x4F9
	if(NewMove.bPressedJump)
	{
		bJumpStatus = __NFUN_129__(bJumpStatus);
	}
	// End:0x512
	if(__NFUN_114__(Pawn, none))
	{
		MoveLoc = Location;		
	}
	else
	{
		MoveLoc = Pawn.Location;
	}
	// End:0x5D9
	if(__NFUN_130__(__NFUN_217__(NewMove.Acceleration, vect(0.0000000, 0.0000000, 0.0000000)), __NFUN_154__(int(NewMove.DoubleClickMove), int(0))))
	{
		ShortServerMove(NewMove.TimeStamp, MoveLoc, NewMove.bRun, NewMove.bDuck, bJumpStatus, ClientRoll, __NFUN_146__(__NFUN_144__(__NFUN_156__(32767, __NFUN_145__(Rotation.Pitch, 2)), 32768), __NFUN_156__(32767, __NFUN_145__(Rotation.Yaw, 2))));		
	}
	else
	{
		ServerMove(NewMove.TimeStamp, __NFUN_212__(NewMove.Acceleration, float(10)), MoveLoc, NewMove.bRun, NewMove.bDuck, bJumpStatus, NewMove.DoubleClickMove, ClientRoll, __NFUN_146__(__NFUN_144__(__NFUN_156__(32767, __NFUN_145__(Rotation.Pitch, 2)), 32768), __NFUN_156__(32767, __NFUN_145__(Rotation.Yaw, 2))), byte(OldTimeDelta), OldAccel);
	}
	return;
}
