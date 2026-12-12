Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherSeekingProjectileTrad.CheckToKillBeeper'
simulated function CheckToKillBeeper()
{
	local @NULL checkbeep;

	// End:0x33
	foreach __NFUN_313__(Class'Inventory.RocketBeeper', checkbeep)
	{
		// End:0x32
		if(__NFUN_114__(checkbeep.RocketOwner, self))
		{
			killbeep = checkbeep;
			// End:0x33
			break;
		}		
	}	
	// End:0x4B
	if(__NFUN_119__(killbeep, none))
	{
		killbeep.__NFUN_279__();
	}
	return;
}
