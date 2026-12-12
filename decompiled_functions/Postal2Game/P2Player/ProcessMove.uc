Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PlayerWalking.ProcessMove'
function ProcessMove()
{
	local float DeltaTime;

	OldAccel = Pawn.Acceleration;
	Pawn.Acceleration = NewAccel;
	// End:0x46
	if(bPressedJump)
	{
		Pawn.DoJump(bUpdating);
	}
	Pawn.ViewPitch = byte(__NFUN_251__(__NFUN_145__(Rotation.Pitch, 256), 0, 255));
	OldCrouch = Pawn.bWantsToCrouch;
	// End:0xCB
	if(bCrouchToggle)
	{
		// End:0xBB
		if(__NFUN_155__(int(bDuck), int(bDuckOld)))
		{
			bShouldDuck = __NFUN_131__(OldCrouch, __NFUN_154__(int(bDuck), 1));			
		}
		else
		{
			bShouldDuck = OldCrouch;
		}		
	}
	else
	{
		bShouldDuck = __NFUN_154__(int(bDuck), 1);
	}
	// End:0xFA
	if(__NFUN_129__(bShouldDuck))
	{
		Pawn.ShouldCrouch(false);		
	}
	else
	{
		// End:0x11C
		if(Pawn.bCanCrouch)
		{
			Pawn.ShouldCrouch(true);
		}
	}
	bDuckOld = bDuck;
	return;
}
