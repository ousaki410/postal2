Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.JumpDest.SuggestMovePreparation'
event SuggestMovePreparation()
{
	local @NULL Other;

	// End:0x16
	if(__NFUN_114__(Other.Controller, none))
	{
		return false;
	}
	Num = GetPathIndex(Other.Controller.CurrentPath);
	// End:0x9E
	if(__NFUN_176__(__NFUN_186__(__NFUN_172__(Other.JumpZ, Other.PhysicsVolume.Gravity.Z)), __NFUN_186__(__NFUN_172__(NeededJump[Num].Z, Other.PhysicsVolume.default.Gravity.Z))))
	{
		return false;
	}
	Other.Controller.MoveTarget = self;
	Other.Controller.Destination = Location;
	Other.bNoJumpAdjust = true;
	Other.Velocity = NeededJump[Num];
	Other.Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
	Other.__NFUN_3970__(2);
	Other.Controller.SetFall();
	Other.DestinationOffset = CollisionRadius;
	return false;
	return;
}
