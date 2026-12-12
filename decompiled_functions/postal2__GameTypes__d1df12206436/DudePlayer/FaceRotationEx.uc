Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.FaceRotationEx'
simulated function FaceRotationEx()
{
	local @NULL NewRotation;

	// End:0x36
	if(__NFUN_154__(int(Pawn.Physics), int(11)))
	{
		__NFUN_299__(Pawn.OnLadder.WallDir);		
	}
	else
	{
		// End:0x7C
		if(__NFUN_130__(__NFUN_130__(__NFUN_180__(__NFUN_225__(Pawn.Acceleration), float(0)), __NFUN_129__(PressingFire())), __NFUN_129__(PressingAltFire())))
		{
			NewRotation = Pawn.Rotation;
		}
		// End:0xC1
		if(IsRotNotReached(Pawn.Rotation, NewRotation))
		{
			NewRotation = xRotatorSpringInterpFixed(NewRotation, Pawn.Rotation, DeltaTime, 1200.0000000);
		}
		// End:0x101
		if(__NFUN_132__(__NFUN_154__(int(Pawn.Physics), int(1)), __NFUN_154__(int(Pawn.Physics), int(2))))
		{
			NewRotation.Pitch = 0;
		}
		Pawn.__NFUN_299__(NewRotation);
	}
	return;
}
