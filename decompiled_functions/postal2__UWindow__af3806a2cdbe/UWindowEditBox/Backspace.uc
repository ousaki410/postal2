Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowEditBox.Backspace'
function Backspace()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_154__(CaretOffset, 0))
	{
		return false;
	}
	NewValue = __NFUN_112__(__NFUN_128__(Value, __NFUN_147__(CaretOffset, 1)), __NFUN_127__(Value, CaretOffset));
	__NFUN_166__(CaretOffset);
	Value = NewValue;
	// End:0x56
	if(bDelayedNotify)
	{
		bChangePending = true;		
	}
	else
	{
		Notify(1);
	}
	return true;
	return;
}
