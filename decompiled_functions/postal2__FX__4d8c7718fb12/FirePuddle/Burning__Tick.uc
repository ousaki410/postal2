Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FirePuddle.Burning.Tick'
function Tick()
{
	local float DeltaTime;

	super(FireEmitter).Tick(DeltaTime);
	__NFUN_185__(BurstTimer, DeltaTime);
	// End:0xD2
	if(__NFUN_176__(BurstTimer, float(0)))
	{
		BurstTimer = float(__NFUN_167__(6));
		UseLoc = Location;
		tworad = __NFUN_171__(2.0000000, Emitters[0].SphereRadiusRange.Max);
		onerad = Emitters[0].SphereRadiusRange.Max;
		__NFUN_184__(UseLoc.X, __NFUN_175__(float(__NFUN_167__(int(tworad))), onerad));
		__NFUN_184__(UseLoc.Y, __NFUN_175__(float(__NFUN_167__(int(tworad))), onerad));
		// End:0xD2
		if(__NFUN_119__(BurstClass, none))
		{
			__NFUN_278__(BurstClass, Instigator,, UseLoc);
		}
	}
	return;
}
