Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RifleWeapon.EnterZoomMode'
simulated function EnterZoomMode()
{
	bShowHints = false;
	// End:0x19
	if(bShowHint1)
	{
		bShowHint1 = false;
	}
	// End:0x4F
	if(__NFUN_119__(P2Player(Instigator.Controller), none))
	{
		P2Player(Instigator.Controller).EnterSnipingState();
	}
	__NFUN_259__('StartZoom', WeaponSpeedZoom);
	bBlockZoomIn = true;
	bHideFoot = true;
	return;
}
