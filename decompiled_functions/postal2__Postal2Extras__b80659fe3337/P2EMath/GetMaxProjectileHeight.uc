Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EMath.GetMaxProjectileHeight'
static function GetMaxProjectileHeight()
{
	local int Pitch;

	// End:0x11
	if(__NFUN_152__(Pitch, 0))
	{
		return 0.0000000;
	}
	Rad = __NFUN_171__(__NFUN_172__(float(Pitch), 16384.0000000), 1.5707964);
	vi = __NFUN_171__(__NFUN_187__(Rad), projSpeed);
	G = __NFUN_186__(Gravity);
	t = __NFUN_172__(vi, G);
	return __NFUN_174__(__NFUN_171__(vi, t), __NFUN_171__(__NFUN_171__(0.5000000, __NFUN_169__(G)), t));
	return;
}
