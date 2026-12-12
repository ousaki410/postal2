Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.BloodBodyFeeder.Tick'
function Tick()
{
	local float DeltaTime;

	// End:0x46
	if(__NFUN_130__(__NFUN_129__(bInfiniteQuantity), __NFUN_177__(Quantity, float(0))))
	{
		__NFUN_185__(Quantity, __NFUN_171__(QuantityPerHit, DeltaTime));
		// End:0x46
		if(__NFUN_176__(Quantity, float(0)))
		{
			ToggleFlow(0.0000000, false);
		}
	}
	StartPos = Location;
	EndPos = Location;
	__NFUN_184__(StartPos.Z, float(200));
	__NFUN_185__(EndPos.Z, float(200));
	Vel.Z = float(__NFUN_143__(100));
	// End:0xB8
	if(__NFUN_129__(FeederTrace(StartPos, EndPos, Vel, DeltaTime, 0)))
	{
		LastHitPos = EndPos;
	}
	return;
}
