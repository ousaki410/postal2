Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.PlayerSwimming.NotifyPhysicsVolumeChange'
function NotifyPhysicsVolumeChange()
{
	local @NULL NewVolume;

	// End:0x168
	if(__NFUN_129__(NewVolume.bWaterVolume))
	{
		Pawn.__NFUN_3970__(2);
		// End:0x9F
		if(__NFUN_130__(Pawn.bUpAndOut, Pawn.CheckWaterJump(HitNormal)))
		{
			Pawn.Velocity.Z = __NFUN_174__(__NFUN_245__(Pawn.JumpZ, 420.0000000), __NFUN_171__(float(2), Pawn.CollisionRadius));
			__NFUN_113__(Pawn.LandMovementState);			
		}
		else
		{
			// End:0xE4
			if(__NFUN_132__(__NFUN_177__(Pawn.Velocity.Z, float(160)), __NFUN_129__(Pawn.TouchingWaterVolume())))
			{
				__NFUN_113__(Pawn.LandMovementState);				
			}
			else
			{
				checkpoint = Pawn.Location;
				__NFUN_185__(checkpoint.Z, __NFUN_174__(Pawn.CollisionHeight, 6.0000000));
				HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, Pawn.Location, false);
				// End:0x15E
				if(__NFUN_119__(HitActor, none))
				{
					__NFUN_113__(Pawn.LandMovementState);					
				}
				else
				{
					__NFUN_113__('PlayerStartSwimming');
				}
			}
		}		
	}
	else
	{
		__NFUN_118__('Timer');
		Pawn.__NFUN_3970__(3);
	}
	return false;
	return;
}
