Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherWeapon.ZoomingIn.AnimEnd'
simulated function AnimEnd()
{
	local int Channel;

	// End:0x5A
	if(bZoomed)
	{
		PlayerController(Instigator.Controller).SetFOV(7.0000000);
		PlayerController(Instigator.Controller).ClientAdjustGlow(0.5000000, vect(0.0000000, 255.0000000, 0.0000000));
	}
	// End:0x73
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		Finish();		
	}
	else
	{
		ClientFinish();
	}
	return;
}
