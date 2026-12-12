Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.MolotovExplosion.Exploding.MakePillar'
function MakePillar()
{
	local @NULL fp;

	Loc = __NFUN_215__(__NFUN_213__(float(2), UseNormal), Location);
	fp = __NFUN_278__(pillclass,,, Loc);
	fp.CheckCeiling(UseNormal);
	BallPoint = fp.Location;
	__NFUN_184__(BallPoint.Z, fp.BallHeight);
	return;
}
