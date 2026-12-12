Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShyToSafeDistance.TryThisDirection'
function TryThisDirection()
{
	local @NULL HitLocation;

	checkpoint = __NFUN_215__(MyPawn.Location, __NFUN_213__(CurrentDist, InterestVect));
	HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, MyPawn.Location, true);
	// End:0x74
	if(__NFUN_119__(HitActor, none))
	{
		checkpoint = HitLocation;
		MovePointFromWall(checkpoint, HitNormal, MyPawn);
	}
	SetEndPoint(checkpoint, 70.0000000);
	HeadToNextTarget();
	return;
}
