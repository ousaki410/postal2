Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.StaticMeshActor.Bump'
function Bump()
{
	local @NULL Other;

	// End:0x9E
	if(__NFUN_119__(MyDamageType, none))
	{
		// End:0x62
		if(__NFUN_177__(ThrowStrength, float(0)))
		{
			awayvec = __NFUN_216__(Other.Location, Location);
			throwvec = awayvec;
			throwvec = __NFUN_213__(ThrowStrength, __NFUN_226__(throwvec));
			throwvec.Z = 5000.0000000;
		}
		Other.TakeDamage(int(DamagePerHit), none, __NFUN_214__(__NFUN_215__(Other.Location, Location), float(2)), throwvec, MyDamageType);
	}
	return;
}
