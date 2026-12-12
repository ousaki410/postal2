Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.GrenadeWeapon.DropCat'
function DropCat()
{
	local @NULL CatGrenade;

	// End:0x43
	if(__NFUN_114__(CatGrenadeClass, none))
	{
		CatGrenadeClass = Class<AnimalPawn>(DynamicLoadObject("People.CatGrenadePawn", Class'Core.Class'));
		default.CatGrenadeClass = CatGrenadeClass;
	}
	// End:0x17B
	if(__NFUN_154__(CatOnGun, 1))
	{
		CatGrenade = __NFUN_278__(CatGrenadeClass,,, __NFUN_215__(Location, vect(50.0000000, 0.0000000, 0.0000000)), Rotation);
		// End:0x17B
		if(__NFUN_119__(CatGrenade, none))
		{
			// End:0xA3
			if(__NFUN_119__(CatSkin, none))
			{
				CatGrenade.Skins[0] = CatSkin;
			}
			// End:0x15A
			if(__NFUN_130__(__NFUN_114__(CatGrenade.Controller, none), __NFUN_151__(CatGrenade.Health, 0)))
			{
				// End:0x101
				if(__NFUN_119__(CatGrenade.ControllerClass, none))
				{
					CatGrenade.Controller = __NFUN_278__(CatGrenade.ControllerClass);
				}
				// End:0x14B
				if(__NFUN_119__(CatGrenade.Controller, none))
				{
					CatGrenade.Controller.Possess(CatGrenade);
					CatGrenade.Controller.__NFUN_113__('FallingGrenade');
				}
				CatGrenade.CheckForAIScript();
			}
			SwapCatOff();
			CatOnGun = 0;
			P2AmmoInv(AmmoType).UseAmmoForShot();
		}
	}
	return;
}
