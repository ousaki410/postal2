Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.FistsWeapon.PlayAltFiring'
simulated function PlayAltFiring()
{
	__NFUN_259__('left_downwards', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())));
	ThirdAnimUsed = 1;
	// End:0x43
	if(__NFUN_119__(WeaponAttachment(ThirdPersonActor), none))
	{
		WeaponAttachment(ThirdPersonActor).ThirdPersonEffects();
	}
	// End:0x54
	if(__NFUN_129__(bShowHint1))
	{
		TurnOffHint();
	}
	return;
}
