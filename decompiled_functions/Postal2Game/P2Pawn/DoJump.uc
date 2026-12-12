Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.DoJump'
function DoJump()
{
	local bool bUpdating;

	// End:0x181
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(bIsDeathCrawling), __NFUN_129__(bIsKnockedOut)), __NFUN_129__(bWantsToDeathCrawl)), __NFUN_132__(__NFUN_132__(__NFUN_154__(int(Physics), int(1)), __NFUN_154__(int(Physics), int(11))), __NFUN_154__(int(Physics), int(9)))))
	{
		// End:0xEB
		if(__NFUN_154__(int(Role), int(ROLE_Authority)))
		{
			// End:0xC1
			if(__NFUN_130__(__NFUN_119__(Level.Game, none), __NFUN_177__(Level.Game.GameDifficulty, float(0))))
			{
				__NFUN_512__(__NFUN_171__(0.1000000, Level.Game.GameDifficulty));
			}
			// End:0xEB
			if(__NFUN_130__(bCountJumps, __NFUN_119__(Inventory, none)))
			{
				Inventory.OwnerEvent('Jumped');
			}
		}
		// End:0x110
		if(__NFUN_154__(int(Physics), int(9)))
		{
			Velocity = __NFUN_213__(JumpZ, Floor);			
		}
		else
		{
			// End:0x12C
			if(bIsWalking)
			{
				Velocity.Z = default.JumpZ;				
			}
			else
			{
				Velocity.Z = JumpZ;
			}
		}
		// End:0x17C
		if(__NFUN_130__(__NFUN_119__(Base, none), __NFUN_129__(Base.bWorldGeometry)))
		{
			__NFUN_184__(Velocity.Z, Base.Velocity.Z);
		}
		__NFUN_3970__(2);
	}
	return;
}
