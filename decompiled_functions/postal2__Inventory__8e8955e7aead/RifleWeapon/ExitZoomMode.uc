Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RifleWeapon.ExitZoomMode'
simulated function ExitZoomMode()
{
	// End:0x6C
	if(bZoomed)
	{
		bBlockZoomIn = true;
		bZoomed = false;
		// End:0x6C
		if(__NFUN_119__(P2Player(Instigator.Controller), none))
		{
			PlayerController(Instigator.Controller).ResetFOV();
			P2Player(Instigator.Controller).ExitSnipingState();
		}
	}
	return;
}
