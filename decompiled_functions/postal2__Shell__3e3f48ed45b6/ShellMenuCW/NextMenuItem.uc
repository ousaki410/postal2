Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.NextMenuItem'
function NextMenuItem()
{
	local int offset;

	// End:0x0D
	if(__NFUN_129__(bWindowVisible))
	{
		return;
	}
	CurrentWindow = Root.MouseWindow;
	i = 0;
	J0x28:

	// End:0x5F [Loop If]
	if(__NFUN_150__(i, MenuItems.Length))
	{
		// End:0x55
		if(__NFUN_114__(MenuItems[i].Window, CurrentWindow))
		{
			// [Explicit Break]
			goto J0x5F;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x28;
	}
	J0x5F:

	// End:0xF8 [Loop If]
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_150__(i, 0), __NFUN_153__(i, MenuItems.Length)), __NFUN_114__(MenuItems[i].Window, CurrentWindow)), __NFUN_119__(ShellWrappedTextControl(MenuItems[i].Window), none)))
	{
		__NFUN_161__(i, offset);
		// End:0xDE
		if(__NFUN_150__(i, 0))
		{
			i = __NFUN_147__(MenuItems.Length, 1);			
		}
		else
		{
			// End:0xF5
			if(__NFUN_153__(i, MenuItems.Length))
			{
				i = 0;
			}
		}
		// [Loop Continue]
		goto J0x5F;
	}
	SnapCursorTo(MenuItems[i].Window);
	return;
}
