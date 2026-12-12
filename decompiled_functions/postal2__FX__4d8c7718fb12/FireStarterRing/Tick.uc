Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireStarterRing.Tick'
simulated function Tick()
{
	local float DeltaTime;

	// End:0x5A
	if(__NFUN_151__(Emitters.Length, 0))
	{
		__NFUN_184__(Emitters[0].SphereRadiusRange.Max, __NFUN_171__(RadVel, DeltaTime));
		Emitters[0].SphereRadiusRange.Min = Emitters[0].SphereRadiusRange.Max;
	}
	// End:0x7C
	if(__NFUN_130__(__NFUN_176__(LifeSpan, float(3)), __NFUN_242__(bKillMeNow, false)))
	{
		StopStarter();
	}
	super(Actor).Tick(DeltaTime);
	return;
}
