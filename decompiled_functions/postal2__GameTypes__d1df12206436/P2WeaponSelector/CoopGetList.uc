Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.CoopGetList'
function CoopGetList()
{
	local @NULL Inv;

	PlayerOwner = P2Player(ViewportOwner.Actor);
	Inv = PlayerOwner.Pawn.Inventory;
	J0x36:

	// End:0xB4 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x84
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Inv, none), __NFUN_129__(Inv.bDeleteMe)), __NFUN_119__(Weapon(Inv), none)))
		{
			AddWeapon(Weapon(Inv));
		}
		__NFUN_165__(Count);
		// End:0x9D
		if(__NFUN_151__(Count, 5000))
		{
			// [Explicit Break]
			goto J0xB4;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x36;
	}
	J0xB4:

	ResetIndexes();
	RefreshCarouselArray();
	SetDestinations(true);
	return;
}
