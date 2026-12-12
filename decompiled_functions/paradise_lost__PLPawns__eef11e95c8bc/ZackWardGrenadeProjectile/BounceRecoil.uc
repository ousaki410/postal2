Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ZackWardGrenadeProjectile.BounceRecoil'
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
	// End:0x9A
	if(bFirstBounce)
	{
		Velocity = __NFUN_213__(FirstBounceVelDampen, __NFUN_216__(Velocity, __NFUN_212__(__NFUN_213__(float(2), HitNormal), __NFUN_219__(Velocity, HitNormal))));
		bFirstBounce = false;		
	}
	else
	{
		Velocity = __NFUN_213__(VelDampen, __NFUN_216__(Velocity, __NFUN_212__(__NFUN_213__(float(2), HitNormal), __NFUN_219__(Velocity, HitNormal))));
	}
	StartSpinMag = __NFUN_171__(RotDampen, StartSpinMag);
	RandSpin(StartSpinMag);
	return;
}
