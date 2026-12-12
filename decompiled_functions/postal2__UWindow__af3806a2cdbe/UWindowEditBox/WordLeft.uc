Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowEditBox.WordLeft'
function WordLeft()
{
	local bool ReturnValue;

	J0x00:
	// End:0x2F [Loop If]
	if(__NFUN_130__(__NFUN_151__(CaretOffset, 0), __NFUN_122__(__NFUN_127__(Value, __NFUN_147__(CaretOffset, 1), 1), " ")))
	{
		__NFUN_166__(CaretOffset);
		// [Loop Continue]
		goto J0x00;
	}
	J0x2F:

	// End:0x5E [Loop If]
	if(__NFUN_130__(__NFUN_151__(CaretOffset, 0), __NFUN_123__(__NFUN_127__(Value, __NFUN_147__(CaretOffset, 1), 1), " ")))
	{
		__NFUN_166__(CaretOffset);
		// [Loop Continue]
		goto J0x2F;
	}
	LastDrawTime = GetLevel().TimeSeconds;
	bShowCaret = true;
	return true;
	return;
}
