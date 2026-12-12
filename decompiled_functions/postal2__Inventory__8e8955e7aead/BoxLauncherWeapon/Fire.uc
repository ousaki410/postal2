Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.BoxLauncherWeapon.Fire'
simulated function Fire()
{
	local float Value;

	// End:0x2F
	if(__NFUN_132__(__NFUN_114__(AmmoType, none), __NFUN_129__(AmmoType.HasAmmo())))
	{
		ClientForceFinish();
		ServerForceFinish();
		return;
	}
	bAltFiring = false;
	ShootIt();
	ClientShootIt();
	// End:0x9B
	if(__NFUN_130__(__NFUN_129__(bCommentedOnFire), __NFUN_119__(P2Player(Instigator.Controller), none)))
	{
		bCommentedOnFire = P2Player(Instigator.Controller).SayCustomLine(DudeCommentaryFire[__NFUN_167__(DudeCommentaryFire.Length)]);
	}
	return;
}
