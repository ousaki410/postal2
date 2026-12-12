Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherSeekingProjectile.DoThinking'
simulated function DoThinking()
{
	bNeedsToThink = false;
	// End:0x21
	if(__NFUN_114__(SeekingTarget, none))
	{
		DetermineTarget(Location);		
	}
	else
	{
		Velocity = __NFUN_213__(VelDampenThink, Velocity);
		// End:0x58
		if(__NFUN_176__(__NFUN_225__(Velocity), MinSpeedForBounce))
		{
			Velocity = __NFUN_213__(MinSpeedForBounce, __NFUN_226__(Velocity));
		}
		SeekingAccelerationMag = __NFUN_171__(__NFUN_171__(0.3000000, __NFUN_195__()), default.SeekingAccelerationMag);
		ReadjustSpeed = __NFUN_171__(2.3000000, default.ReadjustSpeed);
		SeekingDot = __NFUN_175__(__NFUN_171__(__NFUN_195__(), 0.0500000), 0.9900000);
	}
	return;
}
