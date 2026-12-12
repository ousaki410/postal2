Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ShovelAttachment.ThirdPersonEffects'
simulated event ThirdPersonEffects()
{
	// End:0x60
	if(__NFUN_119__(Instigator, none))
	{
		// End:0x47
		if(ShovelWeapon(Instigator.Weapon).bAltFiring)
		{
			Instigator.PlayFiring(2.0000000, FiringMode);			
		}
		else
		{
			Instigator.PlayFiring(1.5000000, FiringMode);
		}
	}
	return;
}
