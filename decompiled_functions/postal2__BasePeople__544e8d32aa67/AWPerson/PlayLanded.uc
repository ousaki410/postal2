Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWPerson.PlayLanded'
simulated function PlayLanded()
{
	local float impactVel;

	// End:0x0D
	if(__NFUN_129__(bMPAnims))
	{
		return;
	}
	AnimBlendToAlpha(1, 1.0000000, 0.1000000);
	// End:0x69
	if(__NFUN_132__(__NFUN_181__(Acceleration.X, float(0)), __NFUN_181__(Acceleration.Y, float(0))))
	{
		// End:0x5B
		if(bIsWalking)
		{
			__NFUN_259__('s_walkjumplandMP',,, 1);			
		}
		else
		{
			__NFUN_259__('s_runjumplandMP',,, 1);
		}		
	}
	else
	{
		__NFUN_259__('s_jumplandMP',,, 1);
	}
	return;
}
