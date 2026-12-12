Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RifleWeapon.FinishZoomExit'
simulated function FinishZoomExit()
{
	// End:0x48
	if(__NFUN_119__(PlayerController(Instigator.Controller), none))
	{
		PlayerController(Instigator.Controller).ClientAdjustGlow(0.0000000, vect(0.0000000, 0.0000000, 0.0000000));
	}
	// End:0x83
	if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
	{
		P2GameInfo(Level.Game).SetGeneralZoneFog(Owner);
	}
	// End:0xBC
	if(__NFUN_130__(__NFUN_119__(FPSPawn(Instigator), none), __NFUN_129__(FPSPawn(Instigator).bPlayer)))
	{
		TraceAccuracy = BotTraceAccuracy;		
	}
	else
	{
		// End:0xD5
		if(__NFUN_154__(CatOnGun, 1))
		{
			TraceAccuracy = ZoomedTraceAccuracy;			
		}
		else
		{
			TraceAccuracy = default.TraceAccuracy;
		}
	}
	bHideFoot = false;
	bShowHints = false;
	UpdateHudHints();
	return;
}
