Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.MonsterBitchRockExplosion.Exploding.MakeBase'
function MakeBase()
{
	local @NULL Loc;

	// End:0x52
	if(__NFUN_130__(__NFUN_177__(UseNormal.Z, 0.8000000), __NFUN_119__(puddclass, none)))
	{
		Loc = __NFUN_215__(__NFUN_213__(float(2), UseNormal), Location);
		fr = __NFUN_278__(Class'FX.DynamicFireStarterRing', Owner,, Loc);
	}
	return;
}
