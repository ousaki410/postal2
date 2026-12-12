Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FireStarterFeeder.Tick'
function Tick()
{
	local float DeltaTime;

	// End:0x87
	if(__NFUN_119__(GasSource, none))
	{
		fposf = FluidPosFeeder(GasSource);
		v1 = __NFUN_216__(fposf.ArcPos[fposf.LastArcIndex], Location);
		Velocity = __NFUN_213__(float(900), __NFUN_226__(v1));
		// End:0x87
		if(__NFUN_176__(__NFUN_225__(v1), CollisionRadius))
		{
			fposf.Exploding(Location);
			StopStarter(true);
		}
	}
	super.Tick(DeltaTime);
	return;
}
