Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.BulletSparkPack.MakeMoreEffects'
simulated function MakeMoreEffects()
{
	local @NULL thesparks;

	// End:0x49
	if(__NFUN_119__(mysparkclass, none))
	{
		thesparks = __NFUN_278__(mysparkclass, Owner,, Location, Rotation);
		thesparks.__NFUN_264__(RicHit[__NFUN_167__(2)],,,,, GetRandPitch());
	}
	return;
}
