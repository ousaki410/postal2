Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.PlayerWalking.ProcessMove'
function ProcessMove()
{
	local float DeltaTime;

	// End:0x0D
	if(__NFUN_114__(Pawn, none))
	{
		return;
	}
	OldAccel = Pawn.Acceleration;
	Pawn.Acceleration = NewAccel;
	// End:0x53
	if(bPressedJump)
	{
		Pawn.DoJump(bUpdating);
	}
	Pawn.ViewPitch = byte(__NFUN_251__(__NFUN_145__(Rotation.Pitch, 256), 0, 255));
	// End:0xEB
	if(__NFUN_155__(int(Pawn.Physics), int(2)))
	{
		OldCrouch = Pawn.bWantsToCrouch;
		// End:0xC9
		if(__NFUN_154__(int(bDuck), 0))
		{
			Pawn.ShouldCrouch(false);			
		}
		else
		{
			// End:0xEB
			if(Pawn.bCanCrouch)
			{
				Pawn.ShouldCrouch(true);
			}
		}
	}
	return;
}
