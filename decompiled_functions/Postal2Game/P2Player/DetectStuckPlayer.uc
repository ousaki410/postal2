Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.DetectStuckPlayer'
function DetectStuckPlayer()
{
	local float DeltaTime;

	// End:0xF9
	if(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(Pawn.Physics), int(2)), __NFUN_129__(Pawn.bIsCrouched)), __NFUN_129__(bCheatFlying)))
	{
		// End:0xEE
		if(__NFUN_180__(Pawn.Velocity.Z, float(0)))
		{
			__NFUN_184__(StuckTime, DeltaTime);
			// End:0xCF
			if(__NFUN_130__(__NFUN_176__(__NFUN_175__(StuckTime, DeltaTime), 0.3000000), __NFUN_179__(StuckTime, 0.3000000)))
			{
				Pawn.ClientMessage(StuckText1);
				__NFUN_232__(__NFUN_112__(__NFUN_112__(string(self), " Player appears stuck "), string(Pawn.Location)));
			}
			// End:0xEB
			if(__NFUN_177__(StuckTime, 2.0000000))
			{
				StuckTime = 0.0000000;
				return true;
			}			
		}
		else
		{
			StuckTime = 0.0000000;
		}
	}
	return false;
	return;
}
