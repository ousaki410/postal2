Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EMath.CanHitTarget'
static function CanHitTarget()
{
	local @NULL projStart;

	LatStart = projStart;
	LatStart.Z = 0.0000000;
	LatEnd = ProjEnd;
	LatEnd.Z = 0.0000000;
	G = __NFUN_186__(Gravity);
	dx = __NFUN_225__(__NFUN_216__(LatEnd, LatStart));
	dy = __NFUN_175__(ProjEnd.Z, projStart.Z);
	return __NFUN_179__(__NFUN_175__(__NFUN_194__(__NFUN_194__(projSpeed)), __NFUN_171__(G, __NFUN_174__(__NFUN_171__(G, __NFUN_194__(dx)), __NFUN_171__(__NFUN_171__(float(2), dy), __NFUN_194__(projSpeed))))), float(0));
	return;
}
