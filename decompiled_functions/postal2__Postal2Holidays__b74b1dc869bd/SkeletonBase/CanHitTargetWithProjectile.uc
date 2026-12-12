Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonBase.CanHitTargetWithProjectile'
function CanHitTargetWithProjectile()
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
