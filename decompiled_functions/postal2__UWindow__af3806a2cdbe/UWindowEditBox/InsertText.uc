Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowEditBox.InsertText'
function InsertText()
{
	local string Text;

	i = 0;
	J0x07:

	// End:0x39 [Loop If]
	if(__NFUN_150__(i, __NFUN_125__(Text)))
	{
		Insert(byte(__NFUN_237__(__NFUN_127__(Text, i, 1))));
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
