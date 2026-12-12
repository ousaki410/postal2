Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.PlayerSpidering.UpdateRotation'
function UpdateRotation()
{
	local float DeltaTime;

	// End:0x2A
	if(__NFUN_132__(bInterpolating, Pawn.bInterpolating))
	{
		ViewShake(DeltaTime);
		return;
	}
	TurnTarget = none;
	bRotateToDesired = false;
	bSetTurnRot = false;
	// End:0x8D
	if(__NFUN_132__(__NFUN_114__(Pawn.Base, none), __NFUN_217__(Pawn.Floor, vect(0.0000000, 0.0000000, 0.0000000))))
	{
		MyFloor = vect(0.0000000, 0.0000000, 1.0000000);		
	}
	else
	{
		MyFloor = Pawn.Floor;
	}
	// End:0x206
	if(__NFUN_218__(MyFloor, OldFloor))
	{
		RealFloor = MyFloor;
		MyFloor = __NFUN_226__(__NFUN_215__(__NFUN_213__(__NFUN_171__(float(6), DeltaTime), MyFloor), __NFUN_213__(__NFUN_175__(float(1), __NFUN_171__(float(6), DeltaTime)), OldFloor)));
		// End:0x10F
		if(__NFUN_177__(__NFUN_219__(RealFloor, MyFloor), 0.9990000))
		{
			MyFloor = RealFloor;
		}
		CrossDir = __NFUN_226__(__NFUN_220__(RealFloor, OldFloor));
		FwdDir = __NFUN_220__(CrossDir, MyFloor);
		OldFwdDir = __NFUN_220__(CrossDir, OldFloor);
		ViewX = __NFUN_215__(__NFUN_215__(__NFUN_212__(MyFloor, __NFUN_219__(OldFloor, ViewX)), __NFUN_212__(CrossDir, __NFUN_219__(CrossDir, ViewX))), __NFUN_212__(FwdDir, __NFUN_219__(OldFwdDir, ViewX)));
		ViewX = __NFUN_226__(ViewX);
		ViewZ = __NFUN_215__(__NFUN_215__(__NFUN_212__(MyFloor, __NFUN_219__(OldFloor, ViewZ)), __NFUN_212__(CrossDir, __NFUN_219__(CrossDir, ViewZ))), __NFUN_212__(FwdDir, __NFUN_219__(OldFwdDir, ViewZ)));
		ViewZ = __NFUN_226__(ViewZ);
		OldFloor = MyFloor;
		ViewY = __NFUN_226__(__NFUN_220__(MyFloor, ViewX));
	}
	// End:0x35C
	if(__NFUN_132__(__NFUN_181__(aTurn, float(0)), __NFUN_181__(aLookUp, float(0))))
	{
		// End:0x260
		if(__NFUN_181__(aTurn, float(0)))
		{
			ViewX = __NFUN_226__(__NFUN_215__(ViewX, __NFUN_212__(__NFUN_213__(float(2), ViewY), __NFUN_187__(__NFUN_171__(__NFUN_171__(0.0005000, DeltaTime), aTurn)))));
		}
		// End:0x348
		if(__NFUN_181__(aLookUp, float(0)))
		{
			OldX = ViewX;
			ViewX = __NFUN_226__(__NFUN_215__(ViewX, __NFUN_212__(__NFUN_213__(float(2), ViewZ), __NFUN_187__(__NFUN_171__(__NFUN_171__(0.0005000, DeltaTime), aLookUp)))));
			ViewZ = __NFUN_226__(__NFUN_220__(ViewX, ViewY));
			// End:0x348
			if(__NFUN_176__(__NFUN_219__(ViewZ, MyFloor), 0.7070000))
			{
				OldX = __NFUN_226__(__NFUN_216__(OldX, __NFUN_212__(MyFloor, __NFUN_219__(MyFloor, OldX))));
				// End:0x320
				if(__NFUN_177__(__NFUN_219__(ViewX, MyFloor), float(0)))
				{
					ViewX = __NFUN_226__(__NFUN_215__(OldX, MyFloor));					
				}
				else
				{
					ViewX = __NFUN_226__(__NFUN_216__(OldX, MyFloor));
				}
				ViewZ = __NFUN_226__(__NFUN_220__(ViewX, ViewY));
			}
		}
		ViewY = __NFUN_226__(__NFUN_220__(MyFloor, ViewX));
	}
	ViewRotation = OrthoRotation(ViewX, ViewY, ViewZ);
	__NFUN_299__(ViewRotation);
	ViewShake(DeltaTime);
	ViewFlash(DeltaTime);
	Pawn.FaceRotation(ViewRotation, DeltaTime);
	return;
}
