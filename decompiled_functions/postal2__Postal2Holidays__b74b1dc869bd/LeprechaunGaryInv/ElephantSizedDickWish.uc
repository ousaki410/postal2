Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunGaryInv.ElephantSizedDickWish'
function ElephantSizedDickWish()
{
	local @NULL p2p;

	__NFUN_231__(__NFUN_112__(string(self), ": I wish for an elephant sized dick!"));
	WishType = 1;
	WishTimeRemaining = DickGrowTime;
	// End:0x163
	if(__NFUN_119__(Pawn(Owner), none))
	{
		Dick = UrethraWeapon(Pawn(Owner).FindInventoryType(Class'Inventory.UrethraWeapon'));
		// End:0xB0
		if(__NFUN_119__(P2Player(Pawn(Owner).Controller), none))
		{
			p2p = P2Player(Pawn(Owner).Controller);
		}
		// End:0x163
		if(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_119__(Pawn(Owner).Weapon, Dick)))
		{
			p2p.LastWeaponGroupPee = int(Pawn(Owner).Weapon.InventoryGroup);
			p2p.LastWeaponOffsetPee = int(Pawn(Owner).Weapon.GroupOffset);
			p2p.SwitchToThisWeapon(int(Dick.InventoryGroup), int(Dick.GroupOffset));
		}
	}
	// End:0x1A9
	if(__NFUN_119__(Dick, none))
	{
		// End:0x191
		if(__NFUN_119__(DickGrowSound, none))
		{
			Pawn(Owner).__NFUN_264__(DickGrowSound, 3);
		}
		Dick.bElephantMode = true;
		__NFUN_113__('GrowDick');
	}
	return;
}
