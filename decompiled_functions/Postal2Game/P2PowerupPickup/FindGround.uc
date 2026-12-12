Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupPickup.FindGround'
function FindGround()
{
	local @NULL HitActor;

	checkpos = Location;
	__NFUN_185__(checkpos.Z, float(2048));
	HitActor = __NFUN_277__(HitLocation, HitNormal, checkpos, Location, false);
	// End:0x62
	if(__NFUN_119__(HitActor, none))
	{
		__NFUN_223__(HitLocation, __NFUN_213__(CollisionHeight, HitNormal));
		__NFUN_267__(HitLocation);
	}
	return;
}
