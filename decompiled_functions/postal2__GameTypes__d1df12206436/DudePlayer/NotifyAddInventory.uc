Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.NotifyAddInventory'
function NotifyAddInventory()
{
	local @NULL NewItem;

	super(Controller).NotifyAddInventory(NewItem);
	p2weap = P2Weapon(NewItem);
	// End:0x75
	if(__NFUN_119__(p2weap, none))
	{
		// End:0x75
		if(__NFUN_119__(CurrentClothes, DefaultClothes))
		{
			UseNewClass = Class<ClothesInv>(CurrentClothes);
			p2weap.ChangeHandTexture(UseNewClass.default.HandsTexture, DefaultHandsTexture, UseNewClass.default.FootTexture);
		}
	}
	// End:0xAF
	if(__NFUN_130__(__NFUN_119__(WeaponSelector, none), NewItem.__NFUN_303__('Weapon')))
	{
		WeaponSelector.AddWeapon(Weapon(NewItem));
	}
	return;
}
