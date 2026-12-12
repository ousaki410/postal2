Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowDynamicTextArea.CheckMaxRows'
function CheckMaxRows()
{
	local @NULL ReturnValue;

	L = none;
	J0x07:

	// End:0x7C [Loop If]
	if(__NFUN_130__(__NFUN_130__(__NFUN_151__(MaxLines, 0), __NFUN_151__(List.Count(), __NFUN_147__(MaxLines, 1))), __NFUN_119__(List.Next, none)))
	{
		L = UWindowDynamicTextRow(List.Next);
		RemoveWrap(L);
		L.Remove();
		// [Loop Continue]
		goto J0x07;
	}
	return L;
	return;
}
