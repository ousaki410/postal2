Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FirePillar.CheckCeiling'
function CheckCeiling()
{
	local @NULL UseNormal;

	endp = Location;
	__NFUN_184__(endp.Z, __NFUN_174__(BallHeight, float(100)));
	HitActor = __NFUN_277__(HitLocation, HitNormal, endp, Location, true);
	// End:0xDA
	if(__NFUN_119__(HitActor, none))
	{
		BallHeight = __NFUN_175__(__NFUN_175__(HitLocation.Z, Location.Z), float(100));
		// End:0x86
		if(__NFUN_176__(BallHeight, float(100)))
		{
			BallHeight = 100.0000000;
		}
		Rat = __NFUN_172__(BallHeight, default.BallHeight);
		__NFUN_182__(Emitters[0].StartVelocityRange.Z.Max, Rat);
		__NFUN_182__(Emitters[0].StartVelocityRange.Z.Min, Rat);
	}
	return;
}
