Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RadarInv.TravelPostAccept'
event TravelPostAccept()
{
	super.TravelPostAccept();
	// End:0x52
	if(__NFUN_130__(P2GameInfoSingle(Level.Game).InNightmareMode(), __NFUN_129__(P2GameInfoSingle(Level.Game).InVeteranMode())))
	{
		bDisplayAmount = false;
	}
	// End:0x68
	if(__NFUN_178__(Amount, float(0)))
	{
		UsedUp();		
	}
	else
	{
		// End:0x78
		if(bOperating)
		{
			__NFUN_113__('TravelStartup');
		}
	}
	return;
}
