Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.JumpPad.PostTouch'
event PostTouch()
{
	local @NULL Other;

	P = Pawn(Other);
	// End:0x1D
	if(__NFUN_114__(P, none))
	{
		return;
	}
	// End:0xAA
	if(__NFUN_119__(AIController(P.Controller), none))
	{
		P.Controller.MoveTarget = JumpTarget;
		P.Controller.Focus = JumpTarget;
		P.Controller.MoveTimer = 2.0000000;
		P.DestinationOffset = JumpTarget.CollisionRadius;
	}
	// End:0xD1
	if(__NFUN_154__(int(P.Physics), int(1)))
	{
		P.__NFUN_3970__(2);
	}
	P.Velocity = __NFUN_215__(JumpVelocity, JumpModifier);
	P.Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
	return;
}
