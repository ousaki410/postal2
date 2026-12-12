Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireStarterFollow.Tick'
function Tick()
{
	local float DeltaTime;

	// End:0x5C
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(FireSource, none), __NFUN_129__(FireSource.bDeleteMe)), __NFUN_151__(FireSource.Emitters.Length, 0)))
	{
		SuperSpriteEmitter(FireSource.Emitters[0]).LineEnd = Location;
	}
	// End:0x7F
	if(__NFUN_130__(__NFUN_176__(LifeSpan, float(3)), __NFUN_242__(AutoDestroy, false)))
	{
		StopStarter(true);
	}
	super(Actor).Tick(DeltaTime);
	return;
}
