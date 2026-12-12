Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EInteraction.KeyEvent'
function KeyEvent()
{
	local byte Key;

	// End:0x28
	if(__NFUN_130__(__NFUN_154__(int(Key), int(1)), __NFUN_154__(int(Action), int(3))))
	{
		LeftClick();
	}
	// End:0x50
	if(__NFUN_130__(__NFUN_154__(int(Key), int(2)), __NFUN_154__(int(Action), int(3))))
	{
		RightClick();
	}
	HandleJoystick(Key, Action, Delta);
	return true;
	return;
}
