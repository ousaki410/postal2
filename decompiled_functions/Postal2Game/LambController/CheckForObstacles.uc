Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.CheckForObstacles'
function CheckForObstacles()
{
	local float damageScale;

	// End:0x1B
	if(__NFUN_119__(FPSPawn(Pawn).MyBodyFire, none))
	{
		return;
	}
	// End:0x3D
	if(__NFUN_119__(MoveTarget, none))
	{
		EndLoc = MoveTarget.Location;		
	}
	else
	{
		EndLoc = MovePoint;
	}
	// End:0xB5
	foreach __NFUN_309__(Class'Engine.Actor', HitActor, HitLocation, HitNormal, EndLoc, Pawn.Location)
	{
		// End:0xB4
		if(__NFUN_130__(__NFUN_119__(HitActor, self), __NFUN_119__(HitActor, MoveTarget)))
		{
			// End:0xB4
			if(__NFUN_119__(FireEmitter(HitActor), none))
			{
				HandleFireInWay(FireEmitter(HitActor));				
				return;
			}
		}		
	}	
	return;
}
