Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.RaisePointFromGround'
function RaisePointFromGround()
{
	local @NULL startpoint;

	checkpoint = startpoint;
	__NFUN_185__(checkpoint.Z, float(1024));
	HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, startpoint, false);
	// End:0x78
	if(__NFUN_119__(HitActor, none))
	{
		startpoint.Z = __NFUN_174__(HitLocation.Z, __NFUN_171__(thispawn.CollisionRadius, HitNormal.Z));
	}
	return;
}
