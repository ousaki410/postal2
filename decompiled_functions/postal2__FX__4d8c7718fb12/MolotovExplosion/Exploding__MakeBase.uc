Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.MolotovExplosion.Exploding.MakeBase'
function MakeBase()
{
	local @NULL mb;

	// End:0x34
	if(__NFUN_119__(breakclass, none))
	{
		mb = __NFUN_278__(breakclass,,, Location);
		mb.FitToNormal(UseNormal);
	}
	// End:0xA7
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_177__(UseNormal.Z, 0.8000000), __NFUN_119__(ImpactActor, none)), ImpactActor.bStatic), __NFUN_119__(puddclass, none)))
	{
		Loc = __NFUN_215__(__NFUN_213__(float(2), UseNormal), Location);
		fr = __NFUN_278__(Class'FX.DynamicFireStarterRing', Owner,, Loc);
	}
	return;
}
