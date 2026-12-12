Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.NotifyPhysicsVolumeChange'
function NotifyPhysicsVolumeChange()
{
	local @NULL NewVolume;

	// End:0x5E
	if(NewVolume.bWaterVolume)
	{
		// End:0x34
		if(__NFUN_129__(Pawn.bCanSwim))
		{
			MoveTimer = -1.0000000;			
		}
		else
		{
			// End:0x5B
			if(__NFUN_155__(int(Pawn.Physics), int(3)))
			{
				Pawn.__NFUN_3970__(3);
			}
		}		
	}
	else
	{
		// End:0x141
		if(__NFUN_154__(int(Pawn.Physics), int(3)))
		{
			// End:0x9A
			if(Pawn.bCanFly)
			{
				Pawn.__NFUN_3970__(4);				
			}
			else
			{
				Pawn.__NFUN_3970__(2);
				// End:0x141
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(Pawn.bCanWalk, __NFUN_177__(__NFUN_174__(__NFUN_186__(Pawn.Acceleration.X), __NFUN_186__(Pawn.Acceleration.Y)), float(0))), __NFUN_179__(Destination.Z, Pawn.Location.Z)), Pawn.CheckWaterJump(jumpDir)))
				{
					Pawn.JumpOutOfWater(jumpDir);
				}
			}
		}
	}
	return false;
	return;
}
