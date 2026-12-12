Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponPickup.FitToGround'
function FitToGround()
{
	local @NULL HitActor;

	checkpos = Location;
	__NFUN_185__(checkpos.Z, float(2048));
	HitActor = __NFUN_277__(HitLocation, HitNormal, checkpos, Location, false);
	// End:0x168
	if(__NFUN_119__(HitActor, none))
	{
		__NFUN_223__(HitLocation, __NFUN_213__(CollisionHeight, HitNormal));
		__NFUN_267__(HitLocation);
		__NFUN_231__(__NFUN_112__("now using ", string(Location)));
		userot = Rotator(HitNormal);
		userot.Pitch = __NFUN_147__(16383, userot.Pitch);
		userot.Pitch = __NFUN_156__(userot.Pitch, 65535);
		__NFUN_161__(userot.Roll, 16383);
		userot.Roll = __NFUN_156__(userot.Roll, 65535);
		// End:0x133
		if(__NFUN_129__(Level.bStartup))
		{
			userot.Yaw = Rotation.Yaw;
			userot.Yaw = __NFUN_156__(userot.Yaw, 65535);			
		}
		else
		{
			__NFUN_161__(userot.Yaw, 32768);
			userot.Yaw = __NFUN_156__(userot.Yaw, 65535);
		}
		__NFUN_299__(userot);
	}
	return;
}
