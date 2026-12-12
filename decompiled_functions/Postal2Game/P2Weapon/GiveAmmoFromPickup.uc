Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.GiveAmmoFromPickup'
function GiveAmmoFromPickup()
{
	local @NULL Other;

	// End:0x1A
	if(__NFUN_132__(__NFUN_114__(AmmoName, none), __NFUN_114__(Other, none)))
	{
		return;
	}
	AmmoType = Ammunition(Other.FindInventoryType(AmmoName));
	// End:0x5B
	if(__NFUN_119__(AmmoType, none))
	{
		AmmoType.AddAmmo(AddInAmount);		
	}
	else
	{
		AmmoType = __NFUN_278__(AmmoName);
		Other.AddInventory(AmmoType);
		AmmoType.AddAmmo(AddInAmount);
	}
	// End:0xDF
	if(__NFUN_130__(__NFUN_119__(Other.Controller, none), __NFUN_114__(P2Player(Other.Controller), none)))
	{
		// End:0xDF
		if(bMakeInfiniteForNPCs)
		{
			P2AmmoInv(AmmoType).bInfinite = true;
		}
	}
	return;
}
