Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Mover.InterpolateTo'
final function InterpolateTo()
{
	local byte NewKeyNum;

	NewKeyNum = byte(__NFUN_251__(int(NewKeyNum), 0, __NFUN_147__(8, 1)));
	// End:0x89
	if(__NFUN_130__(__NFUN_154__(int(NewKeyNum), int(PrevKeyNum)), __NFUN_155__(int(KeyNum), int(PrevKeyNum))))
	{
		PhysAlpha = __NFUN_175__(1.0000000, PhysAlpha);
		OldPos = __NFUN_215__(BasePos, KeyPos[int(KeyNum)]);
		OldRot = __NFUN_316__(BaseRot, KeyRot[int(KeyNum)]);		
	}
	else
	{
		OldPos = Location;
		OldRot = Rotation;
		PhysAlpha = 0.0000000;
	}
	__NFUN_3970__(8);
	bInterpolating = true;
	PrevKeyNum = KeyNum;
	KeyNum = NewKeyNum;
	PhysRate = __NFUN_172__(1.0000000, __NFUN_245__(Seconds, 0.0050000));
	__NFUN_165__(ClientUpdate);
	SimOldPos = OldPos;
	SimOldRotYaw = OldRot.Yaw;
	SimOldRotPitch = OldRot.Pitch;
	SimOldRotRoll = OldRot.Roll;
	SimInterpolate.X = __NFUN_171__(100.0000000, PhysAlpha);
	SimInterpolate.Y = __NFUN_171__(100.0000000, __NFUN_245__(0.0100000, PhysRate));
	SimInterpolate.Z = __NFUN_174__(__NFUN_171__(256.0000000, float(PrevKeyNum)), float(KeyNum));
	return;
}
