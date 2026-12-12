Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.TravelPostAccept'
event TravelPostAccept()
{
	local int AmmoGive;

	PickupFunction(Pawn(Owner));
	// End:0x22
	if(__NFUN_114__(Pawn(Owner), none))
	{
		return;
	}
	// End:0x11D
	if(__NFUN_119__(AmmoName, none))
	{
		AmmoType = Ammunition(Pawn(Owner).FindInventoryType(AmmoName));
		// End:0x11D
		if(__NFUN_114__(AmmoType, none))
		{
			AmmoType = __NFUN_278__(AmmoName);
			Pawn(Owner).AddInventory(AmmoType);
			// End:0xF9
			if(__NFUN_119__(PickupClass, none))
			{
				// End:0xE0
				if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
				{
					AmmoGive = Class<P2WeaponPickup>(PickupClass).default.AmmoGiveCount;					
				}
				else
				{
					AmmoGive = Class<P2WeaponPickup>(PickupClass).default.MPAmmoGiveCount;
				}
			}
			AmmoType.AmmoAmount = AmmoGive;
			AmmoType.__NFUN_113__('None');
		}
	}
	// End:0x155
	if(__NFUN_114__(self, Pawn(Owner).Weapon))
	{
		BringUp();
		Pawn(Owner).ServerChangedWeapon(none, self);		
	}
	else
	{
		__NFUN_113__('None');
	}
	return;
}
