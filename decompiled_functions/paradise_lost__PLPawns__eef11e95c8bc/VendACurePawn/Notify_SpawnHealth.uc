Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.VendACurePawn.Notify_SpawnHealth'
function Notify_SpawnHealth()
{
	local int i;

	i = __NFUN_167__(VendACurePickups.Length);
	// End:0xEA
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(VendACurePickups[i], none), __NFUN_255__(VendACurePickupBone, 'None')), __NFUN_255__(VendACurePickupBone, 'None')))
	{
		HealthPickup = __NFUN_278__(VendACurePickups[i],,, GetBoneCoords(VendACurePickupBone).Origin);
		HealthPickup.__NFUN_3970__(2);
		TossVel = __NFUN_212__(Vector(GetViewRotation()), float(800));
		HealthPickup.Velocity = TossVel;
		userot = Rotation;
		userot.Yaw = int(__NFUN_171__(__NFUN_195__(), float(65535)));
		__NFUN_229__(userot, X, Y, Z);
		HealthPickup.__NFUN_299__(userot);
	}
	return;
}
