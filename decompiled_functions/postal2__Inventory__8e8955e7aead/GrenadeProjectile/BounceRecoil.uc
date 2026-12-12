Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.GrenadeProjectile.BounceRecoil'
simulated function BounceRecoil()
{
	local @NULL HitNormal;

	// End:0x15
	if(__NFUN_155__(int(Physics), int(6)))
	{
		__NFUN_3970__(6);
	}
	addvec = __NFUN_212__(__NFUN_252__(), 0.0500000);
	// End:0x4D
	if(__NFUN_176__(addvec.Z, float(0)))
	{
		addvec.Z = __NFUN_169__(addvec.Z);
	}
	__NFUN_223__(HitNormal, addvec);
	super.BounceRecoil(HitNormal);
	return;
}
