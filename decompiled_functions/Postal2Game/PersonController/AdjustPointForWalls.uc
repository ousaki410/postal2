Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.AdjustPointForWalls'
function AdjustPointForWalls()
{
	local @NULL endpoint;

	HitActor = __NFUN_277__(HitLocation, HitNormal, endpoint, startpoint, true);
	// End:0x69
	if(__NFUN_119__(HitActor, none))
	{
		// End:0x49
		if(__NFUN_119__(P2Pawn(HitActor), none))
		{
			CheckObservePawnLooks(P2Pawn(HitActor));
		}
		MovePointFromWall(HitLocation, HitNormal, MyPawn);
		endpoint = HitLocation;
	}
	RaisePointFromGround(endpoint, MyPawn);
	return;
}
