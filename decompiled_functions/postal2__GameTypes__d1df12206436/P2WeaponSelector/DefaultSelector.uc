Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.DefaultSelector'
function DefaultSelector()
{
	ViewportOwner.Actor.ConsoleCommand(__NFUN_168__(__NFUN_168__("Set P2WeaponSelector", "bCarouselSelector"), string(false)));
	ViewportOwner.Actor.ConsoleCommand(__NFUN_168__(__NFUN_168__("Set P2WeaponSelector", "MyGroupCellTex"), string(default.GroupCellTex)));
	ViewportOwner.Actor.ConsoleCommand(__NFUN_168__(__NFUN_168__("Set P2WeaponSelector", "MySelectedGroupElementColor"), GetColorAsString(default.SelectedGroupElementColor)));
	ViewportOwner.Actor.ConsoleCommand(__NFUN_168__(__NFUN_168__("Set P2WeaponSelector", "MySelectedWeaponElementColor"), GetColorAsString(default.SelectedWeaponElementColor)));
	ViewportOwner.Actor.ConsoleCommand(__NFUN_168__(__NFUN_168__("Set P2WeaponSelector", "MyAmmoBarBGColor"), GetColorAsString(default.AmmoBarBGColor)));
	ViewportOwner.Actor.ConsoleCommand(__NFUN_168__(__NFUN_168__("Set P2WeaponSelector", "MyAmmoBarColor"), GetColorAsString(default.AmmoBarColor)));
	ViewportOwner.Actor.ConsoleCommand(__NFUN_168__(__NFUN_168__("Set P2WeaponSelector", "MyNoAmmoWeaponColor"), GetColorAsString(default.NoAmmoWeaponColor)));
	ViewportOwner.Actor.ConsoleCommand(__NFUN_168__(__NFUN_168__("Set P2WeaponSelector", "MyGroupCellColor"), GetColorAsString(default.GroupCellColor)));
	return;
}
