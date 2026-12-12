Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineInteraction.InitializeMenu'
function InitializeMenu()
{
	local @NULL User;

	MenuUser = User;
	VMT = VendingTrigger;
	MenuUserMoney = MoneyInv(MenuUser.FindInventoryType(Class'Inventory.MoneyInv'));
	ItemButtonScrollRange.Max = 0.0000000;
	ItemButtonScrollRange.Min = __NFUN_244__(__NFUN_169__(__NFUN_174__(__NFUN_175__(__NFUN_171__(ItemButtonOffset, float(VMT.ItemList.Length)), 1.0000000), ItemButton.pos.Y)), 0.0000000);
	PauseGame();
	// End:0xDD
	if(__NFUN_119__(VMT, none))
	{
		PlaySong(VMT.Song, VMT.SongFadeInTime, VMT.SongVolume);
		bPlayGreeting = true;
		GreetingDelay = 0.1000000;
	}
	UWindowRootWindow(Master.BaseMenu).bAllowJoyMouse = true;
	return;
}
