Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.TravelPostAccept'
event TravelPostAccept()
{
	super.TravelPostAccept();
	// End:0x18
	if(__NFUN_114__(Pawn(Owner), none))
	{
		return;
	}
	// End:0x9D
	if(__NFUN_119__(AmmoName, none))
	{
		AmmoType = Ammunition(Pawn(Owner).FindInventoryType(AmmoName));
		// End:0x9D
		if(__NFUN_114__(AmmoType, none))
		{
			AmmoType = __NFUN_278__(AmmoName);
			Pawn(Owner).AddInventory(AmmoType);
			AmmoType.AmmoAmount = PickupAmmoCount;
			AmmoType.__NFUN_113__('None');
		}
	}
	// End:0xBF
	if(__NFUN_114__(self, Pawn(Owner).Weapon))
	{
		BringUp();		
	}
	else
	{
		__NFUN_113__('None');
	}
	return;
}
