Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerReplicationInfo.GetLocationName'
simulated function GetLocationName()
{
	local string ReturnValue;

	// End:0x4D
	if(__NFUN_130__(__NFUN_114__(PlayerVolume, none), __NFUN_114__(PlayerZone, none)))
	{
		// End:0x47
		if(__NFUN_130__(__NFUN_119__(Owner, none), Controller(Owner).__NFUN_281__('Dead')))
		{
			return StringDead;			
		}
		else
		{
			return StringSpectating;
		}
	}
	// End:0x8D
	if(__NFUN_130__(__NFUN_119__(PlayerVolume, none), __NFUN_123__(PlayerVolume.LocationName, Class'Engine.Volume'.default.LocationName)))
	{
		return PlayerVolume.LocationName;		
	}
	else
	{
		// End:0xC1
		if(__NFUN_130__(__NFUN_119__(PlayerZone, none), __NFUN_123__(PlayerZone.LocationName, "")))
		{
			return PlayerZone.LocationName;			
		}
		else
		{
			// End:0xF4
			if(__NFUN_123__(Level.Title, Level.default.Title))
			{
				return Level.Title;				
			}
			else
			{
				return StringUnknown;
			}
		}
	}
	return;
}
