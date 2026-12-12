Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineInteraction.KeyEvent'
function KeyEvent()
{
	local byte Key;

	// End:0x51
	if(__NFUN_154__(int(Action), int(4)))
	{
		// End:0x51
		if(__NFUN_132__(__NFUN_154__(int(Key), int(228)), __NFUN_154__(int(Key), int(229))))
		{
			UWindowRootWindow(Master.BaseMenu).bUsingJoystick = false;
		}
	}
	// End:0x8C
	if(__NFUN_154__(int(Key), int(236)))
	{
		ItemButtonScrollOffset = __NFUN_246__(__NFUN_174__(ItemButtonScrollOffset, ItemButtonScrollIncrement), ItemButtonScrollRange.Min, ItemButtonScrollRange.Max);		
	}
	else
	{
		// End:0xC4
		if(__NFUN_154__(int(Key), int(237)))
		{
			ItemButtonScrollOffset = __NFUN_246__(__NFUN_175__(ItemButtonScrollOffset, ItemButtonScrollIncrement), ItemButtonScrollRange.Min, ItemButtonScrollRange.Max);
		}
	}
	// End:0x101
	if(__NFUN_130__(__NFUN_154__(int(Key), int(1)), __NFUN_154__(int(Action), int(3))))
	{
		// End:0xFB
		if(bExitButtonHighlighted)
		{
			ResumeGame();
			CloseMenu();
		}
		AttemptPurchase();
	}
	// End:0x12F
	if(__NFUN_130__(__NFUN_154__(int(Key), int(27)), __NFUN_154__(int(Action), int(3))))
	{
		ResumeGame();
		CloseMenu();
	}
	HandleJoystick(Key, Action, Delta);
	return true;
	return;
}
