Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.RaptorController.ShouldAttemptJump'
function ShouldAttemptJump()
{
	local @NULL Destination;

	// End:0x2D
	if(__NFUN_176__(__NFUN_186__(__NFUN_175__(Pawn.Location.Z, Destination.Z)), 100.0000000))
	{
		return false;
	}
	TraceDest = Destination;
	__NFUN_184__(TraceDest.Z, __NFUN_171__(CollisionHeight, 1.2000000));
	// End:0x6D
	if(__NFUN_129__(__NFUN_548__(TraceDest, Pawn.Location)))
	{
		return false;
	}
	JumpVector = __NFUN_216__(Pawn.Location, Destination);
	ZDist = JumpVector.Z;
	JumpVector.Z = 0.0000000;
	XYDist = __NFUN_225__(JumpVector);
	JumpVector = __NFUN_214__(JumpVector, XYDist);
	// End:0x107
	if(__NFUN_179__(Pawn.PhysicsVolume.Gravity.Z, float(0)))
	{
		__NFUN_182__(JumpVector.X, Pawn.GroundSpeed);
		return true;
	}
	ReachTime = __NFUN_172__(XYDist, Pawn.GroundSpeed);
	JumpVector.Z = __NFUN_175__(__NFUN_172__(ZDist, ReachTime), __NFUN_171__(__NFUN_171__(0.5000000, Pawn.PhysicsVolume.Gravity.Z), ReachTime));
	// End:0x268
	if(__NFUN_130__(__NFUN_178__(JumpVector.Z, Pawn.JumpZ), __NFUN_181__(Pawn.PhysicsVolume.Gravity.Z, 0.0000000)))
	{
		ReachTime = __NFUN_172__(__NFUN_174__(__NFUN_171__(-1.0000000, Pawn.JumpZ), __NFUN_193__(__NFUN_174__(__NFUN_171__(Pawn.JumpZ, Pawn.JumpZ), __NFUN_171__(__NFUN_171__(2.0000000, Pawn.PhysicsVolume.Gravity.Z), ZDist)))), Pawn.PhysicsVolume.Gravity.Z);
		ReachTime = __NFUN_245__(ReachTime, 0.0500000);
		XYSpeed = __NFUN_244__(Pawn.GroundSpeed, __NFUN_172__(XYDist, ReachTime));		
	}
	else
	{
		return false;
	}
	__NFUN_182__(JumpVector.X, __NFUN_169__(XYSpeed));
	__NFUN_182__(JumpVector.Y, __NFUN_169__(XYSpeed));
	JumpVector.Z = Pawn.JumpZ;
	return true;
	return;
}
