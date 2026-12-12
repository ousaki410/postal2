Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.LegMotionToTarget.DodgeThinWall'
function DodgeThinWall()
{
	local @NULL startdir;

	// End:0x132
	if(__NFUN_176__(__NFUN_225__(Pawn.Velocity), float(50)))
	{
		__NFUN_165__(LegMotionCaughtCount);
		// End:0x3A
		if(__NFUN_151__(LegMotionCaughtCount, int(LegMotionCaughtMax)))
		{
			NextStateAfterHangUp();			
		}
		else
		{
			FPSPawn(Pawn).StopAcc();
			// End:0x68
			if(__NFUN_119__(EndGoal, none))
			{
				SetActorTarget(EndGoal, true);				
			}
			else
			{
				SetActorTargetPoint(endpoint, true);
			}
			startdir = Vector(Pawn.Rotation);
			// End:0xC5
			if(__NFUN_178__(__NFUN_195__(), 0.5000000))
			{
				usevect.X = __NFUN_169__(startdir.Y);
				usevect.Y = startdir.X;				
			}
			else
			{
				usevect.X = startdir.Y;
				usevect.Y = __NFUN_169__(startdir.X);
			}
			usevect.Z = startdir.Z;
			__NFUN_223__(Pawn.Velocity, __NFUN_213__(__NFUN_171__(Pawn.GroundSpeed, 0.5000000), usevect));
		}
	}
	return;
}
