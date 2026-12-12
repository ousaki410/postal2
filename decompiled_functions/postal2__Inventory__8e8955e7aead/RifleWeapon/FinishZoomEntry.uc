Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RifleWeapon.FinishZoomEntry'
simulated function FinishZoomEntry()
{
	bBlockZoomIn = false;
	bZoomed = true;
	bShowHints = true;
	UpdateHudHints();
	TraceAccuracy = ZoomedTraceAccuracy;
	ZoomFOV = 15.0000000;
	// End:0x9E
	if(__NFUN_119__(PlayerController(Instigator.Controller), none))
	{
		PlayerController(Instigator.Controller).SetFOV(ZoomFOV);
		PlayerController(Instigator.Controller).ClientAdjustGlow(0.5000000, vect(0.0000000, 255.0000000, 0.0000000));
	}
	HandleZoomChange(255.0000000, 1.4000000);
	// End:0xE9
	if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
	{
		P2GameInfo(Level.Game).SetSniperZoneFog(Owner);
	}
	return;
}
