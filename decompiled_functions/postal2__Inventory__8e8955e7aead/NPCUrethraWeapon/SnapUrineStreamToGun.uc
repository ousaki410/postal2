Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.NPCUrethraWeapon.SnapUrineStreamToGun'
function SnapUrineStreamToGun()
{
	local bool bInitArc;

	// End:0x1B2
	if(__NFUN_130__(__NFUN_119__(UrineStream, none), __NFUN_119__(Instigator, none)))
	{
		__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
		StartPos = __NFUN_215__(Instigator.Location, Instigator.EyePosition());
		// End:0x7F
		if(__NFUN_176__(Z.Z, 0.1000000))
		{
			checkz = 0.1000000;			
		}
		else
		{
			checkz = Z.Z;
		}
		Z.X = __NFUN_171__(Z.X, checkz);
		Z.Y = __NFUN_171__(Z.Y, checkz);
		userot = Instigator.GetViewRotation();
		StartPos = __NFUN_215__(StartPos, __NFUN_213__(FireOffset.Z, Z));
		StartPos = __NFUN_215__(StartPos, __NFUN_212__(Vector(Instigator.GetViewRotation()), float(30)));
		UrineStream.__NFUN_267__(StartPos);
		UrineStream.__NFUN_299__(userot);
		// End:0x187
		if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
		{
			UrineStream.SetDir(Instigator.Location, Vector(userot),, bInitArc);			
		}
		else
		{
			UrineStream.ServerSetDir(Instigator.Location, Vector(userot),, bInitArc);
		}
	}
	return;
}
