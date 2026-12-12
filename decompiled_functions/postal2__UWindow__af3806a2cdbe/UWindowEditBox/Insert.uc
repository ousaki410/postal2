Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowEditBox.Insert'
function Insert()
{
	local byte C;

	NewValue = __NFUN_112__(__NFUN_112__(__NFUN_128__(Value, CaretOffset), __NFUN_236__(int(C))), __NFUN_127__(Value, CaretOffset));
	// End:0x3E
	if(__NFUN_151__(__NFUN_125__(NewValue), MaxLength))
	{
		return false;
	}
	__NFUN_165__(CaretOffset);
	Value = NewValue;
	// End:0x64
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
