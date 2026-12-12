Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.PlayerWalking.PlayerMove'
function PlayerMove()
{
	local float DeltaTime;

	// End:0x14
	if(__NFUN_114__(Pawn, none))
	{
		__NFUN_113__('Dead');
		return;
	}
	__NFUN_229__(Pawn.Rotation, X, Y, Z);
	NewAccel = __NFUN_215__(__NFUN_213__(aForward, X), __NFUN_213__(aStrafe, Y));
	NewAccel.Z = 0.0000000;
	// End:0x87
	if(__NFUN_176__(__NFUN_225__(NewAccel), 1.0000000))
	{
		NewAccel = vect(0.0000000, 0.0000000, 0.0000000);
	}
	DoubleClickMove = PlayerInput.CheckForDoubleClickMove(DeltaTime);
	GroundPitch = 0;
	ViewRotation = Rotation;
	// End:0x1F8
	if(__NFUN_154__(int(Pawn.Physics), int(1)))
	{
		// End:0x1F5
		if(__NFUN_130__(__NFUN_154__(int(bLook), 0), __NFUN_132__(__NFUN_130__(__NFUN_130__(__NFUN_218__(Pawn.Acceleration, vect(0.0000000, 0.0000000, 0.0000000)), bAlwaysLevel), bSnapToLevel), __NFUN_129__(bKeyboardLook))))
		{
			// End:0x153
			if(__NFUN_132__(bLookUpStairs, bSnapToLevel))
			{
				GroundPitch = __NFUN_524__(DeltaTime);
				ViewRotation.Pitch = GroundPitch;				
			}
			else
			{
				// End:0x1F5
				if(bCenterView)
				{
					ViewRotation.Pitch = __NFUN_156__(ViewRotation.Pitch, 65535);
					// End:0x19D
					if(__NFUN_151__(ViewRotation.Pitch, 32768))
					{
						__NFUN_162__(ViewRotation.Pitch, 65536);
					}
					ViewRotation.Pitch = int(__NFUN_171__(float(ViewRotation.Pitch), __NFUN_175__(float(1), __NFUN_171__(float(12), __NFUN_244__(0.0833000, DeltaTime)))));
					// End:0x1F5
					if(__NFUN_176__(__NFUN_186__(float(ViewRotation.Pitch)), float(1000)))
					{
						ViewRotation.Pitch = 0;
					}
				}
			}
		}		
	}
	else
	{
		// End:0x2B6
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bKeyboardLook), __NFUN_154__(int(bLook), 0)), bCenterView))
		{
			ViewRotation.Pitch = __NFUN_156__(ViewRotation.Pitch, 65535);
			// End:0x25E
			if(__NFUN_151__(ViewRotation.Pitch, 32768))
			{
				__NFUN_162__(ViewRotation.Pitch, 65536);
			}
			ViewRotation.Pitch = int(__NFUN_171__(float(ViewRotation.Pitch), __NFUN_175__(float(1), __NFUN_171__(float(12), __NFUN_244__(0.0833000, DeltaTime)))));
			// End:0x2B6
			if(__NFUN_176__(__NFUN_186__(float(ViewRotation.Pitch)), float(1000)))
			{
				ViewRotation.Pitch = 0;
			}
		}
	}
	Pawn.CheckBob(DeltaTime, Y);
	__NFUN_299__(ViewRotation);
	OldRotation = Rotation;
	UpdateRotation(DeltaTime, 1.0000000);
	// End:0x322
	if(__NFUN_130__(bPressedJump, Pawn.CannotJumpNow()))
	{
		bSaveJump = true;
		bPressedJump = false;		
	}
	else
	{
		bSaveJump = false;
	}
	// End:0x35F
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		ReplicateMove(DeltaTime, NewAccel, DoubleClickMove, __NFUN_317__(OldRotation, Rotation));		
	}
	else
	{
		ProcessMove(DeltaTime, NewAccel, DoubleClickMove, __NFUN_317__(OldRotation, Rotation));
	}
	bPressedJump = bSaveJump;
	return;
}
