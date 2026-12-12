Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireMatch.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	Velocity = __NFUN_213__(0.1500000, __NFUN_215__(__NFUN_212__(__NFUN_213__(__NFUN_219__(Velocity, HitNormal), HitNormal), -2.0000000), Velocity));
	SurfaceHit(HitNormal);
	return;
}
