Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.GetMovePointOrHugWalls'
function GetMovePointOrHugWalls()
{
	local @NULL DestPoint;

	HitActor = __NFUN_277__(HitLocation, HitNormal, DestPoint, startpoint, bCheckActors);
	// End:0x1F3
	if(__NFUN_119__(HitActor, none))
	{
		bClearActor = true;
		MovePointFromWall(HitLocation, HitNormal, Pawn);
		maindist = __NFUN_225__(__NFUN_216__(HitLocation, startpoint));
		__NFUN_185__(CheckDist, maindist);
		// End:0x1E8
		if(__NFUN_177__(CheckDist, __NFUN_174__(float(70), Pawn.CollisionRadius)))
		{
			startdir.X = HitNormal.X;
			startdir.Y = HitNormal.Y;
			startdir.Z = 0.0000000;
			startdir = __NFUN_226__(startdir);
			Dir.X = startdir.Y;
			Dir.Y = __NFUN_169__(startdir.X);
			rightpoint = __NFUN_215__(HitLocation, __NFUN_213__(CheckDist, Dir));
			CheckMoveDest(rightpoint, HitLocation, rightdist, true);
			Dir.X = __NFUN_169__(startdir.Y);
			Dir.Y = startdir.X;
			leftpoint = __NFUN_215__(HitLocation, __NFUN_213__(CheckDist, Dir));
			CheckMoveDest(leftpoint, HitLocation, leftdist, true);
			// End:0x1A3
			if(__NFUN_177__(rightdist, leftdist))
			{
				DestPoint = rightpoint;				
			}
			else
			{
				// End:0x1C0
				if(__NFUN_176__(rightdist, leftdist))
				{
					DestPoint = leftpoint;					
				}
				else
				{
					// End:0x1DA
					if(__NFUN_178__(__NFUN_195__(), 0.5000000))
					{
						DestPoint = leftpoint;						
					}
					else
					{
						DestPoint = rightpoint;
					}
				}
			}			
		}
		else
		{
			DestPoint = HitLocation;
		}
	}
	RaisePointFromGround(DestPoint, Pawn);
	return bClearActor;
	return;
}
