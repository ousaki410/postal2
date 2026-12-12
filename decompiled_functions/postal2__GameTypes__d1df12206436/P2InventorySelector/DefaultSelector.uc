Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2InventorySelector.DefaultSelector'
function DefaultSelector()
{
	ViewportOwner.Actor.ConsoleCommand(__NFUN_168__(__NFUN_168__("Set P2InventorySelector", "FancyFont"), string(true)));
	ViewportOwner.Actor.ConsoleCommand(__NFUN_168__(__NFUN_168__("Set P2InventorySelector", "MyLeftArrow"), string(default.LeftArrow)));
	ViewportOwner.Actor.ConsoleCommand(__NFUN_168__(__NFUN_168__("Set P2InventorySelector", "MyRightArrow"), string(default.RightArrow)));
	ViewportOwner.Actor.ConsoleCommand(__NFUN_168__(__NFUN_168__("Set P2InventorySelector", "MyBackgroundColor"), GetColorAsString(default.BackgroundColor)));
	ViewportOwner.Actor.ConsoleCommand(__NFUN_168__(__NFUN_168__("Set P2InventorySelector", "MySelectedColor"), GetColorAsString(default.SelectedColor)));
	ViewportOwner.Actor.ConsoleCommand(__NFUN_168__(__NFUN_168__("Set P2InventorySelector", "MyBorderColor"), GetColorAsString(default.BorderColor)));
	ViewportOwner.Actor.ConsoleCommand(__NFUN_168__(__NFUN_168__("Set P2InventorySelector", "MyLockedArrowColor"), GetColorAsString(default.LockedArrowColor)));
	ViewportOwner.Actor.ConsoleCommand(__NFUN_168__(__NFUN_168__("Set P2InventorySelector", "MyUnlockedArrowColor"), GetColorAsString(default.UnlockedArrowColor)));
	return;
}
