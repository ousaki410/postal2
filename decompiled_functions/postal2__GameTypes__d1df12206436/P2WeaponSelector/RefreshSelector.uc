Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.RefreshSelector'
final function RefreshSelector()
{
	local @NULL Inv;

	PlayerOwner = P2Player(ViewportOwner.Actor);
	WeaponGroups.Remove(0, WeaponGroups.Length);
	Inv = PlayerOwner.Pawn.Inventory;
	J0x43:

	// End:0x9E [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x6E
		if(__NFUN_119__(Weapon(Inv), none))
		{
			AddWeapon(Weapon(Inv));
		}
		__NFUN_165__(Count);
		// End:0x87
		if(__NFUN_151__(Count, 5000))
		{
			// [Explicit Break]
			goto J0x9E;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x43;
	}
	J0x9E:

	ResetIndexes();
	RefreshCarouselArray();
	SetDestinations(true);
	// End:0xC7
	if(__NFUN_114__(Class, Class'GameTypes.P2WeaponSelector'))
	{
		SetupSelector(false);
	}
	return;
}
