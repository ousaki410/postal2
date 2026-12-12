Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RocketBeeper.Initting.Timer'
simulated function Timer()
{
	local @NULL checkrocket;

	newlife = 0.0000000;
	// End:0x53
	foreach __NFUN_313__(Class'Inventory.LauncherSeekingProjectileTrad', checkrocket)
	{
		// End:0x52
		if(__NFUN_177__(checkrocket.LifeSpan, newlife))
		{
			newlife = checkrocket.LifeSpan;
			NewRocket = checkrocket;
		}		
	}	
	// End:0x74
	if(__NFUN_119__(NewRocket, none))
	{
		RocketOwner = NewRocket;
		__NFUN_113__('Beeping');		
	}
	else
	{
		__NFUN_279__();
	}
	return;
}
