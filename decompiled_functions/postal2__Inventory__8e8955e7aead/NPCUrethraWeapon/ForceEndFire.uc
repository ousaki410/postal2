Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.NPCUrethraWeapon.ForceEndFire'
simulated function ForceEndFire()
{
	local bool ReturnValue;

	// End:0x2E
	if(__NFUN_119__(UrineStream, none))
	{
		UrineStream.ToggleFlow(0.0000000, false);
		UrineStream = none;
		return super(P2Weapon).ForceEndFire();
	}
	return false;
	return;
}
