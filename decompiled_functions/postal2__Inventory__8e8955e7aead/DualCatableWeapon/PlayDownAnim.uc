Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.DualCatableWeapon.PlayDownAnim'
function PlayDownAnim()
{
	super(P2Weapon).PlayDownAnim();
	// End:0x61
	if(bCatStateControl)
	{
		// End:0x29
		if(__NFUN_119__(Cat, none))
		{
			Cat.PlayIdleAnim();
		}
		// End:0x61
		if(__NFUN_119__(P2WeaponAttachment(ThirdPersonActor).CatSilencer3rd, none))
		{
			P2WeaponAttachment(ThirdPersonActor).CatSilencer3rd.__NFUN_259__(CatFireAnim);
		}
	}
	return;
}
