Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteWeapon.LocalFire'
simulated function LocalFire()
{
	local @NULL P;

	// End:0x4C
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(PersonPawn(Instigator), none), __NFUN_129__(PersonPawn(Instigator).bPlayer)), PersonPawn(Instigator).bAdvancedFiring))
	{
		LocalAltFire();
		return;
	}
	bPointing = true;
	// End:0x6E
	if(__NFUN_119__(Affector, none))
	{
		Affector.FireEffect();
	}
	PlayFiring();
	return;
}
