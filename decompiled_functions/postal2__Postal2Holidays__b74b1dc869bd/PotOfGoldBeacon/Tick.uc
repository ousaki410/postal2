Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.PotOfGoldBeacon.Tick'
event Tick()
{
	local float DeltaTime;

	super.Tick(DeltaTime);
	// End:0x99
	if(__NFUN_119__(Player, none))
	{
		RainbowRotation = Rotator(__NFUN_216__(Player.Location, Location));
		RainbowRotation.Pitch = 0;
		__NFUN_161__(RainbowRotation.Yaw, RainbowRotationOffset);
		DistToPlayer = __NFUN_225__(__NFUN_216__(Player.Location, Location));
		RainbowScale = __NFUN_172__(__NFUN_245__(RainbowGrowRadius, DistToPlayer), RainbowGrowRatio);
		__NFUN_299__(RainbowRotation);
		SetDrawScale(RainbowScale);
	}
	// End:0x10B
	if(bInitializeRainbow)
	{
		RainbowScale3D = default.DrawScale3D;
		RainbowInitElapsedTime = __NFUN_244__(__NFUN_174__(RainbowInitElapsedTime, DeltaTime), RainbowInitTime);
		RainbowScale3D.Z = __NFUN_171__(default.DrawScale3D.Z, __NFUN_172__(RainbowInitElapsedTime, RainbowInitTime));
		SetDrawScale3D(RainbowScale3D);
		// End:0x10B
		if(__NFUN_180__(RainbowInitElapsedTime, RainbowInitTime))
		{
			bInitializeRainbow = false;
		}
	}
	return;
}
