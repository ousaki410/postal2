Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.GrenadeLauncherWeapon.ProjectileFire'
function ProjectileFire()
{
	// End:0x23
	if(__NFUN_130__(__NFUN_119__(Instigator.Weapon, self), __NFUN_114__(RightWeapon, none)))
	{
		return;
	}
	// End:0x7A
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game).xManager, none), P2GameInfoSingle(Level.Game).xManager.bSteamGrenadeLauncher))
	{
		LaunchGrenade(true);		
	}
	else
	{
		LaunchGrenade(false);
	}
	// End:0xAA
	if(__NFUN_119__(HandGrenade, none))
	{
		DetachFromBone(HandGrenade);
		HandGrenade.__NFUN_279__();
		HandGrenade = none;
	}
	// End:0x143
	if(__NFUN_154__(CatOnGun, 1))
	{
		__NFUN_166__(CatAmmoLeft);
		// End:0x12F
		if(__NFUN_130__(P2GameInfoSingle(Level.Game).VerifySeqTime(), Pawn(Owner).Controller.bIsPlayer))
		{
			// End:0x12C
			if(__NFUN_132__(__NFUN_154__(CatAmmoLeft, 0), __NFUN_129__(AmmoType.HasAmmo())))
			{
				SwapCatOff();
				CatOnGun = 0;
			}			
		}
		else
		{
			SwapCatOff();
			CatOnGun = 0;
			CatAmmoLeft = 0;
		}
	}
	return;
}
