Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.DiscardInventory'
function DiscardInventory()
{
	local @NULL Other;

	// End:0x107
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Other.Weapon, none), Other.Weapon.bCanThrow), Other.Weapon.HasAmmo()))
	{
		// End:0x84
		if(__NFUN_154__(Other.Weapon.PickupAmmoCount, 0))
		{
			Other.Weapon.PickupAmmoCount = 1;
		}
		speed = __NFUN_225__(Other.Velocity);
		// End:0xEB
		if(__NFUN_181__(speed, float(0)))
		{
			Other.TossWeapon(__NFUN_212__(__NFUN_226__(__NFUN_215__(__NFUN_214__(Other.Velocity, speed), __NFUN_213__(0.5000000, __NFUN_252__()))), __NFUN_174__(speed, float(280))));			
		}
		else
		{
			Other.TossWeapon(vect(0.0000000, 0.0000000, 0.0000000));
		}
	}
	Other.Weapon = none;
	Other.SelectedItem = none;
	Inv = Other.Inventory;
	J0x13B:

	// End:0x18D [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		Next = Inv.Inventory;
		Inv.__NFUN_279__();
		Inv = Next;
		__NFUN_165__(Count);
		// End:0x18A
		if(__NFUN_151__(Count, 5000))
		{
			// [Explicit Break]
			goto J0x18D;
		}
		// [Loop Continue]
		goto J0x13B;
	}
	J0x18D:

	Other.Inventory = none;
	return;
}
