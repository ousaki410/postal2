Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.SetupSelector'
function SetupSelector()
{
	local bool bDefault;

	blank.R = 0;
	blank.G = 0;
	blank.B = 0;
	blank.A = 0;
	// End:0x43
	if(bDefault)
	{
		DefaultSelector();
	}
	// End:0x57
	if(bCarouselSelector)
	{
		SelectorType = 1;		
	}
	else
	{
		SelectorType = 0;
	}
	// End:0x75
	if(__NFUN_119__(MyGroupCellTex, none))
	{
		GroupCellTex = MyGroupCellTex;
	}
	// End:0x92
	if(MyGroupCellColor != blank)
	{
		GroupCellColor = MyGroupCellColor;
	}
	// End:0xAF
	if(MySelectedGroupElementColor != blank)
	{
		SelectedGroupElementColor = MySelectedGroupElementColor;
	}
	// End:0xCC
	if(MySelectedWeaponElementColor != blank)
	{
		SelectedWeaponElementColor = MySelectedWeaponElementColor;
	}
	// End:0xE9
	if(MyAmmoBarBGColor != blank)
	{
		AmmoBarBGColor = MyAmmoBarBGColor;
	}
	// End:0x106
	if(MyAmmoBarColor != blank)
	{
		AmmoBarColor = MyAmmoBarColor;
	}
	// End:0x123
	if(MyNoAmmoWeaponColor != blank)
	{
		NoAmmoWeaponColor = MyNoAmmoWeaponColor;
	}
	return;
}
