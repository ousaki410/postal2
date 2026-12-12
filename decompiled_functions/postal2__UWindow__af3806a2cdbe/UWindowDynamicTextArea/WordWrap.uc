Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowDynamicTextArea.WordWrap'
function WordWrap()
{
	local @NULL C;

	L = UWindowDynamicTextRow(List.Next);
	J0x19:

	// End:0x83 [Loop If]
	if(__NFUN_119__(L, none))
	{
		// End:0x67
		if(__NFUN_130__(__NFUN_114__(L.WrapParent, none), __NFUN_132__(L.bRowDirty, bForce)))
		{
			WrapRow(C, L);
		}
		L = UWindowDynamicTextRow(L.Next);
		// [Loop Continue]
		goto J0x19;
	}
	bDirty = false;
	return;
}
