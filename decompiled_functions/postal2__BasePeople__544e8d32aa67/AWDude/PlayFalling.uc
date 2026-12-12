Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWDude.PlayFalling'
simulated event PlayFalling()
{
	// End:0x0D
	if(__NFUN_281__('Dying'))
	{
		return;
	}
	AnimBlendToAlpha(1, 1.0000000, 0.1000000);
	// End:0x6F
	if(__NFUN_132__(__NFUN_177__(__NFUN_186__(Velocity.X), float(100)), __NFUN_177__(__NFUN_186__(Velocity.Y), float(100))))
	{
		// End:0x61
		if(bIsWalking)
		{
			__NFUN_259__('s_walkjumpholdMP',,, 1);			
		}
		else
		{
			__NFUN_259__('s_runjumpholdMP',,, 1);
		}		
	}
	else
	{
		__NFUN_259__('s_jumpholdMP',,, 1);
	}
	return;
}
