Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.CatnipPickup.ConvertToUsed'
function ConvertToUsed()
{
	local @NULL niplid;

	// End:0x17C
	if(__NFUN_119__(StaticMesh, NipBottomMesh))
	{
		niplid = __NFUN_278__(Class'Inventory.BouncyProjectile',,, Location, Rotation);
		niplid.SetStaticMesh(NipLidMesh);
		niplid.SetDrawType(8);
		niplid.Velocity = __NFUN_212__(__NFUN_252__(), niplid.speed);
		// End:0xB3
		if(__NFUN_176__(niplid.Velocity.Z, float(0)))
		{
			niplid.Velocity.Z = __NFUN_169__(niplid.Velocity.Z);
		}
		__NFUN_184__(niplid.Velocity.Z, niplid.TossZ);
		niplid.RotationRate.Pitch = __NFUN_167__(niplid.RotationRate.Yaw);
		niplid.RotationRate.Roll = __NFUN_167__(niplid.RotationRate.Yaw);
		SetStaticMesh(NipBottomMesh);
		SetDrawType(8);
		bPersistent = false;
		__NFUN_262__(false, false, false);
		CatnipPuff = __NFUN_278__(Class'FX.CatnipPuff',,, Location);
		// End:0x17C
		if(__NFUN_119__(DesireMarker, none))
		{
			DesireMarker.__NFUN_279__();
			DesireMarker = none;
		}
	}
	return;
}
