Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.DualGrenadeWeapon.TravelPostAccept'
event TravelPostAccept()
{
	super(P2DualWieldWeapon).TravelPostAccept();
	// End:0x30
	if(bAllowHints)
	{
		// End:0x30
		if(__NFUN_129__(bShowMainHints))
		{
			HudHint1 = AltHint1;
			HudHint2 = AltHint2;
		}
	}
	return;
}
