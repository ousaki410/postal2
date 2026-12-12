Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.FlameProjectile.Tick'
simulated event Tick()
{
	local float Delta;

	// End:0x18
	if(__NFUN_114__(ArrowFire, none))
	{
		ArrowFire = none;
		__NFUN_279__();		
	}
	else
	{
		__NFUN_184__(ArrowFire.Emitters[0].SizeScale[1].RelativeSize, __NFUN_171__(FireEffectSizeMod, Delta));
	}
	return;
}
