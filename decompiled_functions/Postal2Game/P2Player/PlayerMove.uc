Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PlayerSuicideByGrenade.PlayerMove'
function PlayerMove()
{
	local float DeltaTime;

	// End:0x1C
	if(bPressedJump)
	{
		Fire(0.0000000);
		bPressedJump = false;
	}
	__NFUN_229__(Rotation, X, Y, Z);
	ViewRotation = Rotation;
	__NFUN_161__(ViewRotation.Yaw, int(__NFUN_171__(__NFUN_171__(32.0000000, DeltaTime), aTurn)));
	__NFUN_161__(ViewRotation.Pitch, int(__NFUN_171__(__NFUN_171__(32.0000000, DeltaTime), aLookUp)));
	ViewRotation.Pitch = __NFUN_156__(ViewRotation.Pitch, 65535);
	// End:0xF5
	if(__NFUN_130__(__NFUN_151__(ViewRotation.Pitch, 18000), __NFUN_150__(ViewRotation.Pitch, 49152)))
	{
		// End:0xE5
		if(__NFUN_177__(aLookUp, float(0)))
		{
			ViewRotation.Pitch = 18000;			
		}
		else
		{
			ViewRotation.Pitch = 49152;
		}
	}
	__NFUN_299__(ViewRotation);
	// End:0x134
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		ReplicateMove(DeltaTime, vect(0.0000000, 0.0000000, 0.0000000), 0, rot(0, 0, 0));
	}
	ViewShake(DeltaTime);
	ViewFlash(DeltaTime);
	return;
}
