Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineInteraction.CloseMenu'
function CloseMenu()
{
	// End:0x32
	if(__NFUN_130__(__NFUN_119__(MenuUserMoney, none), __NFUN_178__(MenuUserMoney.Amount, float(0))))
	{
		MenuUserMoney.UsedUp();
	}
	// End:0x6A
	if(__NFUN_119__(VMT, none))
	{
		GetSoundActor().__NFUN_264__(VMT.GoodbyeSounds[__NFUN_167__(VMT.GoodbyeSounds.Length)]);
	}
	StopSong();
	UWindowRootWindow(Master.BaseMenu).bAllowJoyMouse = false;
	Master.RemoveInteraction(self);
	return;
}
