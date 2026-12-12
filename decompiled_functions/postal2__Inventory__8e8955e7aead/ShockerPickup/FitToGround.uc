Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ShockerPickup.FitToGround'
function FitToGround()
{
	local @NULL HitActor;

	checkpos = Location;
	__NFUN_185__(checkpos.Z, float(2048));
	HitActor = __NFUN_277__(HitLocation, HitNormal, checkpos, Location, false);
	// End:0xE9
	if(__NFUN_119__(HitActor, none))
	{
		__NFUN_223__(HitLocation, __NFUN_213__(CollisionHeight, HitNormal));
		__NFUN_267__(HitLocation);
		userot = Rotator(HitNormal);
		__NFUN_162__(userot.Pitch, 16383);
		userot.Pitch = __NFUN_156__(userot.Pitch, 65535);
		// End:0xE1
		if(__NFUN_129__(Level.bStartup))
		{
			userot.Yaw = Rotation.Yaw;
			userot.Yaw = __NFUN_156__(userot.Yaw, 65535);
		}
		__NFUN_299__(userot);
	}
	return;
}
