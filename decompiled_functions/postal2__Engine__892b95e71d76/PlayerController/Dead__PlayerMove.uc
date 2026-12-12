Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.Dead.PlayerMove'
function PlayerMove()
{
	local float DeltaTime;

	// End:0xE7
	if(__NFUN_129__(bFrozen))
	{
		// End:0x27
		if(bPressedJump)
		{
			Fire(0.0000000);
			bPressedJump = false;
		}
		__NFUN_229__(Rotation, X, Y, Z);
		ViewRotation = Rotation;
		__NFUN_161__(ViewRotation.Yaw, int(__NFUN_171__(__NFUN_171__(32.0000000, DeltaTime), aTurn)));
		__NFUN_161__(ViewRotation.Pitch, int(__NFUN_171__(__NFUN_171__(32.0000000, DeltaTime), aLookUp)));
		ViewRotation.Pitch = LimitPitch(ViewRotation.Pitch);
		__NFUN_299__(ViewRotation);
		// End:0xE4
		if(__NFUN_150__(int(Role), int(ROLE_Authority)))
		{
			ReplicateMove(DeltaTime, vect(0.0000000, 0.0000000, 0.0000000), 0, rot(0, 0, 0));
		}		
	}
	else
	{
		// End:0x10F
		if(__NFUN_132__(__NFUN_178__(TimerRate, 0.0000000), __NFUN_177__(TimerRate, 1.0000000)))
		{
			bFrozen = false;
		}
	}
	ViewShake(DeltaTime);
	ViewFlash(DeltaTime);
	return;
}
