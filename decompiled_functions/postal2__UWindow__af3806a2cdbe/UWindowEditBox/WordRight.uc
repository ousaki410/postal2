Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowEditBox.WordRight'
function WordRight()
{
	local bool ReturnValue;

	J0x00:
	// End:0x32 [Loop If]
	if(__NFUN_130__(__NFUN_150__(CaretOffset, __NFUN_125__(Value)), __NFUN_123__(__NFUN_127__(Value, CaretOffset, 1), " ")))
	{
		__NFUN_165__(CaretOffset);
		// [Loop Continue]
		goto J0x00;
	}
	J0x32:

	// End:0x64 [Loop If]
	if(__NFUN_130__(__NFUN_150__(CaretOffset, __NFUN_125__(Value)), __NFUN_122__(__NFUN_127__(Value, CaretOffset, 1), " ")))
	{
		__NFUN_165__(CaretOffset);
		// [Loop Continue]
		goto J0x32;
	}
	LastDrawTime = GetLevel().TimeSeconds;
	bShowCaret = true;
	return true;
	return;
}
