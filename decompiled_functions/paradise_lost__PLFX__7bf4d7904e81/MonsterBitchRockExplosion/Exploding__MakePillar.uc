Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.MonsterBitchRockExplosion.Exploding.MakePillar'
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
