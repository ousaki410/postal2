Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.DoJump'
function DoJump()
{
	local bool bUpdating;

	// End:0x197
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bIsCrouched), __NFUN_129__(bWantsToCrouch)), __NFUN_132__(__NFUN_132__(__NFUN_154__(int(Physics), int(1)), __NFUN_154__(int(Physics), int(11))), __NFUN_154__(int(Physics), int(9)))))
	{
		// End:0xDE
		if(__NFUN_154__(int(Role), int(ROLE_Authority)))
		{
			// End:0xB4
			if(__NFUN_130__(__NFUN_119__(Level.Game, none), __NFUN_177__(Level.Game.GameDifficulty, float(0))))
			{
				__NFUN_512__(__NFUN_171__(0.1000000, Level.Game.GameDifficulty));
			}
			// End:0xDE
			if(__NFUN_130__(bCountJumps, __NFUN_119__(Inventory, none)))
			{
				Inventory.OwnerEvent('Jumped');
			}
		}
		// End:0x103
		if(__NFUN_154__(int(Physics), int(9)))
		{
			Velocity = __NFUN_213__(JumpZ, Floor);			
		}
		else
		{
			// End:0x126
			if(__NFUN_154__(int(Physics), int(11)))
			{
				Velocity.Z = 0.0000000;				
			}
			else
			{
				// End:0x142
				if(bIsWalking)
				{
					Velocity.Z = default.JumpZ;					
				}
				else
				{
					Velocity.Z = JumpZ;
				}
			}
		}
		// End:0x192
		if(__NFUN_130__(__NFUN_119__(Base, none), __NFUN_129__(Base.bWorldGeometry)))
		{
			__NFUN_184__(Velocity.Z, Base.Velocity.Z);
		}
		__NFUN_3970__(2);
	}
	return;
}
