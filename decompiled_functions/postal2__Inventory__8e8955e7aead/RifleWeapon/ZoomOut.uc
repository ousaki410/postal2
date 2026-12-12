Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RifleWeapon.ZoomOut'
simulated function ZoomOut()
{
	// End:0x8F
	if(IsZoomed())
	{
		// End:0x8F
		if(__NFUN_176__(ZoomFOV, float(30)))
		{
			Instigator.__NFUN_264__(SniperChangeZoomSound, 1);
			__NFUN_184__(ZoomFOV, float(5));
			// End:0x4E
			if(__NFUN_177__(ZoomFOV, float(30)))
			{
				ZoomFOV = 30.0000000;
			}
			// End:0x89
			if(__NFUN_119__(PlayerController(Instigator.Controller), none))
			{
				PlayerController(Instigator.Controller).SetFOV(ZoomFOV);
			}
			TurnOffHint();
		}
	}
	return;
}
